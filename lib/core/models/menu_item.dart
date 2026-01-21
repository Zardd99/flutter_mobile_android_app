class MenuItem {
  final String id;
  final String name;
  final String description;
  final double price;
  final String categoryId;
  final String image;
  final List<IngredientReference> ingredientReferences;
  final List<String> dietaryTags;
  final bool availability;
  final int preparationTime;
  final bool chefSpecial;
  final double averageRating;
  final int reviewCount;

  MenuItem({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.categoryId,
    required this.image,
    required this.ingredientReferences,
    required this.dietaryTags,
    required this.availability,
    required this.preparationTime,
    required this.chefSpecial,
    required this.averageRating,
    required this.reviewCount,
  });

  factory MenuItem.fromJson(Map<String, dynamic> json) {
    return MenuItem(
      id: json['_id'] ?? json['id'] ?? '',
      name: json['name'] ?? 'Unknown Item',
      description: json['description'] ?? '',
      price: (json['price'] as num?)?.toDouble() ?? 0.0,
      categoryId: json['category'] is Map<String, dynamic>
          ? json['category']['_id'] ?? json['category']['id'] ?? ''
          : json['category'] ?? '',
      image: json['image'] ?? '',
      ingredientReferences:
          (json['ingredientReferences'] as List?)
              ?.map((e) => IngredientReference.fromJson(e))
              .toList() ??
          [],
      dietaryTags: List<String>.from(json['dietaryTags'] ?? []),
      availability: json['availability'] ?? true,
      preparationTime: json['preparationTime'] ?? 0,
      chefSpecial: json['chefSpecial'] ?? false,
      averageRating: (json['averageRating'] as num?)?.toDouble() ?? 0.0,
      reviewCount: json['reviewCount'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'price': price,
      'category': categoryId,
      'image': image,
      'ingredientReferences': ingredientReferences
          .map((e) => e.toJson())
          .toList(),
      'dietaryTags': dietaryTags,
      'availability': availability,
      'preparationTime': preparationTime,
      'chefSpecial': chefSpecial,
      'averageRating': averageRating,
      'reviewCount': reviewCount,
    };
  }
}

class IngredientReference {
  final String ingredientId;
  final double quantity;

  IngredientReference({required this.ingredientId, required this.quantity});

  factory IngredientReference.fromJson(Map<String, dynamic> json) {
    return IngredientReference(
      ingredientId: json['ingredient'],
      quantity: json['quantity'].toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {'ingredient': ingredientId, 'quantity': quantity};
  }
}
