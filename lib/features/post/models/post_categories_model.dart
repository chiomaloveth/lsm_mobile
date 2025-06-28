import 'package:json_annotation/json_annotation.dart';

part 'post_categories_model.g.dart';

@JsonSerializable()
class PostCategories {
  final bool error;
  final String message;
  final List<PostCategory> data;

  PostCategories({
    required this.error,
    required this.message,
    required this.data,
  });

  factory PostCategories.fromJson(Map<String, dynamic> json) =>
      _$PostCategoriesFromJson(json);

  Map<String, dynamic> toJson() => _$PostCategoriesToJson(this);
}

@JsonSerializable()
class PostCategory {
  @JsonKey(name: '_id')
  final String id;
  final String title;
  final String slug;
  final String createdAt;
  final String updatedAt;
  @JsonKey(name: '__v')
  final int v;

  PostCategory({
    required this.id,
    required this.title,
    required this.slug,
    required this.createdAt,
    required this.updatedAt,
    required this.v,
  });

  factory PostCategory.fromJson(Map<String, dynamic> json) =>
      _$PostCategoryFromJson(json);

  Map<String, dynamic> toJson() => _$PostCategoryToJson(this);
}





// {
//     "error": false,
//     "message": "Categories fetched successfully",
//     "data": [
//         {
//             "_id": "68067f36435f6712fe5133ea",
//             "title": "addiction",
//             "slug": "addiction",
//             "createdAt": "2025-04-21T17:24:06.308Z",
//             "updatedAt": "2025-04-21T17:24:06.308Z",
//             "__v": 0
//         },
//         {
//             "_id": "68067f3f435f6712fe5133ef",
//             "title": "marriage",
//             "slug": "marriage",
//             "createdAt": "2025-04-21T17:24:15.391Z",
//             "updatedAt": "2025-04-21T17:24:15.391Z",
//             "__v": 0
//         },
//         {
//             "_id": "68067f4c435f6712fe5133f6",
//             "title": "anxiety",
//             "slug": "anxiety",
//             "createdAt": "2025-04-21T17:24:28.902Z",
//             "updatedAt": "2025-04-21T17:24:28.902Z",
//             "__v": 0
//         }
//     ]
// }