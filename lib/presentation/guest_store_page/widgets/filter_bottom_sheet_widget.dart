import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';
import '../../../widgets/custom_icon_widget.dart';

/// Filter bottom sheet widget for product filtering
///
/// Features:
/// - Price range slider
/// - Brand selection
/// - Rating filter
/// - Apply/Reset actions
class FilterBottomSheetWidget extends StatefulWidget {
  final Function(Map<String, dynamic>) onApplyFilters;

  const FilterBottomSheetWidget({super.key, required this.onApplyFilters});

  @override
  State<FilterBottomSheetWidget> createState() =>
      _FilterBottomSheetWidgetState();
}

class _FilterBottomSheetWidgetState extends State<FilterBottomSheetWidget> {
  RangeValues _priceRange = const RangeValues(0, 100);
  double? _minRating;
  final List<String> _selectedBrands = [];

  final List<String> _availableBrands = [
    'Nature\'s Best',
    'MediCare Plus',
    'HealthTech Pro',
    'Ocean Pure',
    'TempCheck',
    'GutHealth Pro',
    'CleanHands',
    'VitaLife',
    'OxyCheck',
    'FlexWrap',
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      height: 80.h,
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: Column(
        children: [
          Container(
            padding: EdgeInsets.all(4.w),
            decoration: BoxDecoration(
              border: Border(
                bottom: BorderSide(
                  color: theme.colorScheme.outline.withValues(alpha: 0.2),
                ),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Filters', style: theme.textTheme.titleLarge),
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
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsets.all(4.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Price Range', style: theme.textTheme.titleMedium),
                  SizedBox(height: 1.h),
                  RangeSlider(
                    values: _priceRange,
                    min: 0,
                    max: 100,
                    divisions: 20,
                    labels: RangeLabels(
                      '\$${_priceRange.start.toStringAsFixed(0)}',
                      '\$${_priceRange.end.toStringAsFixed(0)}',
                    ),
                    onChanged: (values) {
                      setState(() => _priceRange = values);
                    },
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        '\$${_priceRange.start.toStringAsFixed(0)}',
                        style: theme.textTheme.bodyMedium,
                      ),
                      Text(
                        '\$${_priceRange.end.toStringAsFixed(0)}',
                        style: theme.textTheme.bodyMedium,
                      ),
                    ],
                  ),
                  SizedBox(height: 3.h),
                  Text('Minimum Rating', style: theme.textTheme.titleMedium),
                  SizedBox(height: 1.h),
                  Wrap(
                    spacing: 2.w,
                    children: [4.5, 4.0, 3.5, 3.0].map((rating) {
                      final isSelected = _minRating == rating;
                      return ChoiceChip(
                        label: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            CustomIconWidget(
                              iconName: 'star',
                              color: isSelected
                                  ? theme.colorScheme.onPrimary
                                  : Colors.amber,
                              size: 16,
                            ),
                            SizedBox(width: 1.w),
                            Text(rating.toStringAsFixed(1)),
                          ],
                        ),
                        selected: isSelected,
                        onSelected: (selected) {
                          setState(() {
                            _minRating = selected ? rating : null;
                          });
                        },
                      );
                    }).toList(),
                  ),
                  SizedBox(height: 3.h),
                  Text('Brands', style: theme.textTheme.titleMedium),
                  SizedBox(height: 1.h),
                  ..._availableBrands.map((brand) {
                    final isSelected = _selectedBrands.contains(brand);
                    return CheckboxListTile(
                      title: Text(brand, style: theme.textTheme.bodyMedium),
                      value: isSelected,
                      onChanged: (value) {
                        setState(() {
                          if (value == true) {
                            _selectedBrands.add(brand);
                          } else {
                            _selectedBrands.remove(brand);
                          }
                        });
                      },
                      controlAffinity: ListTileControlAffinity.leading,
                      contentPadding: EdgeInsets.zero,
                    );
                  }),
                ],
              ),
            ),
          ),
          Container(
            padding: EdgeInsets.all(4.w),
            decoration: BoxDecoration(
              border: Border(
                top: BorderSide(
                  color: theme.colorScheme.outline.withValues(alpha: 0.2),
                ),
              ),
            ),
            child: Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {
                      setState(() {
                        _priceRange = const RangeValues(0, 100);
                        _minRating = null;
                        _selectedBrands.clear();
                      });
                    },
                    child: const Text('RESET'),
                  ),
                ),
                SizedBox(width: 3.w),
                Expanded(
                  flex: 2,
                  child: ElevatedButton(
                    onPressed: () {
                      widget.onApplyFilters({
                        'minPrice': _priceRange.start,
                        'maxPrice': _priceRange.end,
                        'minRating': _minRating,
                        'brands': _selectedBrands,
                      });
                      Navigator.pop(context);
                    },
                    child: const Text('APPLY FILTERS'),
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
