import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';
import '../../widgets/custom_app_bar.dart';

class PharmacyPage extends StatefulWidget {
  const PharmacyPage({super.key});

  @override
  State<PharmacyPage> createState() => _PharmacyPageState();
}

class _PharmacyPageState extends State<PharmacyPage> {
  // Upload State
  bool _isUploading = false;
  bool _uploadSuccess = false;

  // Quick Add State
  final TextEditingController _medNameController = TextEditingController();
  final TextEditingController _medPriceController = TextEditingController();

  // Cart State (Mock)
  final List<Map<String, dynamic>> _cart = [];

  // Data
  final List<String> _categories = [
    "Pain Relief",
    "Cold & Flu",
    "Supplements",
    "First Aid",
    "Skin Care",
    "Baby Care"
  ];

  void _handleUpload() {
    setState(() => _isUploading = true);
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        setState(() {
          _isUploading = false;
          _uploadSuccess = true;
        });
        ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Prescription uploaded successfully!')));
      }
    });
  }

  void _quickAdd() {
    if (_medNameController.text.isEmpty || _medPriceController.text.isEmpty)
      return;
    setState(() {
      _cart.add({
        'name': _medNameController.text,
        'price': '₹${_medPriceController.text}',
      });
      _medNameController.clear();
      _medPriceController.clear();
    });
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text('Added to cart!')));
  }

  @override
  void dispose() {
    _medNameController.dispose();
    _medPriceController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: CustomAppBar(
        title: 'Pharmacy Services',
        actions: [
          IconButton(
            icon: Badge(
                label: Text('${_cart.length}'),
                isLabelVisible: _cart.isNotEmpty,
                child: Icon(Icons.shopping_cart_outlined,
                    color: theme.colorScheme.onPrimary)),
            onPressed: () {
              // Show cart summary dialog
              showDialog(
                  context: context,
                  builder: (c) => AlertDialog(
                        title: Text('Quick Cart'),
                        content: SizedBox(
                          width: double.maxFinite,
                          child: _cart.isEmpty
                              ? Text('Cart is empty')
                              : ListView.builder(
                                  shrinkWrap: true,
                                  itemCount: _cart.length,
                                  itemBuilder: (c, i) => ListTile(
                                      title: Text(_cart[i]['name']),
                                      trailing: Text(_cart[i]['price'])),
                                ),
                        ),
                        actions: [
                          TextButton(
                              onPressed: () => Navigator.pop(c),
                              child: Text('Close'))
                        ],
                      ));
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(4.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Upload Banner
            Container(
              padding: EdgeInsets.all(6.w),
              decoration: BoxDecoration(
                gradient: LinearGradient(colors: [
                  theme.colorScheme.secondary,
                  theme.colorScheme.tertiary
                ]),
                borderRadius: BorderRadius.circular(24),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Have a Prescription?',
                      style: theme.textTheme.headlineSmall?.copyWith(
                          color: Colors.white, fontWeight: FontWeight.bold)),
                  SizedBox(height: 1.h),
                  Text(
                      'Upload your doctor\'s prescription and let us organize your medicine delivery.',
                      style: TextStyle(
                          color: Colors.white.withValues(alpha: 0.9))),
                  SizedBox(height: 3.h),
                  if (_uploadSuccess)
                    Container(
                      padding: EdgeInsets.symmetric(
                          vertical: 1.5.h, horizontal: 4.w),
                      decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.2),
                          borderRadius: BorderRadius.circular(12)),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: const [
                          Icon(Icons.check_circle, color: Colors.white),
                          SizedBox(width: 8),
                          Text('Uploaded Successfully',
                              style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold)),
                        ],
                      ),
                    )
                  else
                    ElevatedButton.icon(
                      onPressed: _isUploading ? null : _handleUpload,
                      icon: _isUploading
                          ? SizedBox(
                              width: 20,
                              height: 20,
                              child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: theme.colorScheme.secondary))
                          : Icon(Icons.upload_file),
                      label: Text(_isUploading ? 'Uploading...' : 'Upload Now'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: theme.colorScheme.secondary,
                      ),
                    ),
                ],
              ),
            ),
            SizedBox(height: 4.h),

            // Link to Full Store
            GestureDetector(
              onTap: () => Navigator.pushNamed(context, '/guest-store-page'),
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
                decoration: BoxDecoration(
                  color: theme.colorScheme.surface,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                      color: theme.colorScheme.outline.withValues(alpha: 0.1)),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Browse Full Catalog',
                            style: theme.textTheme.titleMedium
                                ?.copyWith(fontWeight: FontWeight.bold)),
                        Text('Explore medicines & products',
                            style: theme.textTheme.bodySmall?.copyWith(
                                color: theme.colorScheme.onSurfaceVariant)),
                      ],
                    ),
                    Icon(Icons.arrow_forward_ios,
                        size: 16, color: theme.colorScheme.primary),
                  ],
                ),
              ),
            ),
            SizedBox(height: 4.h),

            // Quick Add
            Text('Quick Add Medicine',
                style: theme.textTheme.titleMedium
                    ?.copyWith(fontWeight: FontWeight.bold)),
            SizedBox(height: 1.5.h),
            Container(
              padding: EdgeInsets.all(4.w),
              decoration: BoxDecoration(
                  color: theme.colorScheme.surface,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                      color: theme.colorScheme.outline.withValues(alpha: 0.1))),
              child: Column(
                children: [
                  Row(
                    children: [
                      Expanded(
                          flex: 2,
                          child: TextField(
                              controller: _medNameController,
                              decoration: InputDecoration(
                                  hintText: 'Medicine Name',
                                  filled: true,
                                  fillColor: theme
                                      .colorScheme.surfaceContainerHighest
                                      .withValues(alpha: 0.3),
                                  border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(12),
                                      borderSide: BorderSide.none),
                                  contentPadding:
                                      EdgeInsets.symmetric(horizontal: 16)))),
                      SizedBox(width: 2.w),
                      Expanded(
                          flex: 1,
                          child: TextField(
                              controller: _medPriceController,
                              keyboardType: TextInputType.number,
                              decoration: InputDecoration(
                                  hintText: 'Price',
                                  filled: true,
                                  fillColor: theme
                                      .colorScheme.surfaceContainerHighest
                                      .withValues(alpha: 0.3),
                                  border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(12),
                                      borderSide: BorderSide.none),
                                  contentPadding:
                                      EdgeInsets.symmetric(horizontal: 16)))),
                    ],
                  ),
                  SizedBox(height: 2.h),
                  SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                          onPressed: _quickAdd,
                          child: Text("Add to Cart"),
                          style: ElevatedButton.styleFrom(
                              backgroundColor: theme.colorScheme.secondary,
                              foregroundColor: theme.colorScheme.onSecondary))),
                ],
              ),
            ),
            SizedBox(height: 4.h),

            // Categories
            Text('Shop by Category',
                style: theme.textTheme.titleMedium
                    ?.copyWith(fontWeight: FontWeight.bold)),
            SizedBox(height: 2.h),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: _categories
                    .map((cat) => Padding(
                          padding: EdgeInsets.only(right: 3.w),
                          child: Chip(
                            label: Text(cat),
                            backgroundColor: theme.colorScheme.surface,
                            side: BorderSide(
                                color: theme.colorScheme.outline
                                    .withValues(alpha: 0.2)),
                          ),
                        ))
                    .toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
