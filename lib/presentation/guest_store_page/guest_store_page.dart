import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';
import '../../widgets/custom_app_bar.dart';
import './widgets/category_chip_widget.dart';
import './widgets/filter_bottom_sheet_widget.dart';
import './widgets/product_card_widget.dart';
import '../../data/services/api_services.dart';

/// Guest Store Page - Medical product browsing without registration
///
/// Features:
/// - Product search with autocomplete
/// - Category filtering
/// - Product grid with infinite scroll
/// - Guest cart functionality
/// - Registration prompts for checkout
class GuestStorePage extends StatefulWidget {
  const GuestStorePage({super.key});

  @override
  State<GuestStorePage> createState() => _GuestStorePageState();
}

class _GuestStorePageState extends State<GuestStorePage> {
  final TextEditingController _searchController = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  String _selectedCategory = 'All';
  String _sortBy = 'relevance';
  bool _isLoading = false;
  bool _hasMore = true;

  List<Map<String, dynamic>> _products = [];
  List<Map<String, dynamic>> _filteredProducts = [];
  final List<Map<String, dynamic>> _guestCart = [];

  final List<String> _categories = [
    'All',
    'Vitamins',
    'First Aid',
    'Prescription',
    'Equipment',
    'Personal Care',
    'Supplements',
  ];

  @override
  void initState() {
    super.initState();
    _loadInitialProducts();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _searchController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  Future<void> _loadInitialProducts() async {
    setState(() => _isLoading = true);
    try {
      final productService = ProductService();
      final products = await productService.getAllProducts();
      if (mounted) {
        setState(() {
          _products = products.map((p) => p.toJson()).toList();
          _filteredProducts = List.from(_products);
          _hasMore = false; // Assuming API returns all products for now
        });
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Failed to load products: $e')),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent * 0.8) {
      if (!_isLoading && _hasMore) {
        _loadMoreProducts();
      }
    }
  }

  Future<void> _loadMoreProducts() async {
    // API currently returns all products, so no pagination needed yet
    if (_isLoading) return;
    return;
  }

  Future<void> _onRefresh() async {
    await Future.delayed(const Duration(seconds: 1));
    setState(() {
      _hasMore = true;
      _loadInitialProducts();
    });
  }

  void _applyFilters() {
    setState(() {
      _filteredProducts = _products.where((product) {
        final matchesCategory = _selectedCategory == 'All' ||
            product['category'] == _selectedCategory;
        final matchesSearch = _searchController.text.isEmpty ||
            (product['name'] as String).toLowerCase().contains(
                  _searchController.text.toLowerCase(),
                ) ||
            (product['description'] as String).toLowerCase().contains(
                  _searchController.text.toLowerCase(),
                );
        return matchesCategory && matchesSearch;
      }).toList();

      _applySorting();
    });
  }

  void _applySorting() {
    switch (_sortBy) {
      case 'price_low':
        _filteredProducts.sort(
          (a, b) => (a['price'] as double).compareTo(b['price'] as double),
        );
        break;
      case 'price_high':
        _filteredProducts.sort(
          (a, b) => (b['price'] as double).compareTo(a['price'] as double),
        );
        break;
      case 'rating':
        _filteredProducts.sort(
          (a, b) => (b['rating'] as double).compareTo(a['rating'] as double),
        );
        break;
      case 'newest':
        _filteredProducts.sort(
          (a, b) => (b['id'] as int).compareTo(a['id'] as int),
        );
        break;
      default:
        break;
    }
  }

  void _showFilterSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => FilterBottomSheetWidget(
        onApplyFilters: (filters) {
          setState(() {
            _filteredProducts = _products.where((product) {
              final matchesPrice = product['price'] >= filters['minPrice'] &&
                  product['price'] <= filters['maxPrice'];
              final matchesRating = filters['minRating'] == null ||
                  product['rating'] >= filters['minRating'];
              final matchesBrand = filters['brands'].isEmpty ||
                  filters['brands'].contains(product['brand']);
              return matchesPrice && matchesRating && matchesBrand;
            }).toList();
            _applySorting();
          });
        },
      ),
    );
  }

