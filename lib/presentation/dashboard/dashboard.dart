import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/services.dart';

class OrdersDashboard extends StatefulWidget {
  const OrdersDashboard({super.key});

  @override
  _OrdersDashboardState createState() => _OrdersDashboardState();
}

class _OrdersDashboardState extends State<OrdersDashboard> {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  String _selectedFilter = 'all'; // 'all', 'pending', 'delivered'
  String _searchDate = ''; // New variable for search date
  bool _isSearchExpanded = false; // New variable to track search state

  Future<void> updateDeliveredStatus(String docId, bool delivered) async {
    if (delivered) return;

    bool? confirm = await showDialog<bool>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Confirm Delivery'),
          content:
              const Text('Are you sure you want to mark this as delivered?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () => Navigator.of(context).pop(true),
              child: const Text('Confirm'),
            ),
          ],
        );
      },
    );

    if (confirm != true) return;

    try {
      await _firestore.collection('print_stories').doc(docId).update({
        'delivered': true,
      });
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Marked as delivered!')),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error updating status: $e')),
      );
    }
  }

  Future<void> deleteStory(String docId) async {
    try {
      await _firestore.collection('print_stories').doc(docId).delete();
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Story deleted successfully!')),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error deleting story: $e')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Orders Dashboard',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        backgroundColor: Colors.deepPurple,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout, color: Colors.white),
            onPressed: () async {
              try {
                await FirebaseAuth.instance.signOut();
                if (!mounted) return;
                Navigator.of(context).pushReplacementNamed(
                    '/login'); // Or however you navigate to login
              } catch (e) {
                if (!mounted) return;
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Error signing out: $e')),
                );
              }
            },
          ),
        ],
      ),
      body: Column(
        children: [
          Container(
            decoration: BoxDecoration(
              color: Colors.deepPurple,
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.2),
                  spreadRadius: 2,
                  blurRadius: 4,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
                  child: Row(
                    children: [
                      AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        width: _isSearchExpanded
                            ? 250
                            : 48, // Fixed width when expanded
                        height: 48,
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(24),
                          border: Border.all(
                            color: Colors.white.withOpacity(0.3),
                          ),
                        ),
                        child: _isSearchExpanded
                            ? Row(
                                children: [
                                  const SizedBox(width: 12),
                                  Icon(
                                    Icons.calendar_today,
                                    color: Colors.white.withOpacity(0.7),
                                    size: 20,
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: TextField(
                                      decoration: InputDecoration(
                                        hintText: 'YYYY-MM-DD',
                                        hintStyle: TextStyle(
                                          color: Colors.white.withOpacity(0.7),
                                          fontSize: 14,
                                        ),
                                        border: InputBorder.none,
                                      ),
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 14,
                                      ),
                                      onChanged: (value) =>
                                          setState(() => _searchDate = value),
                                      autofocus: true,
                                    ),
                                  ),
                                  IconButton(
                                    icon: const Icon(Icons.close),
                                    iconSize: 20,
                                    color: Colors.white.withOpacity(0.7),
                                    onPressed: () {
                                      setState(() {
                                        _isSearchExpanded = false;
                                        _searchDate = '';
                                      });
                                    },
                                  ),
                                ],
                              )
                            : InkWell(
                                onTap: () {
                                  setState(() {
                                    _isSearchExpanded = true;
                                  });
                                },
                                child: Container(
                                  padding: const EdgeInsets.all(12),
                                  child: Icon(
                                    Icons.search,
                                    color: Colors.white.withOpacity(0.7),
                                  ),
                                ),
                              ),
                      ),
                      const Spacer(), // This will push the filter chips to the right
                      _buildFilterChip('All Orders', 'all'),
                      const SizedBox(width: 12),
                      _buildFilterChip('Pending', 'pending'),
                      const SizedBox(width: 12),
                      _buildFilterChip('Delivered', 'delivered'),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: StreamBuilder<QuerySnapshot>(
              stream: _firestore.collection('print_stories').snapshots(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (snapshot.hasError) {
                  return const Center(child: Text('Error fetching data'));
                }

                if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
                  return const Center(child: Text('No orders found'));
                }

                final orders = snapshot.data!.docs;

                final filteredOrders = orders.where((order) {
                  final data = order.data() as Map<String, dynamic>;
                  final isDelivered = data['delivered'] as bool? ?? false;
                  final createdAt = (data['createdAt'] as Timestamp?)
                          ?.toDate()
                          .toString()
                          .split(' ')[0] ??
                      '';

                  final matchesFilter = _selectedFilter == 'all' ||
                      (_selectedFilter == 'pending' && !isDelivered) ||
                      (_selectedFilter == 'delivered' && isDelivered);

                  final matchesSearch =
                      _searchDate.isEmpty || createdAt.contains(_searchDate);

                  return matchesFilter && matchesSearch;
                }).toList();

                // Sort the filtered orders by the createdAt date in descending order
                filteredOrders.sort((a, b) {
                  final dateA = (a.data() as Map<String, dynamic>)['createdAt']
                      as Timestamp?;
                  final dateB = (b.data() as Map<String, dynamic>)['createdAt']
                      as Timestamp?;
                  return dateB!
                      .compareTo(dateA!); // Sorts from newest to oldest
                });

                if (filteredOrders.isEmpty) {
                  return Center(
                    child: Text(
                      'No ${_selectedFilter == 'pending' ? 'pending' : 'delivered'} orders found',
                      style: const TextStyle(fontSize: 16),
                    ),
                  );
                }

                final ordersByDate = <String, List<QueryDocumentSnapshot>>{};
                for (var order in filteredOrders) {
                  final createdAt = (order.data()
                      as Map<String, dynamic>)['createdAt'] as Timestamp?;
                  final dateKey =
                      createdAt?.toDate().toString().split(' ')[0] ??
                          'Unknown Date';
                  if (!ordersByDate.containsKey(dateKey)) {
                    ordersByDate[dateKey] = [];
                  }
                  ordersByDate[dateKey]!.add(order);
                }

                return ListView(
                  padding: const EdgeInsets.all(16),
                  children: ordersByDate.entries.map((entry) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 8.0),
                          child: Text(
                            entry.key,
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.deepPurple,
                            ),
                          ),
                        ),
                        ...entry.value.map((order) {
                          final data = order.data() as Map<String, dynamic>;
                          final isDelivered =
                              data['delivered'] as bool? ?? false;

                          return Card(
                            elevation: 3,
                            margin: const EdgeInsets.symmetric(
                                horizontal: 16, vertical: 8),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: ExpansionTile(
                              tilePadding: const EdgeInsets.all(16),
                              childrenPadding: const EdgeInsets.all(16),
                              title: Row(
                                children: [
                                  Container(
                                    width: 60,
                                    height: 60,
                                    decoration: BoxDecoration(
                                      color: Colors.deepPurple.withOpacity(0.1),
                                      borderRadius: BorderRadius.circular(30),
                                      border: Border.all(
                                          color: Colors.deepPurple
                                              .withOpacity(0.2)),
                                    ),
                                    child: Center(
                                      child: Text(
                                        (data['name']?.isNotEmpty ?? false)
                                            ? data['name']!
                                                .substring(0, 1)
                                                .toUpperCase()
                                            : 'N/A',
                                        style: const TextStyle(
                                          fontSize: 24,
                                          fontWeight: FontWeight.bold,
                                          color: Colors.deepPurple,
                                        ),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 16),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          data['storyTitle'] ??
                                              'Untitled Story',
                                          style: const TextStyle(
                                            fontSize: 20,
                                            fontWeight: FontWeight.bold,
                                            color: Colors.deepPurple,
                                          ),
                                        ),
                                        const SizedBox(height: 4),
                                        Text(
                                          '${data['name'] ?? 'N/A'} • Age: ${data['age'] ?? 'N/A'}',
                                          style: TextStyle(
                                            color: Colors.grey[600],
                                            fontSize: 14,
                                          ),
                                        ),
                                        const SizedBox(height: 4),
                                        Text(
                                          'Created: ${data['createdAt']?.toDate().toString().split('.')[0] ?? 'N/A'}',
                                          style: TextStyle(
                                            color: Colors.grey[600],
                                            fontSize: 12,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                              trailing: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  _buildStatusChip(data['status'] ?? 'N/A'),
                                  const SizedBox(width: 8),
                                  _buildDeliveryButton(
                                      isDelivered,
                                      () => updateDeliveredStatus(
                                          order.id, isDelivered)),
                                  const SizedBox(width: 8),
                                  _buildDeleteButton(
                                      () => deleteStory(order.id)),
                                ],
                              ),
                              children: [
                                Container(
                                  decoration: BoxDecoration(
                                    color: Colors.grey[50],
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      _buildDetailSection('Character Details', [
                                        _buildDetailRow(
                                            'Gender', data['gender']),
                                        _buildDetailRow(
                                            'Skin Tone', data['skinTone']),
                                        _buildDetailRow(
                                            'Hair Style', data['hairStyle']),
                                        _buildDetailRow(
                                            'Hair Color', data['hairColor']),
                                        _buildDetailRow(
                                            'Eye Color', data['eyeColor']),
                                        _buildDetailRow(
                                            'Body Type', data['bodyType']),
                                        _buildDetailRow('Extra Details',
                                            data['extraDetails']),
                                      ]),
                                      const Divider(height: 32),
                                      _buildDetailSection('Story Information', [
                                        _buildDetailRow(
                                            'Story Title', data['storyTitle']),
                                        _buildDetailRow(
                                            'Language', data['language']),
                                        _buildDetailRow(
                                            'Superpower', data['superpowers']),
                                        _buildDetailRow('Interest Hobbies',
                                            data['interestHobbies']),
                                        _buildStoryIdea(
                                            'Story Idea', data['storyIdea']),
                                      ]),
                                      const Divider(height: 32),
                                      _buildDetailSection('Order Status', [
                                        _buildDetailRow(
                                            'Status', data['status']),
                                        _buildDetailRow('Payment Intent',
                                            data['paymentIntent']),
                                        _buildDetailRow(
                                            'User ID', data['userId']),
                                        if (data['address'] != null)
                                          _buildDetailRow(
                                              'Address', data['address']),
                                      ]),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          );
                        }).toList(),
                      ],
                    );
                  }).toList(),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDetailSection(String title, List<Widget> children) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.withOpacity(0.1)),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.deepPurple,
            ),
          ),
          ...children,
        ],
      ),
    );
  }

  Widget _buildDetailRow(String label, dynamic value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 120,
            child: Text(
              '$label:',
              style: const TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 14,
                color: Colors.black87,
              ),
            ),
          ),
          Expanded(
            child: Text(
              '${value ?? 'N/A'}',
              style: const TextStyle(
                fontSize: 14,
                color: Colors.black87,
                height: 1.4,
              ),
            ),
          ),
          IconButton(
            icon: const Icon(Icons.copy, size: 20),
            onPressed: () {
              Clipboard.setData(ClipboardData(text: '${value ?? 'N/A'}'));
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('$label copied to clipboard')),
              );
            },
            tooltip: 'Copy $label',
          ),
        ],
      ),
    );
  }

  Widget _buildStoryIdea(String label, dynamic value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '$label:',
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                  color: Colors.black87,
                ),
              ),
              IconButton(
                icon: const Icon(Icons.copy, size: 20),
                onPressed: () {
                  Clipboard.setData(ClipboardData(text: '${value ?? 'N/A'}'));
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                        content: Text('Story idea copied to clipboard')),
                  );
                },
                tooltip: 'Copy story idea',
              ),
            ],
          ),
          const SizedBox(height: 12),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.grey[50],
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.grey.withOpacity(0.2)),
            ),
            child: Text(
              '${value ?? 'N/A'}',
              style: const TextStyle(
                fontSize: 14,
                height: 1.5,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterChip(String label, String filterValue) {
    final isSelected = _selectedFilter == filterValue;
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 4),
      child: FilterChip(
        selected: isSelected,
        label: Text(
          label,
          style: TextStyle(
            color: Colors.black,
            fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
            fontSize: 15,
          ),
        ),
        selectedColor: Colors.black.withOpacity(0.3),
        backgroundColor: Colors.white.withOpacity(0.1),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: BorderSide(
            color: isSelected ? Colors.white : Colors.white.withOpacity(0.5),
            width: isSelected ? 2 : 1,
          ),
        ),
        onSelected: (bool selected) =>
            setState(() => _selectedFilter = filterValue),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        elevation: isSelected ? 2 : 0,
        shadowColor:
            isSelected ? Colors.black.withOpacity(0.3) : Colors.transparent,
      ),
    );
  }

  Widget _buildStatusChip(String status) {
    Color chipColor;
    switch (status.toLowerCase()) {
      case 'paid':
        chipColor = Colors.green;
        break;
      case 'pending':
        chipColor = Colors.orange;
        break;
      default:
        chipColor = Colors.grey;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: chipColor.withOpacity(0.1),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: chipColor),
      ),
      child: Text(
        status.toUpperCase(),
        style: TextStyle(
          color: chipColor,
          fontWeight: FontWeight.bold,
          fontSize: 12,
        ),
      ),
    );
  }

  Widget _buildDeliveryButton(bool isDelivered, VoidCallback onPressed) {
    return ElevatedButton.icon(
      onPressed: isDelivered ? null : onPressed,
      icon: Icon(
        isDelivered ? Icons.check_circle : Icons.local_shipping,
        size: 18,
      ),
      label: Text(isDelivered ? 'Delivered' : 'Mark Delivered'),
      style: ElevatedButton.styleFrom(
        backgroundColor: isDelivered ? Colors.green : Colors.blue,
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      ),
    );
  }

  Widget _buildDeleteButton(VoidCallback onPressed) {
    return IconButton(
      onPressed: onPressed,
      icon: const Icon(Icons.delete_outline),
      color: Colors.red,
      tooltip: 'Delete Story',
    );
  }
}
