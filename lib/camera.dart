import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:camera/camera.dart';
import 'package:mic/main.dart';
import 'package:mic/find_products.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:http/http.dart' as http;
import 'package:provider/provider.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

class ScanPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CameraWidget(),
    );
  }
}

class CameraWidget extends StatefulWidget {
  const CameraWidget({super.key});

  @override
  State<CameraWidget> createState() => _CameraWidgetState();
}

class _CameraWidgetState extends State<CameraWidget> {
  List<CameraDescription>? _cameras;
  CameraController? _controller;
  bool isLoading = false;
  ProductInfo? productInfo;
  String? error;

  @override
  void initState() {
    super.initState();
    try {
      _initializeCamera();
    } catch (e) {
      print(e);
    }
  }

  Future<void> _initializeCamera() async {
    WidgetsFlutterBinding.ensureInitialized();
    if (await Permission.camera.request().isGranted) {
      _cameras = await availableCameras();
      if (_cameras!.isNotEmpty) {
        _controller = CameraController(_cameras![0], ResolutionPreset.medium,
            enableAudio: false);
        await _controller!.initialize();
        await _controller!.setFlashMode(FlashMode.off);
        setState(() {});
      }
    } else {
      print('Camera permission denied');
      setState(() {
        error = 'Camera permission denied. Please enable in your settings.';
      });
    }
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  Future<void> _takePicture() async {
    setState(() {});
    if (_controller != null && _controller!.value.isInitialized) {
      final XFile picture = await _controller!.takePicture();
      var photoBytes = await picture.readAsBytes();
      await sendToOpenAI(photoBytes);
    }
  }

  Future<void> sendToOpenAI(Uint8List bytes) async {
    try {
      setState(() => isLoading = true);
      final base64Image = base64Encode(bytes);

      final apiKey = dotenv.env['OPENAI_API_KEY']!;
      const url = 'https://api.openai.com/v1/chat/completions';

      final response = await http.post(
        Uri.parse(url),
        headers: {
          'Authorization': 'Bearer $apiKey',
          'Content-Type': 'application/json',
        },
        body: jsonEncode({
          "model": "gpt-4o-mini",
          "messages": [
            {
              "role": "user",
              "content": [
                {
                  "type": "text",
                  "text":
                      "Identify the most prominent product in this photo and its likely country of origin. Please return the response in a structured format with 'product_name' and 'country_of_origin'. If you are unsure of its origin, use your best judgement."
                },
                {
                  "type": "image_url",
                  "image_url": {"url": "data:image/jpeg;base64,$base64Image"}
                }
              ]
            }
          ],
          "response_format": {
            "type": "json_schema",
            "json_schema": {
              "name": "product_origin",
              "schema": {
                "type": "object",
                "properties": {
                  "product_name": {"type": "string"},
                  "country_of_origin": {"type": "string"}
                },
                "required": ["product_name", "country_of_origin"],
                "additionalProperties": false
              },
              "strict": true
            }
          },
          "max_completion_tokens": 300
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final content = data['choices'][0]['message']['content'];
        ProductInfo product = ProductInfo.fromJson(json.decode(content));

        setState(() {
          productInfo = product;
        });
      } else {
        print('Failed to get response: ${response.body}');
        setState(() {
          productInfo = null;
          error = 'Failed to parse information from the image.';
        });
      }
    } catch (e) {
      print('Failed to send request: $e');
      setState(() {
        productInfo = null;
        error = 'Failed to process image.';
      });
    } finally {
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          isLoading
              ? const Center(
                  child: Padding(
                  padding: EdgeInsets.all(8.0),
                  child: CircularProgressIndicator(),
                ))
              : _controller != null && _controller!.value.isInitialized
                  ? CameraPreview(_controller!)
                  : ConstrainedBox(
                      constraints: BoxConstraints(
                        maxHeight: 600,
                      ),
                      child: Container(
                        width: double.infinity,
                        color: Colors.black,
                      ),
                    ),
          const SizedBox(height: 20),
          if (productInfo != null)
            Padding(
              padding: const EdgeInsets.only(left: 10, right: 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    productInfo!.productName,
                    style: const TextStyle(fontSize: 24),
                    overflow: TextOverflow.ellipsis,
                    maxLines: 2,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 10),
                  ResultOrigin(productInfo: productInfo),
                ],
              ),
            ),
          if (error != null)
            Text(error!, style: const TextStyle(color: Colors.red)),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _takePicture,
        child: const Icon(Icons.camera),
      ),
    );
  }
}

class ResultOrigin extends StatelessWidget {
  const ResultOrigin({
    super.key,
    required this.productInfo,
  });

  final ProductInfo? productInfo;

  void _showPopup(BuildContext context, bool isCanadian) {
    if (!isCanadian) {
      showModalBottomSheet(
        context: context,
        builder: (BuildContext context) => Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Not Made in Canada',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              SizedBox(height: 8),
              Text(
                'Check our Find Products page for Canadian alternatives.',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.black87,
                ),
              ),
              SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () {
                    Navigator.pop(context); // Close popover
                    // Use the navigation notifier to change pages
                    context.read<NavigationNotifier>().setSelectedIndex(1);
                  },
                  icon: Icon(Icons.search),
                  label: Text(
                    'Find Canadian Alternatives',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    padding: EdgeInsets.symmetric(vertical: 12),
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.textTheme.displayMedium!.copyWith(
      color: theme.colorScheme.onPrimary,
    );

    Color cardColor;
    String country = productInfo!.countryOfOrigin.toLowerCase();
    bool isCanadian = country.contains('canada');

    if (isCanadian) {
      cardColor = Colors.green;
    } else if (country.contains('us') ||
        country.contains('usa') ||
        country.contains('united states') ||
        country.contains('united states of america')) {
      cardColor = Colors.red;
    } else {
      cardColor = Colors.orange;
    }

    return InkWell(
      onTap: () => _showPopup(context, isCanadian),
      child: Card(
        color: cardColor,
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                productInfo!.countryOfOrigin,
                style: style,
              ),
              if (!isCanadian) ...[
                SizedBox(width: 8),
                Icon(
                  Icons.info_outline,
                  color: theme.colorScheme.onPrimary,
                  size: 24,
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class ProductInfo {
  final String productName;
  final String countryOfOrigin;

  ProductInfo({required this.productName, required this.countryOfOrigin});

  // Factory constructor to create an instance from a JSON map
  factory ProductInfo.fromJson(Map<String, dynamic> json) {
    return ProductInfo(
      productName: json['product_name'],
      countryOfOrigin: json['country_of_origin'],
    );
  }

  // Method to convert the instance back to a JSON map
  Map<String, dynamic> toJson() {
    return {
      'product_name': productName,
      'country_of_origin': countryOfOrigin,
    };
  }
}
