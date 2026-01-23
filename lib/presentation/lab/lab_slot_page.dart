import 'package:flutter/material.dart';

class LabSlotPage extends StatefulWidget {
  const LabSlotPage({super.key});

  @override
  _LabSlotPageState createState() => _LabSlotPageState();
}

class _LabSlotPageState extends State<LabSlotPage> {
  final _formKey = GlobalKey<FormState>();
  final _labIdController = TextEditingController();
  final _timeController = TextEditingController();
  final _dateController = TextEditingController();
  bool _isAvailable = false;

  @override
  void dispose() {
    _labIdController.dispose();
    _timeController.dispose();
    _dateController.dispose();
    super.dispose();
  }

  Future<void> _submitForm() async {
    if (_formKey.currentState!.validate()) {
      /*
      final data = {
        'labId': _labIdController.text,
        'time': _timeController.text,
        'date': _dateController.text,
        'isAvailable': _isAvailable,
      };
      
      try {
        // TODO: Implement createLabSlot in ApiService
        // await ApiService().createLabSlot(data);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Lab slot created successfully!')),
        );
        Navigator.of(context).pop();
      } catch (e) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Failed to create lab slot: $e')),
        );
      }
      */
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
            content: Text('Feature coming soon: API integration pending')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Create Lab Slot'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: _labIdController,
                decoration: const InputDecoration(labelText: 'Lab ID'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter a lab ID';
                  }
                  return null;
                },
              ),
              TextFormField(
                controller: _timeController,
                decoration: const InputDecoration(labelText: 'Time'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter a time';
                  }
                  return null;
                },
              ),
              TextFormField(
                controller: _dateController,
                decoration: const InputDecoration(labelText: 'Date'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter a date';
                  }
                  return null;
                },
              ),
              CheckboxListTile(
                title: const Text('Is Available'),
                value: _isAvailable,
                onChanged: (value) {
                  setState(() {
                    _isAvailable = value!;
                  });
                },
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _submitForm,
                child: const Text('Submit'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
