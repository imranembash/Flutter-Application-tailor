import 'package:flutter/material.dart';
import 'package:flutter_application_2/data/constants.dart';
import 'package:flutter_application_2/data/notifier.dart';
import 'package:flutter_application_2/services/firestore_service.dart';

class MeasurementsPage extends StatefulWidget {
  const MeasurementsPage({super.key});

  @override
  State<MeasurementsPage> createState() => _MeasurementsPageState();
}

class _MeasurementsPageState extends State<MeasurementsPage> {
  final _formKey = GlobalKey<FormState>();
  final _firestoreService = FirestoreService();
  bool _isLoading = true;

  // Measurement fields
  final _chestController = TextEditingController();
  final _waistController = TextEditingController();
  final _hipsController = TextEditingController();
  final _shoulderController = TextEditingController();
  final _heightController = TextEditingController();
  final _inseamController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _loadMeasurements();
  }

  void _loadMeasurements() async {
    try {
      final measurements = await _firestoreService.getMeasurements();
      if (measurements != null && mounted) {
        setState(() {
          _chestController.text = measurements['chest'] ?? '';
          _waistController.text = measurements['waist'] ?? '';
          _hipsController.text = measurements['hips'] ?? '';
          _shoulderController.text = measurements['shoulder'] ?? '';
          _heightController.text = measurements['height'] ?? '';
          _inseamController.text = measurements['inseam'] ?? '';
          _isLoading = false;
        });
      } else {
        setState(() => _isLoading = false);
      }
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Error loading measurements')));
      setState(() => _isLoading = false);
    }
  }

  void _saveMeasurements() async {
    if (_formKey.currentState!.validate()) {
      try {
        await _firestoreService.saveMeasurements(
          chest: _chestController.text,
          waist: _waistController.text,
          hips: _hipsController.text,
          shoulder: _shoulderController.text,
          height: _heightController.text,
          inseam: _inseamController.text,
        );
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Measurements saved successfully!'),
              backgroundColor: Colors.teal,
            ),
          );
        }
      } catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text('Error saving measurements')));
        }
      }
    }
  }

  @override
  void dispose() {
    _chestController.dispose();
    _waistController.dispose();
    _hipsController.dispose();
    _shoulderController.dispose();
    _heightController.dispose();
    _inseamController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: isDarkModeNotifier,
      builder: (context, isDarkMode, child) {
        final textColor = isDarkMode ? Colors.white : Colors.black;
        final surfaceColor = isDarkMode
            ? KColors.darkSurface
            : Colors.grey[100];

        if (_isLoading) {
          return Center(child: CircularProgressIndicator());
        }

        return SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Your Measurements',
                  style: KTextStyle.largeTitleText.copyWith(
                    color: isDarkMode ? Colors.white : Colors.black,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  'Keep your measurements updated for accurate tailoring',
                  style: TextStyle(
                    color: isDarkMode ? Colors.grey[400] : Colors.grey[600],
                    fontSize: 14,
                  ),
                ),
                SizedBox(height: 24),
                Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      _buildMeasurementInput(
                        label: 'Chest (in)',
                        controller: _chestController,
                        isDarkMode: isDarkMode,
                      ),
                      SizedBox(height: 16),
                      _buildMeasurementInput(
                        label: 'Waist (in)',
                        controller: _waistController,
                        isDarkMode: isDarkMode,
                      ),
                      SizedBox(height: 16),
                      _buildMeasurementInput(
                        label: 'Hips (in)',
                        controller: _hipsController,
                        isDarkMode: isDarkMode,
                      ),
                      SizedBox(height: 16),
                      _buildMeasurementInput(
                        label: 'Shoulder (in)',
                        controller: _shoulderController,
                        isDarkMode: isDarkMode,
                      ),
                      SizedBox(height: 16),
                      _buildMeasurementInput(
                        label: 'Height (in)',
                        controller: _heightController,
                        isDarkMode: isDarkMode,
                      ),
                      SizedBox(height: 16),
                      _buildMeasurementInput(
                        label: 'Inseam (in)',
                        controller: _inseamController,
                        isDarkMode: isDarkMode,
                      ),
                      SizedBox(height: 32),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.teal,
                          minimumSize: Size(double.infinity, 48),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        onPressed: _saveMeasurements,
                        child: Text(
                          'Save Measurements',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildMeasurementInput({
    required String label,
    required TextEditingController controller,
    required bool isDarkMode,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: TextInputType.number,
      style: TextStyle(color: isDarkMode ? Colors.white : Colors.black),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: TextStyle(
          color: isDarkMode ? Colors.grey[400] : Colors.grey[600],
        ),
        filled: true,
        fillColor: isDarkMode ? KColors.darkSurface : Colors.grey[100],
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(
            color: isDarkMode ? Colors.grey[800]! : Colors.grey[300]!,
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(
            color: isDarkMode ? Colors.grey[800]! : Colors.grey[300]!,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: Colors.teal),
        ),
      ),
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Please enter $label';
        }
        if (double.tryParse(value) == null) {
          return 'Please enter a valid number';
        }
        return null;
      },
    );
  }
}
