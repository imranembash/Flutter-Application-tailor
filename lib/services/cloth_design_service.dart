class NigerianClothDesign {
  final String id;
  final String name;
  final String description;
  final String imageUrl;
  final String region;
  final List<String> colors;

  NigerianClothDesign({
    required this.id,
    required this.name,
    required this.description,
    required this.imageUrl,
    required this.region,
    required this.colors,
  });
}

class ClothDesignService {
  // Mock data for Nigerian cloth designs
  static final List<NigerianClothDesign> nigerianClothDesigns = [
    NigerianClothDesign(
      id: '1',
      name: 'Ankara',
      description:
          'Vibrant mix of colors with traditional patterns. Perfect for bold fashion statements.',
      imageUrl:
          'https://images.unsplash.com/photo-1594938298603-c8148c4dae35?w=400&h=400&fit=crop',
      region: 'West Africa',
      colors: ['Red', 'Yellow', 'Green', 'Blue', 'Orange'],
    ),
    NigerianClothDesign(
      id: '2',
      name: 'Adire',
      description:
          'Indigo-dyed fabric with white patterns. Known for its elegant tie-dye technique.',
      imageUrl:
          'https://images.unsplash.com/photo-1591488320449-011701bb6629?w=400&h=400&fit=crop',
      region: 'Yoruba Land',
      colors: ['Indigo', 'White', 'Navy'],
    ),
    NigerianClothDesign(
      id: '3',
      name: 'Aso Oke',
      description:
          'Hand-woven fabric used for traditional ceremonies and celebrations.',
      imageUrl:
          'https://images.unsplash.com/photo-1570824096750-62b8f5da1d6b?w=400&h=400&fit=crop',
      region: 'Yoruba Land',
      colors: ['Gold', 'Silver', 'Red', 'Purple'],
    ),
    NigerianClothDesign(
      id: '4',
      name: 'Kente',
      description:
          'Colorful woven strips traditionally worn by royalty. Symbol of prestige.',
      imageUrl:
          'https://images.unsplash.com/photo-1588286840104-8957b019727f?w=400&h=400&fit=crop',
      region: 'Ghana/Nigeria',
      colors: ['Yellow', 'Orange', 'Black', 'Green'],
    ),
    NigerianClothDesign(
      id: '5',
      name: 'Batik',
      description:
          'Wax-resist dyeing technique creating unique artistic patterns.',
      imageUrl:
          'https://images.unsplash.com/photo-1570824096750-62b8f5da1d6b?w=400&h=400&fit=crop',
      region: 'Multi-regional',
      colors: ['Brown', 'Navy', 'White', 'Burgundy'],
    ),
    NigerianClothDesign(
      id: '6',
      name: 'Lace',
      description:
          'Elegant fabric with intricate designs. Premium choice for formal occasions.',
      imageUrl:
          'https://images.unsplash.com/photo-1594938298603-c8148c4dae35?w=400&h=400&fit=crop',
      region: 'Multi-regional',
      colors: ['Black', 'White', 'Ivory', 'Gold'],
    ),
    NigerianClothDesign(
      id: '7',
      name: 'Bogolan',
      description:
          'Handmade fabric with geometric patterns using natural dyes.',
      imageUrl:
          'https://images.unsplash.com/photo-1591488320449-011701bb6629?w=400&h=400&fit=crop',
      region: 'Sahel Region',
      colors: ['Brown', 'Cream', 'Black', 'Beige'],
    ),
    NigerianClothDesign(
      id: '8',
      name: 'Damask',
      description:
          'Luxurious heavyweight fabric with tone-on-tone patterns for elegance.',
      imageUrl:
          'https://images.unsplash.com/photo-1570824096750-62b8f5da1d6b?w=400&h=400&fit=crop',
      region: 'Multi-regional',
      colors: ['Burgundy', 'Navy', 'Maroon', 'Deep Green'],
    ),
  ];

  // Fetch cloth designs (can be replaced with API call)
  static Future<List<NigerianClothDesign>> fetchClothDesigns() async {
    // Simulate API delay
    await Future.delayed(Duration(milliseconds: 500));
    return nigerianClothDesigns;
  }

  // Get a specific cloth design
  static NigerianClothDesign? getClothDesignById(String id) {
    try {
      return nigerianClothDesigns.firstWhere((design) => design.id == id);
    } catch (e) {
      return null;
    }
  }
}
