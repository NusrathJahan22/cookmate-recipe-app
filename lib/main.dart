
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  runApp(const MyRecipeApp());
}

// ================= RECIPE MODEL =================

class Recipe {
  final String name;
  final String image;
  final String description;
  final int cookingTime;
  final int servings;
  final List<String> ingredients;
  final List<String> instructions;

  const Recipe({
    required this.name,
    required this.image,
    required this.description,
    required this.cookingTime,
    required this.servings,
    required this.ingredients,
    required this.instructions,
  });
}

// ================= RECIPE DATA =================

final List<Recipe> recipes = [
  Recipe(
    name: 'Chicken Biryani 01',
    image: 'assets/images/chicken_biryani.jpg',
    description: 'Delicious chicken biryani with aromatic spices.',
    cookingTime: 20,
    servings: 4,
    ingredients: [
      '500g chicken',
      '2 cups basmati rice',
      '2 onions',
      '1 tomato',
      'Ginger garlic paste',
      'Yogurt 2 cups',
      'Biryani spices',
      'Salt and oil',
    ],
    instructions: [
      'Wash and soak the rice properly.',
      'Marinate chicken with yogurt and spices.',
      'Fry onions until golden brown.',
      'Cook chicken with tomatoes and spices.',
      'Boil rice until almost cooked.',
      'Layer rice over chicken.',
      'Cook on low heat for 15 minutes.',
      'Serve hot and enjoy!',
    ],
  ),
  Recipe(
    name: 'Chicken Curry 02',
    image: 'assets/images/chicken_curry.jpg',
    description: 'Traditional spicy and flavorful chicken curry.',
    cookingTime: 35,
    servings: 3,
    ingredients: [
      '500g chicken',
      '3 onions',
      '2 tomatoes',
      'Ginger garlic paste',
      'Turmeric powder',
      'Chili powder',
      'Coriander powder',
      'Salt and oil',
    ],
    instructions: [
      'Wash the chicken properly.',
      'Chop onions and tomatoes.',
      'Heat oil in a pan.',
      'Fry onions until golden.',
      'Add ginger garlic paste.',
      'Add tomatoes and spices.',
      'Add chicken and cook for 10 minutes.',
      'Add water and simmer until cooked.',
      'Serve with rice or bread.',
    ],
  ),
  Recipe(
    name: 'Chicken Fried Rice 03',
    image: 'assets/images/chicken_fried_rice.jpg',
    description: 'Quick and tasty homemade chicken fried rice.',
    cookingTime: 20,
    servings: 2,
    ingredients: [
      '2 cups cooked rice',
      '200g chicken',
      '1 carrot',
      '2 egg',
      'Green onions',
      'Soy sauce',
      'Black pepper',
      'Cooking oil',
    ],
    instructions: [
      'Cut chicken into small pieces.',
      'Heat oil in a frying pan.',
      'Cook the chicken completely.',
      'Add chopped vegetables.',
      'Add one beaten egg and scramble.',
      'Add cooked rice.',
      'Add soy sauce and black pepper.',
      'Mix well and serve hot.',
    ],
  ),
  Recipe(
    name: 'Grilled Garlic Chicken 04',
    image: 'assets/images/grilled_chicken.jpg',
    description: 'Juicy grilled chicken with delicious garlic flavor.',
    cookingTime: 30,
    servings: 2,
    ingredients: [
      '2 chicken breasts',
      '4 garlic cloves',
      '2 tablespoons olive oil',
      'Lemon juice',
      'Black pepper',
      'Salt',
      'Mixed herbs',
      'herb',
    ],
    instructions: [
      'Mix garlic, oil, lemon juice and herbs.',
      'Season the chicken with the mixture.',
      'Marinate for 20 minutes.',
      'Preheat the grill.',
      'Grill until chicken is fully cooked.',
      'Turn occasionally for even cooking.',
      'Serve with vegetables.',
    ],
  ),
  Recipe(
    name: 'Chicken Soup 05',
    image: 'assets/images/chicken_soup.jpg',
    description: 'Warm, healthy and comforting chicken soup.',
    cookingTime: 45,
    servings: 3,
    ingredients: [
      '300g chicken',
      '1 carrot',
      '1 onion',
      '4 garlic cloves',
      '4 cups chicken stock',
      'Black pepper',
      'Salt',
      'Fresh parsley',
    ],
    instructions: [
      'Cut chicken into small pieces.',
      'Chop all vegetables.',
      'Heat a little oil in a pot.',
      'Add onion and garlic.',
      'Add chicken and cook.',
      'Pour in chicken stock.',
      'Add carrots and seasoning.',
      'Simmer until chicken is fully cooked.',
      'Garnish with parsley and serve.',
    ],
  ),
  Recipe(
    name: 'Chicken Tikka 06',
    image: 'assets/images/chicken_tikka.jpg',
    description: 'Spicy and smoky grilled chicken tikka.',
    cookingTime: 35,
    servings: 10,
    ingredients: [
      '500g boneless chicken',
      '1/2 cup yogurt',
      'Ginger garlic paste',
      'Chili powder',
      'Garam masala',
      'Lemon juice',
      'juice',
      'Salt',
    ],
    instructions: [
      'Cut chicken into cubes.',
      'Mix yogurt and all spices.',
      'Add chicken to the marinade.',
      'Refrigerate for at least 30 minutes.',
      'Put chicken pieces on skewers.',
      'Grill until fully cooked.',
      'Serve with lemon and salad.',
    ],
  ),
  Recipe(
    name: 'Honey Garlic Chicken 07',
    image: 'assets/images/honey_garlic_chicken.jpg',
    description: 'Sweet and savory chicken with garlic sauce.',
    cookingTime: 25,
    servings: 5,
    ingredients: [
      '400g chicken',
      '3 tablespoons honey',
      '3 garlic cloves',
      '2 tablespoons soy sauce',
      '1 tablespoon olive oil',
      'Black pepper',
      'Salt',
      '1  egg',
    ],
    instructions: [
      'Cut chicken into pieces.',
      'Mix honey, garlic and soy sauce.',
      'Heat oil in a pan.',
      'Cook chicken until fully cooked.',
      'Pour in the honey garlic sauce.',
      'Stir until the sauce thickens.',
      'Serve with steamed rice enjoy your food .',
    ],
  ),
  Recipe(
    name: 'Chicken Pasta 08',
    image: 'assets/images/chicken_pasta.jpg',
    description: 'Creamy and delicious chicken pasta.',
    cookingTime: 25,
    servings: 2,
    ingredients: [
      '200g pasta',
      '200g chicken breast',
      '1 cup cream',
      '2 garlic cloves',
      'Parmesan cheese 1',
      'Black pepper',
      'Salt',
      'Olive oil',
    ],
    instructions: [
      'Boil pasta according to package directions.',
      'Cut chicken into small pieces.',
      'Heat olive oil in a pan.',
      'Cook chicken completely.',
      'Add garlic and cream.',
      'Season with salt and pepper.',
      'Add cooked pasta.',
      'Mix and add Parmesan cheese.',
      'Serve warm Enjoy your food .',
    ],
  ),
];

