import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';
import '../../widgets/custom_app_bar.dart';

class InvoicePage extends StatelessWidget {
  const InvoicePage({super.key});

  @override
  Widget build(BuildContext context) {
    final Map<String, dynamic>? order =
        ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;

    // Use passed order or fallback mock data for testing
    final displayOrder = order ??
        {
          "id": "ORD-2026-001234",
          "date": "2026-01-18",
          "status": "Delivered",
          "total": 549.00,
          "subtotal": 499.00,
          "deliveryCharge": 50.00,
          "shippingAddress": {
            "contactNumber": "+91 9876543210",
            "houseNo": "302, Building A",
            "street": "Main Street",
            "city": "Mumbai",
            "state": "Maharashtra",
            "pincode": "400076",
            "country": "India"
          },
          "items": [
            {
              "name": "Drepto Shanti Pain Patch",
              "quantity": 2,
              "price": 199.50
            },
            {"name": "Suraveda Relief", "quantity": 1, "price": 100.00},
          ]
        };

    final theme = Theme.of(context);

    return Scaffold(
      appBar: CustomAppBar(
        title: 'Invoice',
        actions: [
          IconButton(
            icon: const Icon(Icons.print),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
                  content: Text('Printing not supported on mobile app yet.')));
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(4.w),
        child: Container(
          decoration: BoxDecoration(
            color: theme.colorScheme.surface,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 10,
              )
            ],
            border:
                Border.all(color: theme.colorScheme.outline.withOpacity(0.1)),
          ),
          padding: EdgeInsets.all(4.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('INVOICE',
                          style: theme.textTheme.headlineLarge?.copyWith(
                              fontWeight: FontWeight.bold,
                              color: theme.colorScheme.primary)),
                      Text('#${displayOrder['id']}',
                          style: theme.textTheme.bodyMedium?.copyWith(
                              color: theme.colorScheme.onSurfaceVariant)),
                    ],
                  ),
                  // Logo placeholder
                  const Icon(Icons.receipt_long, size: 40, color: Colors.grey),
                ],
              ),
              SizedBox(height: 4.h),

              // Addresses
              Text('Billed To',
                  style: theme.textTheme.labelSmall
                      ?.copyWith(color: theme.colorScheme.outline)),
              SizedBox(height: 0.5.h),
              Text(displayOrder['shippingAddress']['contactNumber'],
                  style: theme.textTheme.titleSmall),
              Text(
                  '${displayOrder['shippingAddress']['houseNo']}, ${displayOrder['shippingAddress']['street']}',
                  style: theme.textTheme.bodySmall),
              Text(
                  '${displayOrder['shippingAddress']['city']}, ${displayOrder['shippingAddress']['state']} - ${displayOrder['shippingAddress']['pincode']}',
                  style: theme.textTheme.bodySmall),

              SizedBox(height: 3.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Date',
                          style: theme.textTheme.labelSmall
                              ?.copyWith(color: theme.colorScheme.outline)),
                      Text(displayOrder['date'],
                          style: theme.textTheme.bodyMedium),
                    ],
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text('Status',
                          style: theme.textTheme.labelSmall
                              ?.copyWith(color: theme.colorScheme.outline)),
                      Container(
                        padding: EdgeInsets.symmetric(
                            horizontal: 2.w, vertical: 0.2.h),
                        decoration: BoxDecoration(
                            color: Colors.green[50],
                            borderRadius: BorderRadius.circular(4)),
                        child: Text(displayOrder['status'],
                            style: TextStyle(
                                color: Colors.green[700],
                                fontWeight: FontWeight.bold,
                                fontSize: 10.sp)),
                      ),
                    ],
                  ),
                ],
              ),
              Divider(height: 4.h),

              // Items
              Table(
                columnWidths: const {
                  0: FlexColumnWidth(3),
                  1: FlexColumnWidth(1),
                  2: FlexColumnWidth(1.5)
                },
                children: [
                  TableRow(
                    children: [
                      Text('Item',
                          style: theme.textTheme.titleSmall
                              ?.copyWith(fontWeight: FontWeight.bold)),
                      Text('Qty',
                          textAlign: TextAlign.center,
                          style: theme.textTheme.titleSmall
                              ?.copyWith(fontWeight: FontWeight.bold)),
                      Text('Price',
                          textAlign: TextAlign.right,
                          style: theme.textTheme.titleSmall
                              ?.copyWith(fontWeight: FontWeight.bold)),
                    ],
                  ),
                  TableRow(children: [
                    SizedBox(height: 1.h),
                    SizedBox(height: 1.h),
                    SizedBox(height: 1.h)
                  ]), // Spacer
                  ...(displayOrder['items'] as List).map((item) => TableRow(
                        children: [
                          Padding(
                              padding: EdgeInsets.symmetric(vertical: 0.5.h),
                              child: Text(item['name'],
                                  style: theme.textTheme.bodyMedium)),
                          Padding(
                              padding: EdgeInsets.symmetric(vertical: 0.5.h),
                              child: Text('${item['quantity']}',
                                  textAlign: TextAlign.center,
                                  style: theme.textTheme.bodyMedium)),
                          Padding(
                              padding: EdgeInsets.symmetric(vertical: 0.5.h),
                              child: Text('₹${item['price']}',
                                  textAlign: TextAlign.right,
                                  style: theme.textTheme.bodyMedium)),
                        ],
                      )),
                ],
              ),
              Divider(height: 4.h),

              // Totals
              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                Text('Subtotal'),
                Text('₹${displayOrder['subtotal']}')
              ]),
              SizedBox(height: 1.h),
              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                Text('Delivery'),
                Text('₹${displayOrder['deliveryCharge']}')
              ]),
              SizedBox(height: 2.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Total',
                      style: theme.textTheme.titleLarge
                          ?.copyWith(fontWeight: FontWeight.bold)),
                  Text('₹${displayOrder['total']}',
                      style: theme.textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: theme.colorScheme.primary))
                ],
              ),

              SizedBox(height: 4.h),
              Center(
                child: Text('Thank you for your business!',
                    style: theme.textTheme.titleMedium
                        ?.copyWith(fontStyle: FontStyle.italic)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
