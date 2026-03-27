
import 'package:flutter/material.dart';
import 'package:rimir_services_repairs_app/models/service_model.dart';
import 'package:rimir_services_repairs_app/utils/format.dart';
import '../state/app_store.dart';
import '../widgets/primary_button.dart';

class ServiceManagementScreen extends StatefulWidget {
  static const String routeName = '/manage-services';

  const ServiceManagementScreen({super.key});

  @override
  State<ServiceManagementScreen> createState() => _ServiceManagementScreenState();
}

class _ServiceManagementScreenState extends State<ServiceManagementScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _shortController = TextEditingController();
  final TextEditingController _fullController = TextEditingController();
  final TextEditingController _priceController = TextEditingController();
  final TextEditingController _durationController = TextEditingController();

  bool _isAvailable = true;
  String? _editingServiceId;

  bool get isEditing => _editingServiceId != null;

  @override
  void dispose() {
    _nameController.dispose();
    _shortController.dispose();
    _fullController.dispose();
    _priceController.dispose();
    _durationController.dispose();
    super.dispose();
  }

  void _clearForm() {
    setState(() {
      _editingServiceId = null;
      _isAvailable = true;
      _nameController.clear();
      _shortController.clear();
      _fullController.clear();
      _priceController.clear();
      _durationController.clear();
    });
  }

  void _loadForEdit(ServiceModel service) {
    setState(() {
      _editingServiceId = service.id;
      _nameController.text = service.name;
      _shortController.text = service.shortDescription;
      _fullController.text = service.fullDescription;
      _priceController.text = service.price.toStringAsFixed(0);
      _durationController.text = service.estimatedDurationMinutes.toString();
      _isAvailable = service.isAvailable;
    });
  }

  void _saveService() {
    final bool valid = _formKey.currentState?.validate() ?? false;
    if (!valid) return;

    final double price = double.parse(_priceController.text.trim());
    final int duration = int.parse(_durationController.text.trim());
    final store = AppStore.instance;

    if (isEditing) {
      store.updateService(
        ServiceModel(
          id: _editingServiceId!,
          name: _nameController.text.trim(),
          shortDescription: _shortController.text.trim(),
          fullDescription: _fullController.text.trim(),
          price: price,
          estimatedDurationMinutes: duration,
          isAvailable: _isAvailable,
        ),
      );

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Service updated successfully.')),
      );
    } else {
      store.addService(
        name: _nameController.text.trim(),
        shortDescription: _shortController.text.trim(),
        fullDescription: _fullController.text.trim(),
        price: price,
        estimatedDurationMinutes: duration,
        isAvailable: _isAvailable,
      );

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Service added successfully.')),
      );
    }

    _clearForm();
  }

  Future<void> _deleteService(ServiceModel service) async {
    final bool? confirmed = await showDialog<bool>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Delete Service'),
          content: Text(
            'Are you sure you want to remove "${service.name}"?',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context, false);
              },
              child: const Text('No'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context, true);
              },
              child: const Text('Yes, Delete'),
            ),
          ],
        );
      },
    );

    if (confirmed != true) return;

    AppStore.instance.deleteService(service.id);

    if (_editingServiceId == service.id) {
      _clearForm();
    }

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Service deleted successfully.')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final store = AppStore.instance;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Service Management'),
      ),
      body: AnimatedBuilder(
        animation: store,
        builder: (context, child) {
          final services = store.services;

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Card(
                  color: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Form(
                      key: _formKey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            isEditing ? 'Edit Service' : 'Add New Service',
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w800,
                              color: Color(0xFF0B2E59),
                            ),
                          ),
                          const SizedBox(height: 14),
                          TextFormField(
                            controller: _nameController,
                            decoration: const InputDecoration(
                              labelText: 'Service Name',
                            ),
                            validator: (value) {
                              if (value == null || value.trim().isEmpty) {
                                return 'Service name is required.';
                              }
                              return null;
                            },
                          ),
                          const SizedBox(height: 12),
                          TextFormField(
                            controller: _shortController,
                            maxLines: 2,
                            decoration: const InputDecoration(
                              labelText: 'Short Description',
                              alignLabelWithHint: true,
                            ),
                            validator: (value) {
                              if (value == null || value.trim().isEmpty) {
                                return 'Short description is required.';
                              }
                              if (value.trim().length < 12) {
                                return 'Please enter a more descriptive summary.';
                              }
                              return null;
                            },
                          ),
                          const SizedBox(height: 12),
                          TextFormField(
                            controller: _fullController,
                            maxLines: 4,
                            decoration: const InputDecoration(
                              labelText: 'Full Description',
                              alignLabelWithHint: true,
                            ),
                            validator: (value) {
                              if (value == null || value.trim().isEmpty) {
                                return 'Full description is required.';
                              }
                              if (value.trim().length < 20) {
                                return 'Please enter more detail.';
                              }
                              return null;
                            },
                          ),
                          const SizedBox(height: 12),
                          TextFormField(
                            controller: _priceController,
                            keyboardType: const TextInputType.numberWithOptions(
                              decimal: true,
                            ),
                            decoration: const InputDecoration(
                              labelText: 'Price (JMD)',
                            ),
                            validator: (value) {
                              final number = double.tryParse(value?.trim() ?? '');
                              if (number == null || number <= 0) {
                                return 'Enter a valid price.';
                              }
                              return null;
                            },
                          ),
                          const SizedBox(height: 12),
                          TextFormField(
                            controller: _durationController,
                            keyboardType: TextInputType.number,
                            decoration: const InputDecoration(
                              labelText: 'Estimated Duration (Minutes)',
                            ),
                            validator: (value) {
                              final number = int.tryParse(value?.trim() ?? '');
                              if (number == null || number <= 0) {
                                return 'Enter a valid duration.';
                              }
                              return null;
                            },
                          ),
                          const SizedBox(height: 10),
                          SwitchListTile(
                            contentPadding: EdgeInsets.zero,
                            value: _isAvailable,
                            onChanged: (value) {
                              setState(() {
                                _isAvailable = value;
                              });
                            },
                            title: const Text('Service Available'),
                            subtitle: const Text(
                              'Residents can only book services marked as available.',
                            ),
                          ),
                          const SizedBox(height: 10),
                          PrimaryButton(
                            label: isEditing ? 'Save Changes' : 'Add Service',
                            icon: isEditing
                                ? Icons.save_outlined
                                : Icons.add_circle_outline_rounded,
                            onPressed: _saveService,
                          ),
                          const SizedBox(height: 10),
                          SizedBox(
                            width: double.infinity,
                            child: OutlinedButton(
                              onPressed: _clearForm,
                              child: Text(isEditing ? 'Cancel Edit' : 'Clear Form'),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 18),
                const Text(
                  'Current Services',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF0B2E59),
                  ),
                ),
                const SizedBox(height: 12),
                ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: services.length,
                  itemBuilder: (context, index) {
                    final service = services[index];

                    return Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: Card(
                        color: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(18),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(14),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Expanded(
                                    child: Text(
                                      service.name,
                                      style: const TextStyle(
                                        fontSize: 17,
                                        fontWeight: FontWeight.w700,
                                        color: Color(0xFF0B2E59),
                                      ),
                                    ),
                                  ),
                                  IconButton(
                                    onPressed: () => _loadForEdit(service),
                                    icon: const Icon(Icons.edit_outlined),
                                    tooltip: 'Edit',
                                  ),
                                  IconButton(
                                    onPressed: () => _deleteService(service),
                                    icon: const Icon(Icons.delete_outline_rounded),
                                    tooltip: 'Delete',
                                  ),
                                ],
                              ),
                              const SizedBox(height: 6),
                              Text(
                                service.shortDescription,
                                style: TextStyle(
                                  color: Colors.grey.shade700,
                                  height: 1.4,
                                ),
                              ),
                              const SizedBox(height: 10),
                              Wrap(
                                spacing: 8,
                                runSpacing: 8,
                                children: [
                                  _Tag(label: AppFormatters.money(service.price)),
                                  _Tag(
                                    label: AppFormatters.duration(
                                      service.estimatedDurationMinutes,
                                    ),
                                  ),
                                  _Tag(
                                    label: service.isAvailable
                                        ? 'Available'
                                        : 'Unavailable',
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _Tag extends StatelessWidget {
  final String label;

  const _Tag({required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
      decoration: BoxDecoration(
        color: const Color(0xFFF2F6FA),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        label,
        style: const TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}
