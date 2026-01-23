import 'package:flutter/material.dart';

class LabCenterPage extends StatefulWidget {
  const LabCenterPage({super.key});

  @override
  _LabCenterPageState createState() => _LabCenterPageState();
}

class _LabCenterPageState extends State<LabCenterPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _locationController = TextEditingController();
  final _ratingController = TextEditingController();
  final _nextAvailableController = TextEditingController();
  final List<String> _categories = [];

  @override
  void dispose() {
    _nameController.dispose();
    _locationController.dispose();
    _ratingController.dispose();
    _nextAvailableController.dispose();
    super.dispose();
  }

  Future<void> _submitForm() async {
    if (_formKey.currentState!.validate()) {
      /*
      final data = {
        'name': _nameController.text,
        'location': _locationController.text,
        'rating': double.tryParse(_ratingController.text) ?? 0.0,
        'categories': _categories,
        'nextAvailable': _nextAvailableController.text,
      };
      
      try {
        // TODO: Implement createLabCenter in ApiService
        // await ApiService().createLabCenter(data);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Lab center created successfully!')),
        );
        Navigator.of(context).pop();
      } catch (e) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Failed to create lab center: $e')),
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
        title: const Text('Create Lab Center'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(labelText: 'Name'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter a name';
                  }
                  return null;
                },
              ),
              TextFormField(
                controller: _locationController,
                decoration: const InputDecoration(labelText: 'Location'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter a location';
                  }
                  return null;
                },
              ),
              TextFormField(
                controller: _ratingController,
                decoration: const InputDecoration(labelText: 'Rating'),
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter a rating';
                  }
                  return null;
                },
              ),
              TextFormField(
                controller: _nextAvailableController,
                decoration: const InputDecoration(labelText: 'Next Available'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter next available date';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),
              const Text('Categories'),
              CheckboxListTile(
                title: const Text('Blood'),
                value: _categories.contains('blood'),
                onChanged: (value) {
                  setState(() {
                    if (value!) {
                      _categories.add('blood');
                    } else {
                      _categories.remove('blood');
                    }
                  });
                },
              ),
              CheckboxListTile(
                title: const Text('Imaging'),
                value: _categories.contains('imaging'),
                onChanged: (value) {
                  setState(() {
                    if (value!) {
                      _categories.add('imaging');
                    } else {
                      _categories.remove('imaging');
                    }
                  });
                },
              ),
              CheckboxListTile(
                title: const Text('Cardio'),
                value: _categories.contains('cardio'),
                onChanged: (value) {
                  setState(() {
                    if (value!) {
                      _categories.add('cardio');
                    } else {
                      _categories.remove('cardio');
                    }
                  });
                },
              ),
              CheckboxListTile(
                title: const Text('Other'),
                value: _categories.contains('other'),
                onChanged: (value) {
                  setState(() {
                    if (value!) {
                      _categories.add('other');
                    } else {
                      _categories.remove('other');
                    }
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
