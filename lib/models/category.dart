class Category {
  final String idCategory;
  final String strCategory;
  final String? strCategoryThumb;
  final String? strCategoryDescription;

  Category({
    required this.idCategory,
    required this.strCategory,
    this.strCategoryThumb,
    this.strCategoryDescription,
  });

  factory Category.fromJson(Map<String, dynamic> json) {
    return Category(
      idCategory: json['idCategory'] ?? json['id']?.toString() ?? '',
      strCategory: json['strCategory'] ?? json['category'] ?? '',
      strCategoryThumb: json['strCategoryThumb'] ?? json['categoryThumb'],
      strCategoryDescription: json['strCategoryDescription'] ?? json['categoryDescription'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'idCategory': idCategory,
      'strCategory': strCategory,
      'strCategoryThumb': strCategoryThumb,
      'strCategoryDescription': strCategoryDescription,
    };
  }
}
