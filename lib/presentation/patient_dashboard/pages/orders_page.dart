import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';
import '../../../routes/app_routes.dart';

class OrdersPage extends StatefulWidget {
  const OrdersPage({super.key});

  @override
  State<OrdersPage> createState() => _OrdersPageState();
}

class _OrdersPageState extends State<OrdersPage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  final List<Map<String, dynamic>> _mockOrders = [
    {
      "id": "ORD-2026-001234",
      "date": "2026-01-18",
      "status": "Delivered",
      "total": 549.00,
      "subtotal": 499.00,
      "deliveryCharge": 50.00,
      "isActive": false,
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
        {"name": "Drepto Shanti Pain Patch", "quantity": 2, "price": 199.50},
        {"name": "Suraveda Relief", "quantity": 1, "price": 100.00},
      ]
    },
    {
      "id": "ORD-2026-001235",
      "date": "2026-01-20",
      "status": "In Transit",
      "total": 249.00,
      "subtotal": 199.00,
      "deliveryCharge": 50.00,
      "isActive": true,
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
        {"name": "MenstroHerb Sheet", "quantity": 1, "price": 199.00},
      ]
    }
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      children: [
        Container(
          color: theme.colorScheme.primary,
          child: TabBar(
            controller: _tabController,
            indicatorColor: theme.colorScheme.onPrimary,
            labelColor: theme.colorScheme.onPrimary,
            unselectedLabelColor:
                theme.colorScheme.onPrimary.withValues(alpha: 0.7),
            tabs: const [
              Tab(text: 'Active'),
              Tab(text: 'Completed'),
            ],
          ),
        ),
        Expanded(
          child: TabBarView(
            controller: _tabController,
            children: [
              _buildOrdersList(context, true),
              _buildOrdersList(context, false),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildOrdersList(BuildContext context, bool active) {
    final orders = _mockOrders.where((o) => o['isActive'] == active).toList();
    final theme = Theme.of(context);

    if (orders.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.receipt_long_outlined, size: 64, color: Colors.grey),
            SizedBox(height: 16),
            Text(active ? 'No active orders found' : 'No completed orders yet',
                style: theme.textTheme.bodyLarge),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: EdgeInsets.all(4.w),
      itemCount: orders.length,
      itemBuilder: (context, index) {
        final order = orders[index];
        return GestureDetector(
          onTap: () {
            Navigator.of(context, rootNavigator: true)
                .pushNamed(AppRoutes.invoice, arguments: order);
          },
          child: Card(
            elevation: 2,
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            margin: EdgeInsets.only(bottom: 2.h),
            child: Padding(
              padding: EdgeInsets.all(4.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(order['id'],
                          style: theme.textTheme.titleMedium
                              ?.copyWith(fontWeight: FontWeight.bold)),
                      Container(
                        padding: EdgeInsets.symmetric(
                            horizontal: 2.w, vertical: 0.5.h),
                        decoration: BoxDecoration(
                          color: active ? Colors.blue[50] : Colors.green[50],
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(order['status'],
                            style: theme.textTheme.labelSmall?.copyWith(
                                color: active
                                    ? Colors.blue[700]
                                    : Colors.green[700],
                                fontWeight: FontWeight.bold)),
                      ),
                    ],
                  ),
                  SizedBox(height: 1.h),
                  Text('Ordered on ${order['date']}',
                      style: theme.textTheme.bodySmall?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant)),
                  SizedBox(height: 1.5.h),
                  Divider(),
                  SizedBox(height: 1.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('${(order['items'] as List).length} Items',
                          style: theme.textTheme.bodyMedium),
                      Text('Total: ₹${order['total']}',
                          style: theme.textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.bold,
                              color: theme.colorScheme.primary)),
                    ],
                  ),
                  SizedBox(height: 1.h),
                  Align(
                    alignment: Alignment.centerRight,
                    child: Text('Tap for Invoice >',
                        style: theme.textTheme.labelSmall
                            ?.copyWith(color: theme.colorScheme.outline)),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
