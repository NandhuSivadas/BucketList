import 'package:flutter/material.dart';
import '../db/db_helper.dart';
import '../models/bucket_item.dart';
import 'add_items.dart'; // Make sure this filename matches yours

class BucketListPage extends StatefulWidget {
  @override
  _BucketListPageState createState() => _BucketListPageState();
}

class _BucketListPageState extends State<BucketListPage> {
  List<BucketItem> items = [];
  final dbHelper = DBHelper.instance;

  @override
  void initState() {
    super.initState();
    _refreshList();
  }

  Future<void> _refreshList() async {
    final data = await dbHelper.getBucketItems();
    setState(() {
      items = data;
    });
  }

  Future<void> _toggleVisited(BucketItem item) async {
    final updatedItem = BucketItem(
      id: item.id,
      placeName: item.placeName,
      isVisited: !item.isVisited, 
    );
    await dbHelper.updateBucketItem(updatedItem);
    _refreshList(); 
  }

  void _addItem() async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => AddItemPage()),
    );
    if (result == true) {
      _refreshList(); 
    }
  }

  void _editItem(BucketItem item) async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => AddItemPage(item: item)),
    );
    if (result == true) {
      _refreshList(); 
    }
  }

  void _deleteItem(BucketItem item) async {
    await dbHelper.deleteBucketItem(item.id!);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('"${item.placeName}" deleted')),
    );
    _refreshList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('My Bucket List'),
      ),
      body: items.isEmpty
          // --- STYLISH EMPTY STATE ---
          ? Container(
              // Match the scaffold background for a seamless look
              color: Colors.cyan[50], 
              child: Center(
                child: Padding(
                  padding: const EdgeInsets.all(32.0), 
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.auto_awesome, 
                        size: 120, 
                        color: Colors.cyan[300], // --- CHANGED TO CYAN ---
                      ),
                      SizedBox(height: 24),
                      Text(
                        'Your Wishlist Awaits', 
                        style: TextStyle(
                          fontSize: 26, 
                          fontWeight: FontWeight.bold,
                          color: Colors.cyan[800], // --- CHANGED TO CYAN ---
                        ),
                      ),
                      SizedBox(height: 12),
                      Text(
                        'Tap the "+" button to add your first wish and start your next adventure!',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 17, 
                          color: Colors.grey[600],
                          height: 1.4, 
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            )
          // --- END OF EMPTY STATE ---
          : ListView.builder(
              padding: EdgeInsets.all(8.0),
              itemCount: items.length,
              itemBuilder: (context, index) {
                final item = items[index];
                final bool isVisited = item.isVisited;

                return Card(
                  elevation: isVisited ? 1.0 : 4.0,
                  color: isVisited ? Colors.cyan[50] : Colors.white, // --- CHANGED TO CYAN ---
                  shadowColor: isVisited ? Colors.transparent : Colors.black54,
                  margin: EdgeInsets.symmetric(vertical: 6.0, horizontal: 8.0),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12.0),
                  ),
                  child: CheckboxListTile(
                    controlAffinity: ListTileControlAffinity.leading,
                    title: GestureDetector(
                      onTap: () {
                        if (!isVisited) {
                          _editItem(item);
                        }
                      },
                      child: Text(
                        item.placeName,
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w500,
                          decoration: isVisited
                              ? TextDecoration.lineThrough
                              : TextDecoration.none,
                          color: isVisited ? Colors.cyan[700] : Colors.black87, // --- CHANGED TO CYAN ---
                        ),
                      ),
                    ),
                    value: isVisited,
                    onChanged: (bool? value) {
                      _toggleVisited(item);
                    },
                    secondary: isVisited
                        ? Icon(Icons.check_circle, color: Colors.cyan[400]) // --- CHANGED TO CYAN ---
                        : IconButton(
                            icon: Icon(Icons.delete_outline, color: Colors.redAccent),
                            onPressed: () => _deleteItem(item),
                          ),
                    contentPadding: EdgeInsets.symmetric(vertical: 4.0, horizontal: 16.0),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: _addItem,
        child: Icon(Icons.add),
        tooltip: 'Add a new wish',
      ),
    );
  }
}