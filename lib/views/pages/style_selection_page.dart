import 'package:flutter/material.dart';
import 'package:flutter_application_2/data/constants.dart';
import 'package:flutter_application_2/data/notifier.dart';
import 'package:flutter_application_2/services/firestore_service.dart';
import 'package:flutter_application_2/services/cloth_design_service.dart';

class StyleSelectionPage extends StatefulWidget {
  const StyleSelectionPage({super.key});

  @override
  State<StyleSelectionPage> createState() => _StyleSelectionPageState();
}

class _StyleSelectionPageState extends State<StyleSelectionPage> {
  List<String> selectedStyles = [];
  late Future<List<NigerianClothDesign>> _clothDesignsFuture;
  final _firestoreService = FirestoreService();
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _clothDesignsFuture = ClothDesignService.fetchClothDesigns();
    _loadSavedStyles();
  }

  void _loadSavedStyles() async {
    try {
      final styles = await _firestoreService.getStyleSelection();
      if (mounted) {
        setState(() {
          selectedStyles = styles;
          _isLoading = false;
        });
      }
    } catch (e) {
      setState(() => _isLoading = false);
    }
  }

  void _saveStyles() async {
    try {
      await _firestoreService.saveStyleSelection(selectedStyles);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Styles saved: ${selectedStyles.join(", ")}'),
            backgroundColor: Colors.teal,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Error saving styles')));
      }
    }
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
                  'Nigerian Cloth Designs',
                  style: KTextStyle.largeTitleText.copyWith(
                    color: isDarkMode ? Colors.white : Colors.black,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  'Choose your preferred traditional cloth designs',
                  style: TextStyle(
                    color: isDarkMode ? Colors.grey[400] : Colors.grey[600],
                    fontSize: 14,
                  ),
                ),
                SizedBox(height: 24),
                FutureBuilder<List<NigerianClothDesign>>(
                  future: _clothDesignsFuture,
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return Center(child: CircularProgressIndicator());
                    }

                    if (!snapshot.hasData || snapshot.data!.isEmpty) {
                      return Center(child: Text('No designs available'));
                    }

                    final designs = snapshot.data!;

                    return Column(
                      children: [
                        ListView.builder(
                          shrinkWrap: true,
                          physics: NeverScrollableScrollPhysics(),
                          itemCount: designs.length,
                          itemBuilder: (context, index) {
                            final design = designs[index];
                            final isSelected = selectedStyles.contains(
                              design.name,
                            );

                            return Padding(
                              padding: EdgeInsets.symmetric(vertical: 8),
                              child: GestureDetector(
                                onTap: () {
                                  setState(() {
                                    if (isSelected) {
                                      selectedStyles.remove(design.name);
                                    } else {
                                      selectedStyles.add(design.name);
                                    }
                                  });
                                },
                                child: Container(
                                  decoration: BoxDecoration(
                                    color: isSelected
                                        ? Colors.teal.withOpacity(0.2)
                                        : surfaceColor,
                                    borderRadius: BorderRadius.circular(12),
                                    border: Border.all(
                                      color: isSelected
                                          ? Colors.teal
                                          : (isDarkMode
                                                ? Colors.grey[800]!
                                                : Colors.grey[300]!),
                                      width: isSelected ? 2 : 1,
                                    ),
                                  ),
                                  padding: EdgeInsets.all(12),
                                  child: Row(
                                    children: [
                                      // Image placeholder or actual image
                                      Container(
                                        width: 80,
                                        height: 80,
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(
                                            8,
                                          ),
                                          color: isDarkMode
                                              ? Colors.grey[700]
                                              : Colors.grey[300],
                                        ),
                                        child: ClipRRect(
                                          borderRadius: BorderRadius.circular(
                                            8,
                                          ),
                                          child: Image.network(
                                            design.imageUrl,
                                            fit: BoxFit.cover,
                                            errorBuilder:
                                                (context, error, stackTrace) {
                                                  return Container(
                                                    color: Colors.teal
                                                        .withOpacity(0.2),
                                                    child: Icon(
                                                      Icons.image,
                                                      color: Colors.teal,
                                                    ),
                                                  );
                                                },
                                          ),
                                        ),
                                      ),
                                      SizedBox(width: 12),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Text(
                                                  design.name,
                                                  style: TextStyle(
                                                    fontSize: 16,
                                                    fontWeight: FontWeight.bold,
                                                    color: textColor,
                                                  ),
                                                ),
                                                if (isSelected)
                                                  Icon(
                                                    Icons.check_circle,
                                                    color: Colors.teal,
                                                  ),
                                              ],
                                            ),
                                            SizedBox(height: 4),
                                            Text(
                                              design.region,
                                              style: TextStyle(
                                                fontSize: 12,
                                                color: isDarkMode
                                                    ? Colors.grey[500]
                                                    : Colors.grey[500],
                                              ),
                                            ),
                                            SizedBox(height: 4),
                                            Text(
                                              design.description,
                                              maxLines: 2,
                                              overflow: TextOverflow.ellipsis,
                                              style: TextStyle(
                                                fontSize: 12,
                                                color: isDarkMode
                                                    ? Colors.grey[400]
                                                    : Colors.grey[600],
                                              ),
                                            ),
                                            SizedBox(height: 4),
                                            Wrap(
                                              spacing: 4,
                                              children: design.colors.take(3).map(
                                                (color) {
                                                  final colorMap = {
                                                    'Red': Color(0xFFFF0000),
                                                    'Yellow': Color(0xFFFFFF00),
                                                    'Green': Color(0xFF00FF00),
                                                    'Blue': Color(0xFF0000FF),
                                                    'Orange': Color(0xFFFFA500),
                                                    'Indigo': Color(0xFF4B0082),
                                                    'White': Color(0xFFFFFFFF),
                                                    'Navy': Color(0xFF000080),
                                                    'Gold': Color(0xFFFFD700),
                                                    'Silver': Color(0xFFC0C0C0),
                                                    'Purple': Color(0xFF800080),
                                                    'Black': Color(0xFF000000),
                                                    'Brown': Color(0xFFA52A2A),
                                                    'Ivory': Color(0xFFFFFFF0),
                                                    'Burgundy': Color(
                                                      0xFF800020,
                                                    ),
                                                    'Maroon': Color(0xFF800000),
                                                    'Deep Green': Color(
                                                      0xFF013220,
                                                    ),
                                                    'Beige': Color(0xFFF5F5DC),
                                                    'Cream': Color(0xFFFFFDD0),
                                                  };
                                                  return Container(
                                                    width: 20,
                                                    height: 20,
                                                    decoration: BoxDecoration(
                                                      color:
                                                          colorMap[color] ??
                                                          Colors.grey,
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                            10,
                                                          ),
                                                      border: Border.all(
                                                        color: isDarkMode
                                                            ? Colors.grey[800]!
                                                            : Colors.grey[300]!,
                                                      ),
                                                    ),
                                                  );
                                                },
                                              ).toList(),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            );
                          },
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
                          onPressed: selectedStyles.isEmpty
                              ? null
                              : _saveStyles,
                          child: Text(
                            'Save Preferences',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
