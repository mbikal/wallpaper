import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:wally/services/supabase_service.dart';
import 'package:wally/widgets/app_shell.dart';
import 'package:wally/widgets/footer.dart';
import 'package:wally/widgets/responsive.dart';

class AdminPage extends StatefulWidget {
  const AdminPage({super.key});

  @override
  State<AdminPage> createState() => _AdminPageState();
}

class _AdminPageState extends State<AdminPage> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _imageUrlController = TextEditingController();
  final _thumbnailUrlController = TextEditingController();
  final _resolutionController = TextEditingController();
  final _tagsController = TextEditingController();

  String _device = 'computer';
  String _orientation = 'landscape';
  bool _isActive = true;
  bool _submitting = false;
  String? _message;
  bool _authorized = false;

  String get _adminPassword => dotenv.env['ADMIN_PASSWORD'] ?? '';

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    _imageUrlController.dispose();
    _thumbnailUrlController.dispose();
    _resolutionController.dispose();
    _tagsController.dispose();
    super.dispose();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_authorized) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _promptForPassword();
      });
    }
  }

  Future<void> _promptForPassword() async {
    final controller = TextEditingController();
    final result = await showDialog<String>(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return AlertDialog(
          title: const Text('Admin Access'),
          content: TextField(
            controller: controller,
            obscureText: true,
            decoration: const InputDecoration(
              labelText: 'Password',
              border: OutlineInputBorder(),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(null),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () => Navigator.of(context).pop(controller.text),
              child: const Text('Unlock'),
            ),
          ],
        );
      },
    );

    if (!mounted) return;
    if (_adminPassword.isEmpty) {
      setState(() {
        _message = 'ADMIN_PASSWORD is not set in .env.';
      });
      return;
    }
    if (result == null) {
      setState(() {
        _authorized = false;
      });
      return;
    }
    if (result == _adminPassword) {
      setState(() {
        _authorized = true;
        _message = null;
      });
    } else {
      setState(() {
        _authorized = false;
        _message = 'Incorrect password.';
      });
      _promptForPassword();
    }
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }
    if (!SupabaseService.isEnabled) {
      setState(() {
        _message = 'Supabase is not configured.';
      });
      return;
    }

    setState(() {
      _submitting = true;
      _message = null;
    });

    final tags = _tagsController.text
        .split(',')
        .map((tag) => tag.trim())
        .where((tag) => tag.isNotEmpty)
        .toList();

    try {
      await Supabase.instance.client.from('wallpapers').insert({
        'title': _titleController.text.trim(),
        'description': _descriptionController.text.trim(),
        'image_url': _imageUrlController.text.trim(),
        'thumbnail_url': _thumbnailUrlController.text.trim().isEmpty
            ? null
            : _thumbnailUrlController.text.trim(),
        'device': _device,
        'resolution': _resolutionController.text.trim().isEmpty
            ? null
            : _resolutionController.text.trim(),
        'orientation': _orientation,
        'tags': tags,
        'is_active': _isActive,
      });

      if (!mounted) return;
      setState(() {
        _message = 'Wallpaper added successfully.';
      });
      _formKey.currentState!.reset();
      _titleController.clear();
      _descriptionController.clear();
      _imageUrlController.clear();
      _thumbnailUrlController.clear();
      _resolutionController.clear();
      _tagsController.clear();
      _device = 'computer';
      _orientation = 'landscape';
      _isActive = true;
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _message = 'Failed to add wallpaper: $error';
      });
    } finally {
      if (!mounted) return;
      setState(() {
        _submitting = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return AppShell(
      child: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: Responsive.pagePadding(context),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Admin · Add Wallpaper',
                    style: Theme.of(context).textTheme.headlineLarge,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Protected admin page to add new wallpapers into Supabase.',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: const Color(0xFF4C4C4C),
                        ),
                  ),
                  const SizedBox(height: 24),
                  if (_message != null)
                    Container(
                      padding: const EdgeInsets.all(12),
                      margin: const EdgeInsets.only(bottom: 16),
                      decoration: BoxDecoration(
                        color: _message!.startsWith('Failed')
                            ? const Color(0xFFFFF1F1)
                            : const Color(0xFFF1F9F1),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: _message!.startsWith('Failed')
                              ? const Color(0xFFFFC7C7)
                              : const Color(0xFFC7E6C7),
                        ),
                      ),
                      child: Text(
                        _message!,
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ),
                  if (_authorized)
                    Form(
                      key: _formKey,
                      child: Column(
                        children: [
                          _Field(
                            controller: _titleController,
                            label: 'Title',
                            requiredField: true,
                          ),
                          _Field(
                            controller: _descriptionController,
                            label: 'Description',
                            maxLines: 3,
                          ),
                          _Field(
                            controller: _imageUrlController,
                            label: 'Image URL',
                            requiredField: true,
                          ),
                          _Field(
                            controller: _thumbnailUrlController,
                            label: 'Thumbnail URL',
                          ),
                          _Field(
                            controller: _resolutionController,
                            label: 'Resolution (e.g. 3840x2160)',
                          ),
                          _Field(
                            controller: _tagsController,
                            label: 'Tags (comma separated)',
                          ),
                          const SizedBox(height: 12),
                          Row(
                            children: [
                              Expanded(
                                child: DropdownButtonFormField<String>(
                                  value: _device,
                                  items: const [
                                    DropdownMenuItem(
                                      value: 'computer',
                                      child: Text('Computer'),
                                    ),
                                    DropdownMenuItem(
                                      value: 'tablet',
                                      child: Text('Tablet'),
                                    ),
                                    DropdownMenuItem(
                                      value: 'mobile',
                                      child: Text('Mobile'),
                                    ),
                                  ],
                                  onChanged: (value) {
                                    if (value == null) return;
                                    setState(() {
                                      _device = value;
                                    });
                                  },
                                  decoration: const InputDecoration(
                                    labelText: 'Device',
                                    border: OutlineInputBorder(),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 16),
                              Expanded(
                                child: DropdownButtonFormField<String>(
                                  value: _orientation,
                                  items: const [
                                    DropdownMenuItem(
                                      value: 'landscape',
                                      child: Text('Landscape'),
                                    ),
                                    DropdownMenuItem(
                                      value: 'portrait',
                                      child: Text('Portrait'),
                                    ),
                                    DropdownMenuItem(
                                      value: 'square',
                                      child: Text('Square'),
                                    ),
                                  ],
                                  onChanged: (value) {
                                    if (value == null) return;
                                    setState(() {
                                      _orientation = value;
                                    });
                                  },
                                  decoration: const InputDecoration(
                                    labelText: 'Orientation',
                                    border: OutlineInputBorder(),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          SwitchListTile(
                            value: _isActive,
                            onChanged: (value) {
                              setState(() {
                                _isActive = value;
                              });
                            },
                            title: const Text('Active'),
                            contentPadding: EdgeInsets.zero,
                          ),
                          const SizedBox(height: 16),
                          SizedBox(
                            width: double.infinity,
                            child: ElevatedButton(
                              onPressed: _submitting ? null : _submit,
                              child: _submitting
                                  ? const SizedBox(
                                      height: 18,
                                      width: 18,
                                      child: CircularProgressIndicator(
                                        strokeWidth: 2,
                                        color: Colors.white,
                                      ),
                                    )
                                  : const Text('Add Wallpaper'),
                            ),
                          ),
                        ],
                      ),
                    )
                  else
                    SizedBox(
                      width: double.infinity,
                      child: OutlinedButton(
                        onPressed: _promptForPassword,
                        child: const Text('Unlock Admin'),
                      ),
                    ),
                ],
              ),
            ),
            const WallyFooter(),
          ],
        ),
      ),
    );
  }
}

class _Field extends StatelessWidget {
  const _Field({
    required this.controller,
    required this.label,
    this.maxLines = 1,
    this.requiredField = false,
  });

  final TextEditingController controller;
  final String label;
  final int maxLines;
  final bool requiredField;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextFormField(
        controller: controller,
        maxLines: maxLines,
        validator: requiredField
            ? (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Required';
                }
                return null;
              }
            : null,
        decoration: InputDecoration(
          labelText: label,
          border: const OutlineInputBorder(),
        ),
      ),
    );
  }
}
