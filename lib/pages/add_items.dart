import 'package:flutter/material.dart';
import '../db/db_helper.dart';
import '../models/bucket_item.dart';

class AddItemPage extends StatefulWidget {
  final BucketItem? item;

  AddItemPage({this.item});

  @override
  _AddItemPageState createState() => _AddItemPageState();
}

class _AddItemPageState extends State<AddItemPage> {
  final _formKey = GlobalKey<FormState>();
  final _placeController = TextEditingController();
  final dbHelper = DBHelper.instance;

  @override
  void initState() {
    super.initState();
    if (widget.item != null) {
      _placeController.text = widget.item!.placeName;
    }
  }

  Future<void> _saveItem() async {
    if (!_formKey.currentState!.validate()) return;

    try {
      if (widget.item == null) {
        // Create new item
        await dbHelper.addBucketItem(
          BucketItem(placeName: _placeController.text),
        );
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('✅ Wish added!')),
        );
      } else {
        // Update existing item
        await dbHelper.updateBucketItem(
          BucketItem(
            id: widget.item!.id,
            placeName: _placeController.text,
            isVisited: widget.item!.isVisited, // Keep the original visited status
          ),
        );
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('✏️ Wish updated!')),
        );
      }
      Navigator.pop(context, true); // Go back and signal success
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('❌ Error saving wish: $e')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.item != null;

    return Scaffold(
      appBar: AppBar(title: Text(isEditing ? 'Edit Wish' : 'Add Wish')),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextFormField(
                controller: _placeController,
                autofocus: true, 
                decoration: InputDecoration(
                  labelText: 'Place I want to go',
                  prefixIcon: Icon(Icons.map_outlined),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12.0),
                  ),
                  filled: true,
                  fillColor: Colors.grey[50],
                ),
                validator: (value) =>
                    value!.isEmpty ? 'Please enter a place' : null,
              ),
              SizedBox(height: 30),
              ElevatedButton.icon(
                onPressed: _saveItem,
                icon: Icon(isEditing ? Icons.check_circle_outline : Icons.save_outlined),
                label: Text(isEditing ? 'Update' : 'Save'),
                style: ElevatedButton.styleFrom(
                  padding: EdgeInsets.symmetric(vertical: 16.0),
                  // The font is applied automatically, but we can still style it
                  textStyle: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12.0),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}