  void _showSortOptions() {
    showModalBottomSheet(
      context: context,
      builder: (context) {
        final theme = Theme.of(context);
        return Container(
          padding: EdgeInsets.symmetric(vertical: 2.h, horizontal: 4.w),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Sort By', style: theme.textTheme.titleLarge),
              SizedBox(height: 2.h),
              _buildSortOption('Relevance', 'relevance', theme),
              _buildSortOption('Price: Low to High', 'price_low', theme),
              _buildSortOption('Price: High to Low', 'price_high', theme),
              _buildSortOption('Customer Rating', 'rating', theme),
              _buildSortOption('Newest Arrivals', 'newest', theme),
            ],
          ),
        );
      },
    );
  }

  Widget _buildSortOption(String label, String value, ThemeData theme) {
    final isSelected = _sortBy == value;
    return ListTile(
      title: Text(
        label,
        style: theme.textTheme.bodyLarge?.copyWith(
          color: isSelected
              ? theme.colorScheme.primary
              : theme.colorScheme.onSurface,
          fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
        ),
      ),
      trailing: isSelected
          ? CustomIconWidget(
              iconName: 'check',
              color: theme.colorScheme.primary,
              size: 24,
            )
          : null,
      onTap: () {
        setState(() {
          _sortBy = value;
          _applySorting();
        });
        Navigator.pop(context);
      },
    );
  }

  void _addToCart(Map<String, dynamic> product) {
    final existingIndex = _guestCart.indexWhere(
      (item) => item['id'] == product['id'],
    );

    if (existingIndex >= 0) {
      setState(() {
        _guestCart[existingIndex]['quantity'] =
            (_guestCart[existingIndex]['quantity'] as int) + 1;
      });
    } else {
      setState(() {
        _guestCart.add({...product, 'quantity': 1});
      });
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${product['name']} added to cart'),
        action: SnackBarAction(
          label: 'VIEW CART',
          onPressed: () => _showGuestCart(),
        ),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  void _showGuestCart() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) {
        final theme = Theme.of(context);
        final total = _guestCart.fold<double>(
          0,
          (sum, item) =>
              sum + ((item['price'] as double) * (item['quantity'] as int)),
        );

        return Container(
          height: 70.h,
          padding: EdgeInsets.all(4.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Your Cart (${_guestCart.length} items)',
                    style: theme.textTheme.titleLarge,
                  ),
                  IconButton(
                    icon: CustomIconWidget(
                      iconName: 'close',
                      color: theme.colorScheme.onSurface,
                      size: 24,
                    ),
                    onPressed: () => Navigator.pop(context),
                  ),
                ],
              ),
              SizedBox(height: 2.h),
              Expanded(
                child: _guestCart.isEmpty
                    ? Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            CustomIconWidget(
                              iconName: 'shopping_cart_outlined',
                              color: theme.colorScheme.onSurfaceVariant,
                              size: 64,
                            ),
                            SizedBox(height: 2.h),
                            Text(
                              'Your cart is empty',
                              style: theme.textTheme.titleMedium?.copyWith(
                                color: theme.colorScheme.onSurfaceVariant,
                              ),
                            ),
                          ],
                        ),
                      )
                    : ListView.separated(
                        itemCount: _guestCart.length,
                        separatorBuilder: (context, index) =>
                            Divider(height: 2.h),
                        itemBuilder: (context, index) {
                          final item = _guestCart[index];
                          return ListTile(
                            leading: ClipRRect(
                              borderRadius: BorderRadius.circular(8),
                              child: CustomImageWidget(
                                imageUrl: item['image'] as String,
                                width: 60,
                                height: 60,
                                fit: BoxFit.cover,
                                semanticLabel: item['semanticLabel'] as String,
                              ),
                            ),
                            title: Text(
                              item['name'] as String,
                              style: theme.textTheme.bodyLarge,
                            ),
                            subtitle: Text(
                              '\$${(item['price'] as double).toStringAsFixed(2)} x ${item['quantity']}',
                              style: theme.textTheme.bodyMedium,
                            ),
                            trailing: IconButton(
                              icon: CustomIconWidget(
                                iconName: 'delete_outline',
                                color: theme.colorScheme.error,
                                size: 24,
                              ),
                              onPressed: () {
                                setState(() => _guestCart.removeAt(index));
                                Navigator.pop(context);
                                _showGuestCart();
                              },
                            ),
                          );
                        },
                      ),
              ),
              if (_guestCart.isNotEmpty) ...[
                Divider(height: 2.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Total:', style: theme.textTheme.titleLarge),
                    Text(
                      '\$${total.toStringAsFixed(2)}',
                      style: theme.textTheme.titleLarge?.copyWith(
                        color: theme.colorScheme.primary,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 2.h),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.pop(context);
                      _showRegistrationPrompt();
                    },
                    child: const Text('PROCEED TO CHECKOUT'),
                  ),
                ),
              ],
            ],
          ),
        );
      },
    );
  }

  void _showRegistrationPrompt() {
    final theme = Theme.of(context);
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Sign Up Required', style: theme.textTheme.titleLarge),
        content: Text(
          'Please create an account to complete your purchase and enjoy exclusive member benefits.',
          style: theme.textTheme.bodyMedium,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('CONTINUE SHOPPING'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.of(
                context,
                rootNavigator: true,
              ).pushNamed('/registration-page');
            },
            child: const Text('SIGN UP NOW'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: CustomAppBar(
        title: 'Medical Store',
        actions: [
          Stack(
            children: [
              IconButton(
                icon: CustomIconWidget(
                  iconName: 'shopping_cart_outlined',
                  color: theme.appBarTheme.foregroundColor ??
                      theme.colorScheme.onPrimary,
                  size: 24,
                ),
                onPressed: _showGuestCart,
              ),
              if (_guestCart.isNotEmpty)
                Positioned(
                  right: 8,
                  top: 8,
                  child: Container(
                    padding: EdgeInsets.all(0.5.w),
                    decoration: BoxDecoration(
                      color: theme.colorScheme.error,
                      shape: BoxShape.circle,
                    ),
                    constraints: BoxConstraints(minWidth: 16, minHeight: 16),
                    child: Text(
                      '${_guestCart.length}',
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: theme.colorScheme.onError,
                        fontSize: 10,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: _onRefresh,
        child: Column(
          children: [
            Container(
              padding: EdgeInsets.all(4.w),
              color: theme.colorScheme.primary.withValues(alpha: 0.1),
              child: Row(
                children: [
                  CustomIconWidget(
                    iconName: 'info_outline',
                    color: theme.colorScheme.primary,
                    size: 20,
                  ),
                  SizedBox(width: 2.w),
                  Expanded(
                    child: Text(
                      'Sign Up for Better Prices & Exclusive Deals!',
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: theme.colorScheme.primary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  TextButton(
                    onPressed: () => Navigator.of(
                      context,
                      rootNavigator: true,
                    ).pushNamed('/registration-page'),
                    child: const Text('SIGN UP'),
                  ),
                ],
              ),
            ),
            Padding(
              padding: EdgeInsets.all(4.w),
              child: TextField(
                controller: _searchController,
                decoration: InputDecoration(
                  hintText: 'Search products, categories, symptoms...',
                  prefixIcon: Padding(
                    padding: EdgeInsets.all(3.w),
                    child: CustomIconWidget(
                      iconName: 'search',
                      color: theme.colorScheme.onSurfaceVariant,
                      size: 24,
                    ),
                  ),
                  suffixIcon: _searchController.text.isNotEmpty
                      ? IconButton(
                          icon: CustomIconWidget(
                            iconName: 'clear',
                            color: theme.colorScheme.onSurfaceVariant,
                            size: 20,
                          ),
                          onPressed: () {
                            _searchController.clear();
                            _applyFilters();
                          },
                        )
                      : null,
                ),
                onChanged: (value) => _applyFilters(),
              ),
            ),
            SizedBox(
              height: 6.h,
              child: ListView.separated(
                padding: EdgeInsets.symmetric(horizontal: 4.w),
                scrollDirection: Axis.horizontal,
                itemCount: _categories.length,
                separatorBuilder: (context, index) => SizedBox(width: 2.w),
                itemBuilder: (context, index) {
                  return CategoryChipWidget(
                    label: _categories[index],
                    isSelected: _selectedCategory == _categories[index],
                    onTap: () {
                      setState(() {
                        _selectedCategory = _categories[index];
                        _applyFilters();
                      });
                    },
                  );
                },
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.h),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    '${_filteredProducts.length} Products',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                  Row(
                    children: [
                      TextButton.icon(
                        onPressed: _showFilterSheet,
                        icon: CustomIconWidget(
                          iconName: 'filter_list',
                          color: theme.colorScheme.primary,
                          size: 20,
                        ),
                        label: const Text('Filter'),
                      ),
                      SizedBox(width: 2.w),
                      TextButton.icon(
                        onPressed: _showSortOptions,
                        icon: CustomIconWidget(
                          iconName: 'sort',
                          color: theme.colorScheme.primary,
                          size: 20,
                        ),
                        label: const Text('Sort'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Expanded(
              child: _filteredProducts.isEmpty
                  ? Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          CustomIconWidget(
                            iconName: 'search_off',
                            color: theme.colorScheme.onSurfaceVariant,
                            size: 64,
                          ),
                          SizedBox(height: 2.h),
                          Text(
                            'No products found',
                            style: theme.textTheme.titleMedium?.copyWith(
                              color: theme.colorScheme.onSurfaceVariant,
                            ),
                          ),
                          SizedBox(height: 1.h),
                          Text(
                            'Try adjusting your filters or search terms',
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: theme.colorScheme.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    )
                  : GridView.builder(
                      controller: _scrollController,
                      padding: EdgeInsets.all(4.w),
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        childAspectRatio: 0.65,
                        crossAxisSpacing: 3.w,
                        mainAxisSpacing: 2.h,
                      ),
                      itemCount:
                          _filteredProducts.length + (_isLoading ? 2 : 0),
                      itemBuilder: (context, index) {
                        if (index >= _filteredProducts.length) {
                          return _buildSkeletonCard(theme);
                        }

                        final product = _filteredProducts[index];
                        return ProductCardWidget(
                          product: product,
                          onAddToCart: () => _addToCart(product),
                          onWishlistTap: () => _showRegistrationPrompt(),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSkeletonCard(ThemeData theme) {
    return Container(
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: theme.colorScheme.outline.withValues(alpha: 0.2),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 20.h,
            decoration: BoxDecoration(
              color: theme.colorScheme.surfaceContainerHighest,
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(12),
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.all(3.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  height: 16,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: theme.colorScheme.surfaceContainerHighest,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
                SizedBox(height: 1.h),
                Container(
                  height: 14,
                  width: 60.w,
                  decoration: BoxDecoration(
                    color: theme.colorScheme.surfaceContainerHighest,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
                SizedBox(height: 1.h),
                Container(
                  height: 20,
                  width: 40.w,
                  decoration: BoxDecoration(
                    color: theme.colorScheme.surfaceContainerHighest,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
