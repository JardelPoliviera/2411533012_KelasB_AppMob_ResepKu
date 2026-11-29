import 'dart:convert';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:resepku/models/recipe.dart';
import 'package:resepku/services/recipe_service.dart';

void main() {
  group('Recipe.fromJson', () {
    test('membaca rating int sebagai double dan mengisi nilai bawaan', () {
      final json = <String, dynamic>{
        'id': 1,
        'name': 'Nasi Goreng Spesial',
        'rating': 5,
      };

      final recipe = Recipe.fromJson(json);

      expect(recipe.id, 1);
      expect(recipe.name, 'Nasi Goreng Spesial');
      expect(recipe.rating, 5.0);
      expect(recipe.rating, isA<double>());
      expect(recipe.cuisine, '-');
      expect(recipe.difficulty, '-');
      expect(recipe.prepTimeMinutes, 0);
      expect(recipe.cookTimeMinutes, 0);
      expect(recipe.servings, 1);
      expect(recipe.caloriesPerServing, 0);
      expect(recipe.image, '');
      expect(recipe.ingredients, isEmpty);
      expect(recipe.instructions, isEmpty);
    });
  });

  group('RecipeService', () {
    test('fetchRecipes mengembalikan List<Recipe> dari respons palsu', () async {
      final mockClient = MockClient((request) async {
        expect(request.url.path, '/recipes');
        expect(request.url.queryParameters['limit'], '50');

        final fakeResponse = {
          'recipes': [
            {
              'id': 10,
              'name': 'Rendang Daging',
              'cuisine': 'Indonesian',
              'difficulty': 'Hard',
              'prepTimeMinutes': 30,
              'cookTimeMinutes': 180,
              'servings': 6,
              'caloriesPerServing': 450,
              'rating': 4.9,
              'image': 'https://dummyjson.com/image/rendang.jpg',
              'ingredients': ['Daging sapi', 'Santan', 'Bumbu halus'],
              'instructions': ['Masak santan dan bumbu hingga mengental'],
            },
          ],
          'total': 1,
          'skip': 0,
          'limit': 50,
        };

        return http.Response(jsonEncode(fakeResponse), 200);
      });

      final service = RecipeService(client: mockClient);
      final recipes = await service.fetchRecipes();

      expect(recipes, hasLength(1));
      expect(recipes.first.id, 10);
      expect(recipes.first.name, 'Rendang Daging');
      expect(recipes.first.cuisine, 'Indonesian');
      expect(recipes.first.rating, 4.9);
      expect(recipes.first.ingredients, hasLength(3));
      expect(recipes.first.instructions, hasLength(1));
    });

    test('fetchRecipes melempar RecipeServiceException jika status 404',
        () async {
      final mockClient = MockClient((request) async {
        return http.Response('Not Found', 404);
      });

      final service = RecipeService(client: mockClient);

      expect(
        () => service.fetchRecipes(),
        throwsA(isA<RecipeServiceException>()),
      );
    });
  });
}