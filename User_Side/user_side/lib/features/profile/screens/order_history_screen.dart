import 'package:flutter/material.dart';
import 'package:user_side/core/theme/app_theme.dart';

class OrderHistoryScreen extends StatefulWidget {
  const OrderHistoryScreen({super.key});

  @override
  State<OrderHistoryScreen> createState() => _OrderHistoryScreenState();
}

class _OrderHistoryScreenState extends State<OrderHistoryScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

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

  final List<Map<String, String>> sentOrders = [
    {'id': '#DL123', 'status': 'Delivered', 'person': 'To: John Doe'},
    {'id': '#DL124', 'status': 'In Transit', 'person': 'To: Jane Smith'},
  ];

  final List<Map<String, String>> receivedOrders = [
    {'id': '#DL125', 'status': 'Delivered', 'person': 'From: Emily White'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        title: const Text(
          'My Orders',
          style: TextStyle(
            color: AppTheme.secondaryColor,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        backgroundColor: Colors.white,
        elevation: 1,
        iconTheme: const IconThemeData(color: AppTheme.secondaryColor),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(50),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Material(
              color: Colors.grey.shade200,
              borderRadius: BorderRadius.circular(24),
              child: TabBar(
                controller: _tabController,
                indicator: BoxDecoration(
                  color: AppTheme.primaryColor,
                  borderRadius: BorderRadius.circular(24),
                ),
                indicatorSize: TabBarIndicatorSize.tab, // full width of tab
                labelColor: Colors.white,
                unselectedLabelColor: Colors.grey.shade700,
                tabs: const [
                  Tab(text: 'Sent'),
                  Tab(text: 'Received'),
                ],
              ),
            ),
          ),
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildOrderList(sentOrders),
          _buildOrderList(receivedOrders),
        ],
      ),
    );
  }

  Widget _buildOrderList(List<Map<String, String>> orders) {
    if (orders.isEmpty) {
      return const Center(
        child: Text(
          'No orders found.',
          style: TextStyle(fontSize: 16, color: Colors.grey),
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16.0),
      itemCount: orders.length,
      itemBuilder: (context, index) {
        final order = orders[index];
        final bool delivered = order['status'] == 'Delivered';

        return Card(
          margin: const EdgeInsets.only(bottom: 12.0),
          elevation: 3,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          child: ListTile(
            contentPadding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
            leading: CircleAvatar(
              backgroundColor: AppTheme.primaryColor.withAlpha(51),
              child: Icon(Icons.local_shipping, color: AppTheme.primaryColor),
            ),
            title: Text(
              order['id']!,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            subtitle: Text(
              order['person']!,
              style: const TextStyle(fontSize: 14, color: Colors.grey),
            ),
            trailing: Container(
              padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 12),
              decoration: BoxDecoration(
                color: delivered ? Colors.green.shade100 : Colors.orange.shade100,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                order['status']!,
                style: TextStyle(
                  color: delivered ? Colors.green : Colors.orange,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            onTap: () {},
          ),
        );
      },
    );
  }
}
