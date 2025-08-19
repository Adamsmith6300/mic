import 'package:flutter/material.dart';
import 'package:mic/products.dart';
import 'package:collection/collection.dart';

class FindProductsPage extends StatefulWidget {
  @override
  _FindProductsPageState createState() => _FindProductsPageState();
}

class _FindProductsPageState extends State<FindProductsPage> {
  final TextEditingController _searchController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  String _searchQuery = '';
  Set<String> _selectedTags = {};
  int _visibleItems = 10;
  
  // Cache for filtered categories
  Map<String, List<Product>>? _cachedFilteredCategories;
  String _lastSearchQuery = '';
  Set<String> _lastSelectedTags = {};

  // Cached tags list
  late final List<String> _allTags;

  @override
  void initState() {
    super.initState();
    // Calculate tags once during initialization
    final Set<String> tags = {};
    productCategories.values.forEach((products) {
      products.forEach((product) {
        tags.addAll(product.tags);
      });
    });
    _allTags = tags.toList()..sort();

    // Setup scroll listener for lazy loading
    _scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 500) {
      setState(() {
        _visibleItems += 10; // Load more items when near bottom
      });
    }
  }

  Map<String, List<Product>> get _filteredCategories {
    // Return cached results if available and search hasn't changed
    if (_searchQuery == _lastSearchQuery &&
        SetEquality().equals(_selectedTags, _lastSelectedTags) &&
        _cachedFilteredCategories != null) {
      return _cachedFilteredCategories!;
    }

    // Return all categories if no filters
    if (_searchQuery.isEmpty && _selectedTags.isEmpty) {
      _cachedFilteredCategories = productCategories;
      return productCategories;
    }

    final query = _searchQuery.toLowerCase();
    final filteredCategories = <String, List<Product>>{};

    productCategories.forEach((letter, products) {
      final filteredProducts = products.where((product) {
        if (_selectedTags.isEmpty && query.isEmpty) return true;
        
        final nameMatch =
            query.isEmpty || product.name.toLowerCase().contains(query);
        final hasSelectedTag = _selectedTags.isEmpty ||
            product.tags.any((tag) => _selectedTags.contains(tag));

        return nameMatch && hasSelectedTag;
      }).toList();

      if (filteredProducts.isNotEmpty) {
        filteredCategories[letter] = filteredProducts;
      }
    });

    // Update cache
    _cachedFilteredCategories = filteredCategories;
    _lastSearchQuery = _searchQuery;
    _lastSelectedTags = Set.from(_selectedTags);
    
    return filteredCategories;
  }

  Widget _buildCategorySection(String letter, List<Product> products) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 8.0),
          child: Text(
            letter,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Theme.of(context).primaryColor,
            ),
          ),
        ),
        ...products.map((product) => Card(
              margin: EdgeInsets.symmetric(vertical: 4.0, horizontal: 16.0),
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.check_circle_outline, color: Colors.green),
                        SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            product.name,
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        if (!product.alwaysCanadian)
                          PopupMenuButton<String>(
                            icon: Icon(
                              Icons.info_outline,
                              color: Colors.orange,
                              size: 20,
                            ),
                            itemBuilder: (BuildContext context) => [
                              PopupMenuItem<String>(
                                enabled: false,
                                child: Text(
                                  'Some varieties may not be made in Canada',
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: Colors.black87,
                                  ),
                                ),
                              ),
                            ],
                          ),
                      ],
                    ),
                    SizedBox(height: 8),
                    Wrap(
                      spacing: 4,
                      runSpacing: 4,
                      children: product.tags
                          .map((tag) => Chip(
                                label: Text(tag),
                                materialTapTargetSize:
                                    MaterialTapTargetSize.shrinkWrap,
                              ))
                          .toList(),
                    ),
                  ],
                ),
              ),
            )),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          SingleChildScrollView(
            controller: _scrollController,
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Find Canadian Products',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 20),
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _searchController,
                          decoration: InputDecoration(
                            hintText: 'Search by product name or category...',
                            prefixIcon: const Icon(Icons.search),
                            border: const OutlineInputBorder(),
                            suffixIcon: _searchQuery.isNotEmpty
                                ? IconButton(
                                    icon: const Icon(Icons.clear),
                                    onPressed: () {
                                      setState(() {
                                        _searchController.clear();
                                        _searchQuery = '';
                                      });
                                    },
                                  )
                                : null,
                          ),
                          onChanged: (value) {
                            setState(() {
                              _searchQuery = value;
                            });
                          },
                        ),
                      ),
                      const SizedBox(width: 8),
                      ElevatedButton.icon(
                        onPressed: () => _showFilterModal(context),
                        icon: const Icon(Icons.filter_list),
                        label: const Text('Filters'),
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 16, vertical: 16),
                        ),
                      ),
                    ],
                  ),
                  if (_selectedTags.isNotEmpty) ...[
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        ..._selectedTags.map((tag) => Chip(
                              label: Text(tag),
                              onDeleted: () {
                                setState(() {
                                  _selectedTags.remove(tag);
                                });
                              },
                            )),
                        TextButton.icon(
                          icon: const Icon(Icons.clear),
                          label: const Text('Clear All'),
                          onPressed: () {
                            setState(() {
                              _selectedTags.clear();
                            });
                          },
                        ),
                      ],
                    ),
                  ],
                  const SizedBox(height: 20),
                  ..._filteredCategories.entries.take(_visibleItems).map(
                      (entry) => _buildCategorySection(entry.key, entry.value)),
                ],
              ),
            ),
          ),
          Positioned(
            right: 16,
            bottom: 16,
            child: FloatingActionButton.small(
              onPressed: () {
                _scrollController.animateTo(
                  0,
                  duration: const Duration(milliseconds: 500),
                  curve: Curves.easeInOut,
                );
              },
              child: const Icon(Icons.arrow_upward),
            ),
          ),
        ],
      ),
    );
  }

  void _showFilterModal(BuildContext context) {
    Set<String> tempSelectedTags = Set.from(_selectedTags);

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (BuildContext context) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            return Container(
              height: MediaQuery.of(context).size.height * 0.8,
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Filter by Category',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.close),
                        onPressed: () {
                          setState(() {
                            _selectedTags = tempSelectedTags;
                          });
                          Navigator.pop(context);
                        },
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  if (tempSelectedTags.isNotEmpty)
                    TextButton.icon(
                      icon: const Icon(Icons.clear),
                      label: const Text('Clear All Filters'),
                      onPressed: () {
                        setModalState(() {
                          tempSelectedTags.clear();
                        });
                      },
                    ),
                  const SizedBox(height: 16),
                  Expanded(
                    child: SingleChildScrollView(
                      child: Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: _allTags
                            .map((tag) => FilterChip(
                                  label: Text(tag),
                                  selected: tempSelectedTags.contains(tag),
                                  onSelected: (selected) {
                                    setModalState(() {
                                      if (selected) {
                                        tempSelectedTags.add(tag);
                                      } else {
                                        tempSelectedTags.remove(tag);
                                      }
                                    });
                                  },
                                ))
                            .toList(),
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    ).then((_) {
      setState(() {
        _selectedTags = tempSelectedTags;
      });
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    _scrollController.dispose();
    super.dispose();
  }
}
