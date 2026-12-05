/// Respons palsu GET /recipes untuk widget test (meniru dummyjson.com).
const recipesJson = '''
{
  "recipes": [
    {
      "id": 1,
      "name": "Classic Margherita Pizza",
      "cuisine": "Italian",
      "difficulty": "Easy",
      "prepTimeMinutes": 20,
      "cookTimeMinutes": 15,
      "servings": 4,
      "caloriesPerServing": 300,
      "rating": 4.6,
      "image": "https://cdn.dummyjson.com/recipe-images/1.webp",
      "ingredients": ["Pizza dough", "Tomato sauce", "Fresh mozzarella cheese"],
      "instructions": ["Preheat the oven.", "Roll out the pizza dough.", "Bake until golden."]
    },
    {
      "id": 2,
      "name": "Vegetarian Stir-Fry",
      "cuisine": "Asian",
      "difficulty": "Medium",
      "prepTimeMinutes": 15,
      "cookTimeMinutes": 20,
      "servings": 3,
      "caloriesPerServing": 250,
      "rating": 4.7,
      "image": "https://cdn.dummyjson.com/recipe-images/2.webp",
      "ingredients": ["Tofu", "Broccoli", "Soy sauce"],
      "instructions": ["Cut the tofu.", "Stir-fry everything."]
    }
  ],
  "total": 2,
  "skip": 0,
  "limit": 50
}
''';
