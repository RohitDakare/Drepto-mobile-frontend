import 'package:flutter/material.dart';
import '../../data/services/api_services.dart';

class LabTestBookingPage extends StatefulWidget {
  const LabTestBookingPage({super.key});

  @override
  _LabTestBookingPageState createState() => _LabTestBookingPageState();
}

class _LabTestBookingPageState extends State<LabTestBookingPage> {
  final _formKey = GlobalKey<FormState>();
  final _labIdController = TextEditingController();
  final _testTypeController = TextEditingController(); // Changed from testName
  final _dateController = TextEditingController();
  final _timeSlotController = TextEditingController(); // Changed from time

  // ignore: unused_field
  final LabService _labService = LabService();
  bool _isLoading = false;

  @override
  void dispose() {
    _labIdController.dispose();
    _testTypeController.dispose();
    _dateController.dispose();
    _timeSlotController.dispose();
    super.dispose();
  }

  Future<void> _submitForm() async {
    if (_formKey.currentState!.validate()) {
      setState(() {
        _isLoading = true;
      });

      try {
        await _labService.bookLabTest(
          labCenterId: _labIdController.text,
          testType: _testTypeController.text,
          date: _dateController.text,
          timeSlot: _timeSlotController.text,
        );
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Lab test booked successfully!')),
          );
          Navigator.of(context).pop();
        }
      } catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Failed to book lab test: $e')),
          );
        }
      } finally {
        if (mounted) {
          setState(() {
            _isLoading = false;
          });
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Book Lab Test'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: _labIdController,
                decoration: const InputDecoration(labelText: 'Lab Center ID'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter a lab center ID';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _testTypeController,
                decoration: const InputDecoration(labelText: 'Test Type'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter a test type';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _dateController,
                decoration:
                    const InputDecoration(labelText: 'Date (YYYY-MM-DD)'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter a date';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _timeSlotController,
                decoration: const InputDecoration(labelText: 'Time Slot'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter a time slot';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: _isLoading ? null : _submitForm,
                child: _isLoading
                    ? const SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(strokeWidth: 2))
                    : const Text('Book Test'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
