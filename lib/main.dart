import 'package:flutter/material.dart';
import 'package:mic/camera.dart';
import 'package:mic/tip.dart';
import 'package:mic/find_products.dart';
import 'package:provider/provider.dart';
import 'package:purchases_flutter/purchases_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:in_app_review/in_app_review.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

class NavigationNotifier extends ChangeNotifier {
  int _selectedIndex = 0;

  int get selectedIndex => _selectedIndex;

  void setSelectedIndex(int index) {
    _selectedIndex = index;
    notifyListeners();
  }
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  await dotenv.load(fileName: ".env");

  await Purchases.setLogLevel(LogLevel.debug);
  await Purchases.configure(
      PurchasesConfiguration(dotenv.env['REVENUECAT_API_KEY']!));

  final appState = MyAppState();
  final navigationState = NavigationNotifier();
  await appState.initialize();

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider.value(value: appState),
        ChangeNotifierProvider.value(value: navigationState),
      ],
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  static final GlobalKey<NavigatorState> navigatorKey =
      GlobalKey<NavigatorState>();
  
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Made In Canada',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.red),
      ),
      home: MainPage(),
      navigatorKey: navigatorKey,
    );
  }
}

class MyAppState extends ChangeNotifier {
  static const String _sessionCountKey = 'session_count';
  static const String _lastReviewPromptKey = 'last_review_prompt';
  final InAppReview _inAppReview = InAppReview.instance;
  int _sessionCount = 0;
  int _lastReviewPrompt = 0;

  Future<void> initialize() async {
    await _initializeSessionCount();
  }

  Future<void> _initializeSessionCount() async {
    final prefs = await SharedPreferences.getInstance();
    _sessionCount = prefs.getInt(_sessionCountKey) ?? 0;
    _lastReviewPrompt = prefs.getInt(_lastReviewPromptKey) ?? 0;
    _incrementSessionCount();
    notifyListeners();
  }

  Future<void> _incrementSessionCount() async {
    final prefs = await SharedPreferences.getInstance();
    _sessionCount++;
    await prefs.setInt(_sessionCountKey, _sessionCount);
    _checkAndPromptForReview();
  }

  Future<void> _checkAndPromptForReview() async {
    debugPrint('sessionCount: $_sessionCount');
    debugPrint('lastReviewPrompt: $_lastReviewPrompt');
    if (_sessionCount >= 4 && _lastReviewPrompt < 4) {
      await _showReviewPrompt();
      _lastReviewPrompt = 4;
    } else if (_sessionCount >= 15 && _lastReviewPrompt < 15) {
      await _showReviewPrompt();
      _lastReviewPrompt = 15;
    } else if (_sessionCount >= 30 && _lastReviewPrompt < 30) {
      await _showReviewPrompt();
      _lastReviewPrompt = 30;
    }

    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_lastReviewPromptKey, _lastReviewPrompt);
  }

  Future<void> _showReviewPrompt() async {
    if (await _inAppReview.isAvailable()) {
      await _inAppReview.requestReview();
    }
  }
}

class MainPage extends StatefulWidget {
  @override
  MainPageState createState() => MainPageState();
}

class MainPageState extends State<MainPage> {
  final List<Widget> _pages = [
    ScanPage(),
    FindProductsPage(),
    TipPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Consumer<NavigationNotifier>(
      builder: (context, navigation, child) {
        return Scaffold(
          appBar: AppBar(
            title: Row(
              children: [
                const Text(
                  'Made in Canada',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 8.0, top: 2.0),
                  child: Image.asset(
                    'assets/canada_flag.png',
                    height: 20,
                    width: 20,
                  ),
                ),
              ],
            ),
            actions: [
              PopupMenuButton<String>(
                icon: Icon(Icons.menu),
                onSelected: (value) {
                  switch (value) {
                    case 'scan':
                      navigation.setSelectedIndex(0);
                    case 'find':
                      navigation.setSelectedIndex(1);
                    case 'tip':
                      navigation.setSelectedIndex(2);
                  }
                },
                itemBuilder: (BuildContext context) => [
                  PopupMenuItem<String>(
                    value: 'scan',
                    child: Row(
                      children: [
                        Icon(Icons.camera_alt),
                        SizedBox(width: 8),
                        Text('Scan Product'),
                      ],
                    ),
                  ),
                  PopupMenuItem<String>(
                    value: 'find',
                    child: Row(
                      children: [
                        Icon(Icons.search),
                        SizedBox(width: 8),
                        Text('Find Products'),
                      ],
                    ),
                  ),
                  PopupMenuItem<String>(
                    value: 'tip',
                    child: Row(
                      children: [
                        Icon(Icons.monetization_on),
                        SizedBox(width: 8),
                        Text('Support the App'),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
          body: _pages[navigation.selectedIndex],
        );
      },
    );
  }
}