// ================= APP COLORS =================

const Color primaryColor = Color(0xFFFF4D00);
const Color backgroundColor = Color(0xFFFFF7F2);

// ================= MAIN APP =================

class MyRecipeApp extends StatelessWidget {
  const MyRecipeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Chicken Recipes',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: primaryColor,
        ),
        scaffoldBackgroundColor: backgroundColor,
        useMaterial3: true,
        appBarTheme: const AppBarTheme(
          backgroundColor: primaryColor,
          foregroundColor: Colors.white,
          elevation: 0,
        ),
      ),
      home: const HomeScreen(),
    );
  }
}

// ================= FOOD IMAGE WIDGET =================

class FoodImage extends StatelessWidget {
  final String image;
  final double? width;
  final double? height;
  final BoxFit fit;

  const FoodImage({
    super.key,
    required this.image,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
  });

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      image,
      width: width,
      height: height,
      fit: fit,
      errorBuilder: (context, error, stackTrace) {
        return Container(
          width: width,
          height: height,
          color: Colors.orange.shade100,
          child: const Icon(
            Icons.restaurant,
            size: 45,
            color: primaryColor,
          ),
        );
      },
    );
  }
}

// ================= HOME SCREEN =================

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String searchText = '';
  bool showFavorites = false;
  Set<String> favorites = {};
  SharedPreferences? prefs;

  @override
  void initState() {
    super.initState();
    loadFavorites();
  }

  Future<void> loadFavorites() async {
    prefs = await SharedPreferences.getInstance();

    if (!mounted) return;

    setState(() {
      favorites =
          (prefs!.getStringList('favorites') ?? []).toSet();
    });
  }

  Future<void> toggleFavorite(String name) async {
    prefs ??= await SharedPreferences.getInstance();

    final updated = Set<String>.from(favorites);

    if (updated.contains(name)) {
      updated.remove(name);
    } else {
      updated.add(name);
    }

    if (!mounted) return;

    setState(() {
      favorites = updated;
    });

    await prefs!.setStringList(
      'favorites',
      updated.toList(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final filteredRecipes = recipes.where((recipe) {
      final matchesSearch = recipe.name
          .toLowerCase()
          .contains(searchText.toLowerCase());

      final matchesFavorite =
          !showFavorites || favorites.contains(recipe.name);

      return matchesSearch && matchesFavorite;
    }).toList();

    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 85,
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '🍽️ Chicken Recipes With jahan  ',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 23,
              ),
            ),
            Text(
              'Delicious Recipes at Your Hand Enjoy my recipes',
              style: TextStyle(fontSize: 12),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.search, size: 28),
            onPressed: () {
              FocusScope.of(context).requestFocus(
                FocusNode(),
              );
            },
          ),
        ],
      ),

      body: Column(
        children: [
          // SEARCH BAR
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              onChanged: (value) {
                setState(() {
                  searchText = value;
                });
              },
              decoration: InputDecoration(
                hintText: 'Search Jahan chicken recipes...',
                prefixIcon: const Icon(
                  Icons.search,
                  color: primaryColor,
                ),
                filled: true,
                fillColor: Colors.white,
                contentPadding:
                const EdgeInsets.symmetric(vertical: 15),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),

          // SECTION TITLE
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    showFavorites
                        ? 'My Favorites ❤️'
                        : 'Chicken Recipes 🍗',
                    style: const TextStyle(
                      fontSize: 21,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                Text(
                  '${filteredRecipes.length} recipes',
                  style: TextStyle(
                    color: Colors.grey.shade600,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 10),

          // RECIPE LIST
          Expanded(
            child: filteredRecipes.isEmpty
                ? const Center(
              child: Text(
                'No recipes found!',
                style: TextStyle(fontSize: 17),
              ),
            )
                : ListView.builder(
              padding: const EdgeInsets.symmetric(
                horizontal: 14,
                vertical: 5,
              ),
              itemCount: filteredRecipes.length,
              itemBuilder: (context, index) {
                final recipe = filteredRecipes[index];

                return Card(
                  color: Colors.white,
                  elevation: 2,
                  margin: const EdgeInsets.only(
                    bottom: 13,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius:
                    BorderRadius.circular(18),
                  ),
                  child: InkWell(
                    borderRadius:
                    BorderRadius.circular(18),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              RecipeDetailsScreen(
                                recipe: recipe,
                                isFavorite: favorites
                                    .contains(recipe.name),
                                onFavorite: () {
                                  toggleFavorite(recipe.name);
                                },
                              ),
                        ),
                      );
                    },
                    child: Padding(
                      padding: const EdgeInsets.all(10),
                      child: Row(
                        children: [
                          // FOOD PHOTO
                          ClipRRect(
                            borderRadius:
                            BorderRadius.circular(13),
                            child: FoodImage(
                              image: recipe.image,
                              width: 105,
                              height: 95,
                            ),
                          ),

                          const SizedBox(width: 13),

                          // RECIPE INFORMATION
                          Expanded(
                            child: Column(
                              crossAxisAlignment:
                              CrossAxisAlignment.start,
                              children: [
                                Text(
                                  recipe.name,
                                  style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight:
                                    FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  recipe.description,
                                  maxLines: 2,
                                  overflow:
                                  TextOverflow.ellipsis,
                                  style: TextStyle(
                                    fontSize: 13,
                                    color: Colors
                                        .grey.shade700,
                                  ),
                                ),
                                const SizedBox(height: 6),
                                Row(
                                  children: [
                                    const Icon(
                                      Icons.access_time,
                                      size: 15,
                                      color: primaryColor,
                                    ),
                                    const SizedBox(width: 4),
                                    Text(
                                      '${recipe.cookingTime} min',
                                      style: const TextStyle(
                                        fontSize: 12,
                                        color: primaryColor,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),

                          // FAVORITE BUTTON
                          IconButton(
                            onPressed: () {
                              toggleFavorite(recipe.name);
                            },
                            icon: Icon(
                              favorites.contains(recipe.name)
                                  ? Icons.favorite
                                  : Icons.favorite_border,
                              color: Colors.red,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),

      // BOTTOM NAVIGATION
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: showFavorites ? 1 : 0,
        selectedItemColor: primaryColor,
        unselectedItemColor: Colors.grey,
        backgroundColor: Colors.white,
        onTap: (index) {
          setState(() {
            showFavorites = index == 1;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite),
            label: 'Favorites',
          ),
        ],
      ),
    );
  }
}

// ================= RECIPE DETAILS SCREEN =================

class RecipeDetailsScreen extends StatefulWidget {
  final Recipe recipe;
  final bool isFavorite;
  final VoidCallback onFavorite;

  const RecipeDetailsScreen({
    super.key,
    required this.recipe,
    required this.isFavorite,
    required this.onFavorite,
  });

  @override
  State<RecipeDetailsScreen> createState() =>
      _RecipeDetailsScreenState();
}

class _RecipeDetailsScreenState
    extends State<RecipeDetailsScreen> {
  late bool favorite;

  @override
  void initState() {
    super.initState();
    favorite = widget.isFavorite;
  }

  void changeFavorite() {
    setState(() {
      favorite = !favorite;
    });

    widget.onFavorite();
  }

  @override
  Widget build(BuildContext context) {
    final recipe = widget.recipe;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          recipe.name,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          IconButton(
            onPressed: changeFavorite,
            icon: Icon(
              favorite ? Icons.favorite : Icons.favorite_border,
              color: Colors.white,
              size: 27,
            ),
          ),
        ],
      ),

      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // LARGE FOOD IMAGE
            SizedBox(
              width: double.infinity,
              height: 260,
              child: FoodImage(
                image: recipe.image,
                fit: BoxFit.cover,
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // RECIPE NAME
                  Text(
                    recipe.name,
                    style: const TextStyle(
                      fontSize: 27,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 15),

                  // COOKING INFORMATION
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: Colors.orange.shade100,
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Row(
                      mainAxisAlignment:
                      MainAxisAlignment.spaceAround,
                      children: [
                        const Icon(
                          Icons.access_time,
                          color: primaryColor,
                        ),
                        Text('${recipe.cookingTime} min'),
                        const Icon(
                          Icons.restaurant,
                          color: primaryColor,
                        ),
                        Text('${recipe.servings} servings'),
                      ],
                    ),
                  ),

                  const SizedBox(height: 22),

                  // DESCRIPTION
                  Text(
                    recipe.description,
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey.shade700,
                    ),
                  ),

                  const SizedBox(height: 25),

                  // INGREDIENTS HEADING
                  sectionTitle('Ingredients 08🥕'),

                  const SizedBox(height: 12),

                  // INGREDIENTS LIST
                  ...recipe.ingredients.map(
                        (ingredient) => Padding(
                      padding: const EdgeInsets.symmetric(
                        vertical: 7,
                      ),
                      child: Row(
                        children: [
                          const Icon(
                            Icons.circle,
                            size: 10,
                            color: primaryColor,
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              ingredient,
                              style: const TextStyle(fontSize: 16),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 25),

                  // INSTRUCTIONS HEADING
                  sectionTitle('Cooking Instructions 👩‍🍳'),

                  const SizedBox(height: 12),

                  // INSTRUCTIONS LIST
                  ...recipe.instructions.asMap().entries.map(
                        (entry) => Padding(
                      padding: const EdgeInsets.symmetric(
                        vertical: 9,
                      ),
                      child: Row(
                        crossAxisAlignment:
                        CrossAxisAlignment.start,
                        children: [
                          CircleAvatar(
                            radius: 15,
                            backgroundColor: primaryColor,
                            child: Text(
                              '${entry.key + 1}',
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              entry.value,
                              style: const TextStyle(
                                fontSize: 16,
                                height: 1.4,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 25),

                  // FAVORITE BUTTON
                  SizedBox(
                    width: double.infinity,
                    height: 55,
                    child: ElevatedButton.icon(
                      onPressed: changeFavorite,
                      icon: Icon(
                        favorite
                            ? Icons.favorite
                            : Icons.favorite_border,
                      ),
                      label: Text(
                        favorite
                            ? 'Remove from Favorites'
                            : 'Add to Favorites',
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: primaryColor,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 25),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ================= SECTION TITLE =================

Widget sectionTitle(String title) {
  return Container(
    padding: const EdgeInsets.symmetric(
      horizontal: 16,
      vertical: 10,
    ),
    decoration: BoxDecoration(
      color: primaryColor,
      borderRadius: BorderRadius.circular(12),
    ),
    child: Text(
      title,
      style: const TextStyle(
        color: Colors.white,
        fontSize: 18,
        fontWeight: FontWeight.bold,
      ),
    ),
  );
}
