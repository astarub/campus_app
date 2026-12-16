// ignore_for_file: avoid_escaping_inner_quotes

import 'package:campus_app/pages/mensa/dish_entity.dart';
import 'package:campus_app/pages/mensa/widgets/meal_category.dart';

class MensaUtils {
  final List<Map<String, dynamic>> restaurantConfig = [
    {
      'name': 'KulturCafé',
      'openingHours': {'1-4': '10:00-20:00', '5': '11:00-16:00', '6': '', '7': ''},
      'imagePath': 'assets/img/qwest.png',
    },
    {
      'name': 'Mensa der RUB',
      'openingHours': {'1-5': '11:00-14:30', '6': '', '7': ''},
      'imagePath': 'assets/img/mensa.png',
    },
    {
      'name': 'Rote Bete',
      'openingHours': {'1-5': '11:00-14:30', '6': '', '7': ''},
      'imagePath': 'assets/img/rotebeete.png',
    },
    {
      'name': 'Q-West',
      'openingHours': {'1-5': '11:15-22:00', '6': '', '7': ''},
      'imagePath': 'assets/img/qwest.png',
    }
  ];

  bool isUppercase(String str) {
    return str == str.toUpperCase();
  }

  /// check if the string contains only numbers
  bool isNumeric(String str) {
    final RegExp numeric = RegExp(r'^-?[0-9]+$');
    return numeric.hasMatch(str);
  }

  /// Parse a list of DishEntity to widget list of type MealCategory.
  List<MealCategory> fromDishListToMealCategoryList({
    required List<DishEntity> entities,
    required int day,
    required void Function(String) onPreferenceTap,
    List<String> mensaPreferences = const [],
    List<String> mensaAllergenes = const [],
  }) {
    // Create a separate list to not edit the one of the SettingsHandler
    final List<String> filteredMensaPreferences = [];
    filteredMensaPreferences.addAll(mensaPreferences);

    // Also show vegan meals, when vegetarian preference is selected
    if (filteredMensaPreferences.contains('V')) {
      filteredMensaPreferences.add('VG');
    }

    final mealCategories = <MealCategory>[];

    // create a set for unique categories
    final categories = <String>{};
    for (final DishEntity dish in entities) {
      categories.add(dish.category);
    }

    for (final category in categories) {
      final meals = <MealItem>[];
      for (final dish in entities.where((dish) => dish.date == day && dish.category == category)) {
        // Do not show meal if user doesn't want this
        if (mensaAllergenes.any(dish.allergenes.contains)) continue;
        if (filteredMensaPreferences.any((e) => dish.infos.contains(e) && !['V', 'VG', 'H'].contains(e))) continue;

        if (!(['V', 'VG', 'H'].any(filteredMensaPreferences.contains) &&
                filteredMensaPreferences.any(dish.infos.contains)) &&
            filteredMensaPreferences.where((e) => e == 'V' || e == 'VG' || e == 'H').isNotEmpty) {
          continue;
        }

        meals.add(
          MealItem(
            name: dish.title,
            price: dish.price,
            infos: dish.infos,
            allergenes: dish.allergenes,
            onPreferenceTap: onPreferenceTap,
          ),
        );
      }
      if (meals.isEmpty) continue;
      mealCategories.add(MealCategory(categoryName: category, meals: meals));
    }

    if (mealCategories.isEmpty) {
      mealCategories.add(const MealCategory(categoryName: 'Kein Speiseplan verfügbar.'));
    }

    return mealCategories;
  }

  /// Hardcoded KulturCafé.
  /// Hardcoded KulturCafé.
  List<MealCategory> buildKulturCafeRestaurant({
    required void Function(String) onPreferenceTap,
    List<String> mensaPreferences = const [],
    List<String> mensaAllergenes = const [],
    String languageCode = 'de',
  }) {
    String t(String de, String en) => languageCode == 'de' ? de : en;

    return <MealCategory>[
      MealCategory(
        categoryName: t('Belegte Brötchen', 'Bread Rolls'),
        meals: [
          MealItem(
            name: t(
              'Käse, Butter, Salat, Gurke und Tomate',
              'Cheese, butter, lettuce, cucumber, and tomato',
            ),
            price: '2,20€',
            onPreferenceTap: onPreferenceTap,
          ),
          MealItem(
            name: t(
              'Salami, Butter, Salat, Gurke und Tomate',
              'Salami, butter, lettuce, cucumber, and tomato',
            ),
            price: '2,20€',
            onPreferenceTap: onPreferenceTap,
          ),
          MealItem(
            name: t(
              'gekochtem Schinken, Butter, Salat, Gurke und Tomate',
              'Cooked ham, butter, lettuce, cucumber, and tomato',
            ),
            price: '2,20€',
            onPreferenceTap: onPreferenceTap,
          ),
          MealItem(
            name: t(
              'rohem Schinken, Butter, Salat, Gurke und Tomate',
              'Cured ham, butter, lettuce, cucumber, and tomato',
            ),
            price: '2,20€',
            onPreferenceTap: onPreferenceTap,
          ),
          MealItem(
            name: t(
              'Putenbrust, Butter, Salat, Gurke und Tomate',
              'Turkey breast, butter, lettuce, cucumber, and tomato',
            ),
            price: '2,20€',
            onPreferenceTap: onPreferenceTap,
          ),
          MealItem(
            name: t(
              'Tofu, Salat, Gurke und Tomate',
              'Tofu, lettuce, cucumber, and tomato',
            ),
            price: '2,20€',
            onPreferenceTap: onPreferenceTap,
          ),
          MealItem(
            name: t(
              'veganem Brotaufstrich, Salat, Gurke und Tomate',
              'Vegan spread, lettuce, cucumber, and tomato',
            ),
            price: '2,20€',
            onPreferenceTap: onPreferenceTap,
          ),
        ],
      ),
      MealCategory(
        categoryName: t('Belegte Baguettes', 'Baguettes'),
        meals: [
          MealItem(
            name: t(
              'Käse (Gouda), Salat, Tomate, Gurke, Ei, Remoulade und Butter',
              'Cheese (Gouda), lettuce, tomato, cucumber, egg, remoulade, and butter',
            ),
            price: '3,80€',
            onPreferenceTap: onPreferenceTap,
          ),
          MealItem(
            name: t(
              'Brie, Salat, Tomate, Gurke, Ei, Remoulade und Butter',
              'Brie, lettuce, tomato, cucumber, egg, remoulade, and butter',
            ),
            price: '3,80€',
            onPreferenceTap: onPreferenceTap,
          ),
          MealItem(
            name: t(
              'Hirtenkäse, Salat, Tomate, Gurke, Ei, Remoulade und Butter',
              'Feta-style cheese, lettuce, tomato, cucumber, egg, remoulade, and butter',
            ),
            price: '3,80€',
            onPreferenceTap: onPreferenceTap,
          ),
          MealItem(
            name: t(
              'Salami, Salat, Tomate, Gurke, Ei, Remoulade und Butter',
              'Salami, lettuce, tomato, cucumber, egg, remoulade, and butter',
            ),
            price: '3,80€',
            onPreferenceTap: onPreferenceTap,
          ),
          MealItem(
            name: t(
              'gekochtem Schinken, Salat, Tomate, Gurke, Ei, Remoulade und Butter',
              'Cooked ham, lettuce, tomato, cucumber, egg, remoulade, and butter',
            ),
            price: '3,80€',
            onPreferenceTap: onPreferenceTap,
          ),
          MealItem(
            name: t(
              'rohem Schinken, Salat, Tomate, Gurke, Ei, Remoulade und Butter',
              'Cured ham, lettuce, tomato, cucumber, egg, remoulade, and butter',
            ),
            price: '3,80€',
            onPreferenceTap: onPreferenceTap,
          ),
          MealItem(
            name: t(
              'Putenbrust, Salat, Tomate, Gurke, Ei, Remoulade und Butter',
              'Turkey breast, lettuce, tomato, cucumber, egg, remoulade, and butter',
            ),
            price: '3,80€',
            onPreferenceTap: onPreferenceTap,
          ),
          MealItem(
            name: t(
              'Tofu, Salat, Tomate, Gurke, Ei, Remoulade und Butter',
              'Tofu, lettuce, tomato, cucumber, egg, remoulade, and butter',
            ),
            price: '3,80€',
            onPreferenceTap: onPreferenceTap,
          ),
          MealItem(
            name: t(
              'veganem Brotaufstrich, Salat, Tomate, Gurke, Ei, Remoulade und Butter',
              'Vegan spread, lettuce, tomato, cucumber, egg, remoulade, and butter',
            ),
            price: '3,80€',
            onPreferenceTap: onPreferenceTap,
          ),
        ],
      ),
      MealCategory(
        categoryName: t('Sandwich-Toasties', 'Toasted Sandwiches'),
        meals: [
          MealItem(
            name: t('Tomate, Ei, Käse und Remoulade', 'Tomato, egg, cheese, and remoulade'),
            price: '3,80€',
            onPreferenceTap: onPreferenceTap,
          ),
          MealItem(
            name: t('Salami, Tomate, Käse und Remoulade', 'Salami, tomato, cheese, and remoulade'),
            price: '3,80€',
            onPreferenceTap: onPreferenceTap,
          ),
          MealItem(
            name: t('gekochten Schinken, Tomate, Käse und Remoulade', 'Cooked ham, tomato, cheese, and remoulade'),
            price: '3,80€',
            onPreferenceTap: onPreferenceTap,
          ),
          MealItem(
            name: t('gekochten Schinken, Ananas, Käse und Remoulade', 'Cooked ham, pineapple, cheese, and remoulade'),
            price: '3,80€',
            onPreferenceTap: onPreferenceTap,
          ),
          MealItem(
            name: t('rohen Schinken, Ananas, Käse und Remoulade', 'Cured ham, pineapple, cheese, and remoulade'),
            price: '3,80€',
            onPreferenceTap: onPreferenceTap,
          ),
          MealItem(
            name: t('Putenbrust, Tomate, Käse und Remoulade', 'Turkey breast, tomato, cheese, and remoulade'),
            price: '3,80€',
            onPreferenceTap: onPreferenceTap,
          ),
          MealItem(
            name: t('Putenbrust, Orange, Käse und Remoulade', 'Turkey breast, orange, cheese, and remoulade'),
            price: '3,80€',
            onPreferenceTap: onPreferenceTap,
          ),
          MealItem(
            name: t(
              'Hirtenkäse, Zwiebeln, Käse und Remoulade',
              'Feta-style cheese, onions, cheese, and remoulade',
            ),
            price: '3,80€',
            onPreferenceTap: onPreferenceTap,
          ),
        ],
      ),
      MealCategory(
        categoryName: t('Suppen', 'Soups'),
        meals: [
          MealItem(
            name: t(
              'Fruchtige Tomatensuppe mit Sahne und geschälten Tomaten (vegetarisch)',
              'Fruity tomato soup with cream and peeled tomatoes (vegetarian)',
            ),
            price: '3,80€',
            onPreferenceTap: onPreferenceTap,
          ),
          MealItem(
            name: t(
              'Ravensberger Champignon-Cremesuppe mit Sahne (vegetarisch)',
              'Ravensberger cream of mushroom soup with cream (vegetarian)',
            ),
            price: '3,80€',
            onPreferenceTap: onPreferenceTap,
          ),
          MealItem(
            name: t(
              'Holländische Lauch-Cremesuppe mit Sauerrahm (vegetarisch)',
              'Dutch cream of leek soup with sour cream (vegetarian)',
            ),
            price: '3,80€',
            onPreferenceTap: onPreferenceTap,
          ),
          MealItem(
            name: t(
              'Ungarische Gulaschsuppe mit Rindfleisch und Paprika',
              'Hungarian goulash soup with beef and bell pepper',
            ),
            price: '3,80€',
            onPreferenceTap: onPreferenceTap,
          ),
          MealItem(
            name: t(
              'Zwiebelsuppe mit Brot und Käse überbacken',
              'Onion soup baked with bread and cheese',
            ),
            price: '3,80€',
            onPreferenceTap: onPreferenceTap,
          ),
        ],
      ),
      MealCategory(
        categoryName: t('Salate', 'Salads'),
        meals: [
          MealItem(
            name: t(
              'Kleiner gemischter Salat: Blattsalat, Tomaten, Gurken',
              'Small mixed salad: leafy greens, tomatoes, cucumbers',
            ),
            price: '4,00€',
            onPreferenceTap: onPreferenceTap,
          ),
          MealItem(
            name: t(
              'Griechischer Salat: Blattsalat, Tomaten, Gurken, Paprika, Oliven, Zwiebeln, Hirtenkäse',
              'Greek salad: leafy greens, tomatoes, cucumbers, bell pepper, olives, onions, feta-style cheese',
            ),
            price: '5,80€',
            onPreferenceTap: onPreferenceTap,
          ),
          MealItem(
            name: t(
              'Italienischer Salat: Blattsalat, Tomaten, Gurken, Mais, Oliven, Peperoni, Gouda',
              'Italian salad: leafy greens, tomatoes, cucumbers, corn, olives, chili peppers, Gouda',
            ),
            price: '5,80€',
            onPreferenceTap: onPreferenceTap,
          ),
          MealItem(
            name: t(
              'Extras: Mais, Ei, Peperoni, Oliven, Hähnchenbruststreifen, Schafskäse, Gouda oder Schinken',
              'Extras: corn, egg, chili peppers, olives, chicken breast strips, feta cheese, Gouda, or ham',
            ),
            price: '1,00€',
            onPreferenceTap: onPreferenceTap,
          ),
        ],
      ),
      MealCategory(
        categoryName: t('Kleine Snacks', 'Small Snacks'),
        meals: [
          MealItem(
            name: t(
              'Portion schwarze Oliven (Als Beilage wird Brot gereicht.)',
              'Portion of black olives (served with bread)',
            ),
            price: '3,40€',
            onPreferenceTap: onPreferenceTap,
          ),
          MealItem(
            name: t(
              'Portion grüne Oliven (Als Beilage wird Brot gereicht.)',
              'Portion of green olives (served with bread)',
            ),
            price: '3,40€',
            onPreferenceTap: onPreferenceTap,
          ),
          MealItem(
            name: t(
              'Portion Peperonis (Als Beilage wird Brot gereicht.)',
              'Portion of chili peppers (served with bread)',
            ),
            price: '3,40€',
            onPreferenceTap: onPreferenceTap,
          ),
          MealItem(
            name: t(
              'Portion Hirtenkäse (Als Beilage wird Brot gereicht.)',
              'Portion of feta-style cheese (served with bread)',
            ),
            price: '3,40€',
            onPreferenceTap: onPreferenceTap,
          ),
        ],
      ),
      MealCategory(
        categoryName: t('Kuchen', 'Cakes'),
        meals: [
          MealItem(
            name: t(
              'Regelmäßig wechselnde Kuchenauswahl ohne Sahne',
              'Regularly changing cake selection without whipped cream',
            ),
            price: '2,20€',
            onPreferenceTap: onPreferenceTap,
          ),
          MealItem(
            name: t(
              'Regelmäßig wechselnde Kuchenauswahl mit Sahne',
              'Regularly changing cake selection with whipped cream',
            ),
            price: '3,20€',
            onPreferenceTap: onPreferenceTap,
          ),
        ],
      ),
      MealCategory(
        categoryName: t('Frische Waffeln', 'Fresh Waffles'),
        meals: [
          MealItem(
            name: t(
              'Portion Waffeln mit Puderzucker',
              'Portion of waffles with powdered sugar',
            ),
            price: '1,80€',
            onPreferenceTap: onPreferenceTap,
          ),
          MealItem(
            name: t(
              'Portion Waffeln mit Puderzucker und Sahne, Erdbeermarmelade, Honig oder Nutella',
              'Portion of waffles with powdered sugar and whipped cream, strawberry jam, honey, or Nutella',
            ),
            price: '2,60€',
            onPreferenceTap: onPreferenceTap,
          ),
          MealItem(
            name: t(
              'Portion Waffeln mit Puderzucker und Heißen Kirschen oder einer Kugel Eis',
              'Portion of waffles with powdered sugar and hot cherries or a scoop of ice cream',
            ),
            price: '2,80€',
            onPreferenceTap: onPreferenceTap,
          ),
        ],
      ),
      MealCategory(
        categoryName: t('Eis', 'Ice Cream'),
        meals: [
          MealItem(
            name: t(
              'Schokolade, Vanille, Erdbeere oder Haselnuss',
              'Chocolate, vanilla, strawberry, or hazelnut',
            ),
            price: '1,00€',
            onPreferenceTap: onPreferenceTap,
          ),
          MealItem(
            name: t('Eiskaffee', 'Iced coffee'),
            price: '3,40€',
            onPreferenceTap: onPreferenceTap,
          ),
          MealItem(
            name: t('Eisschokolade', 'Iced chocolate'),
            price: '3,40€',
            onPreferenceTap: onPreferenceTap,
          ),
        ],
      ),
      MealCategory(
        categoryName: t('Kaffee', 'Coffee'),
        meals: [
          MealItem(name: 'Latte Macchiato', price: '3,40€', onPreferenceTap: onPreferenceTap),
          MealItem(name: t('Becher Kaffee', 'Mug of coffee'), price: '1,40€', onPreferenceTap: onPreferenceTap),
          MealItem(
            name: t('Gepresster Kaffee', 'French press coffee'),
            price: '2,20€',
            onPreferenceTap: onPreferenceTap,
          ),
          MealItem(
            name: t('Gepresster Milchkaffee', 'French press milk coffee'),
            price: '2,20€ / 3,60€',
            onPreferenceTap: onPreferenceTap,
          ),
          MealItem(name: t('Carokaffee', 'Caro grain coffee'), price: '1,40€', onPreferenceTap: onPreferenceTap),
          MealItem(
            name: t('Caromilchkaffee', 'Caro grain milk coffee'),
            price: '2,20€ / 3,60€',
            onPreferenceTap: onPreferenceTap,
          ),
          MealItem(name: 'Cappuccino', price: '2,20€', onPreferenceTap: onPreferenceTap),
          MealItem(name: 'Espresso', price: '1,60€', onPreferenceTap: onPreferenceTap),
          MealItem(name: t('Doppelter Espresso', 'Double espresso'), price: '3,00€', onPreferenceTap: onPreferenceTap),
          MealItem(
            name: t('Kl. Tässchen Macchiato Espresso', 'Small espresso macchiato'),
            price: '1,60€',
            onPreferenceTap: onPreferenceTap,
          ),
          MealItem(
            name: t(
              'Moccacino (Kakao mit gepresstem Kaffee)',
              'Moccacino (hot chocolate with French press coffee)',
            ),
            price: '2,20€ / 3,60€',
            onPreferenceTap: onPreferenceTap,
          ),
          MealItem(
            name: t(
              'Café con hielo (gepr. Kaffee mit Milch und Eiswürfeln, Nur im Sommer!)',
              'Café con hielo (French press coffee with milk and ice cubes, summer only!)',
            ),
            price: '3,40€',
            onPreferenceTap: onPreferenceTap,
          ),
          MealItem(name: t('Eistee - 0,30L', 'Iced tea - 0.30L'), price: '2,20€', onPreferenceTap: onPreferenceTap),
          MealItem(
            name: t('Frappé (Nur im Sommer!)', 'Frappé (summer only!)'),
            price: '3,40€',
            onPreferenceTap: onPreferenceTap,
          ),
        ],
      ),
      MealCategory(
        categoryName: t('Tee', 'Tea'),
        meals: [
          MealItem(
            name: t(
              'Orientalischer Tee (schwarz), Engl. Breakfast, Assam, Earl Grey, Darjeeling, Vanille, Kamille, Pfefferminz, Grüner, Früchte oder Chai-Latte mit Flavour',
              'Oriental tea (black), English Breakfast, Assam, Earl Grey, Darjeeling, vanilla, chamomile, peppermint, green tea, fruit tea, or flavored chai latte',
            ),
            price: '2,20€',
            onPreferenceTap: onPreferenceTap,
          ),
        ],
      ),
      MealCategory(
        categoryName: t('Heißes', 'Hot Drinks'),
        meals: [
          MealItem(name: t('Glas Kakao', 'Glass of hot chocolate'), price: '2,20€', onPreferenceTap: onPreferenceTap),
          MealItem(
            name: t('Glas Kakao mit Sahne', 'Glass of hot chocolate with whipped cream'),
            price: '3,20€',
            onPreferenceTap: onPreferenceTap,
          ),
          MealItem(name: t('Heiße Milch', 'Hot milk'), price: '2,20€', onPreferenceTap: onPreferenceTap),
          MealItem(
            name: t('Heiße Milch mit Honig', 'Hot milk with honey'),
            price: '3,00€',
            onPreferenceTap: onPreferenceTap,
          ),
          MealItem(name: t('Heiße Zitrone', 'Hot lemon'), price: '2,20€', onPreferenceTap: onPreferenceTap),
          MealItem(
            name: t('Glühwein (Nur im Winter!)', 'Mulled wine (Glühwein, winter only!)'),
            price: '2,60€',
            onPreferenceTap: onPreferenceTap,
          ),
          MealItem(
            name: t(
              'Grog (Rum mit heißem Wasser, Nur im Winter!)',
              'Grog (rum with hot water, winter only!)',
            ),
            price: '2,60€',
            onPreferenceTap: onPreferenceTap,
          ),
          MealItem(
            name: t('Tee mit Rum (Nur im Winter!)', 'Tea with rum (winter only!)'),
            price: '4,60€',
            onPreferenceTap: onPreferenceTap,
          ),
          MealItem(
            name: t('Russische Schokolade (Nur im Winter!)', 'Russian hot chocolate (winter only!)'),
            price: '4,60€',
            onPreferenceTap: onPreferenceTap,
          ),
          MealItem(
            name: t('Irish Coffee (Nur im Winter!)', 'Irish Coffee (winter only!)'),
            price: '4,60€',
            onPreferenceTap: onPreferenceTap,
          ),
        ],
      ),
      MealCategory(
        categoryName: t('Alkoholfreies', 'Soft Drinks'),
        meals: [
          MealItem(
            name: t(
              'Coca Cola, Coca Cola light, Fanta, Sprite oder Spezi',
              'Coca Cola, Coca Cola light, Fanta, Sprite, or Spezi',
            ),
            price: '1,60€ / 3,00€',
            onPreferenceTap: onPreferenceTap,
          ),
          MealItem(
            name: 'Ginger Ale, Bitter Lemon, Tonic Water',
            price: '1,80€ / 3,40€',
            onPreferenceTap: onPreferenceTap,
          ),
          MealItem(
            name: t(
              'Bionade (Litschi, Ingwer-Orange, Holunder) - 0,33L',
              'Bionade (lychee, ginger-orange, elderberry) - 0.33L',
            ),
            price: '2,70€',
            onPreferenceTap: onPreferenceTap,
          ),
          MealItem(name: 'Club Mate - 0,33L', price: '2,70€', onPreferenceTap: onPreferenceTap),
          MealItem(name: 'Red Bull - 0,25L', price: '3,20€', onPreferenceTap: onPreferenceTap),
        ],
      ),
      MealCategory(
        categoryName: t('Säfte', 'Juices'),
        meals: [
          MealItem(
            name: t(
              'Apfelsaft, Apfelschorle, Orangensaft, Orangenschorle, Kirsch-Nektar, Bananen-Nektar, Pfirsich-Nektar, KiBa/BaKi, Maracuja-Nektar, Andere Saftschorle oder Tomatensaft',
              'Apple juice, apple spritzer, orange juice, orange spritzer, cherry nectar, banana nectar, peach nectar, KiBa/BaKi, passion fruit nectar, other juice spritzers, or tomato juice',
            ),
            price: '1,80€ / 3,40€',
            onPreferenceTap: onPreferenceTap,
          ),
        ],
      ),
      MealCategory(
        categoryName: t('Wein & Sekt', 'Wine & Sparkling Wine'),
        meals: [
          MealItem(
            name: t('Rotwein (Hausmarke, trocken) - 0,10L', 'Red wine (house wine, dry) - 0.10L'),
            price: '2,50€',
            onPreferenceTap: onPreferenceTap,
          ),
          MealItem(
            name: t('Weißwein (Hausmarke, trocken) - 0,10L', 'White wine (house wine, dry) - 0.10L'),
            price: '2,50€',
            onPreferenceTap: onPreferenceTap,
          ),
          MealItem(
            name: t('Weinschorle (Hausmarke, trocken) - 0,10L', 'Wine spritzer (house wine, dry) - 0.10L'),
            price: '2,50€',
            onPreferenceTap: onPreferenceTap,
          ),
          MealItem(
            name: t('Wein (Flasche) - 0,75L', 'Wine (bottle) - 0.75L'),
            price: '15€',
            onPreferenceTap: onPreferenceTap,
          ),
          MealItem(
            name: t('Sekt (Hausmarke, trocken) - 0,10L', 'Sparkling wine (house brand, dry) - 0.10L'),
            price: '2,50€',
            onPreferenceTap: onPreferenceTap,
          ),
          MealItem(
            name: t('Sekt (Flasche) - 0,75L', 'Sparkling wine (bottle) - 0.75L'),
            price: '15€',
            onPreferenceTap: onPreferenceTap,
          ),
        ],
      ),
      MealCategory(
        categoryName: t('Biere', 'Beers'),
        meals: [
          MealItem(name: 'Brinkhoff\'s No 1', price: '2,70€ / 3,20€', onPreferenceTap: onPreferenceTap),
          MealItem(name: 'Schlösser Alt', price: '2,70€ / 3,20€', onPreferenceTap: onPreferenceTap),
          MealItem(name: t('Radler', 'Radler (shandy)'), price: '2,70€ / 3,20€', onPreferenceTap: onPreferenceTap),
          MealItem(name: t('Alster', 'Alster (shandy)'), price: '2,70€ / 3,20€', onPreferenceTap: onPreferenceTap),
          MealItem(
            name: t('Krefelder', 'Krefelder (Alt beer & cola)'),
            price: '2,70€ / 3,20€',
            onPreferenceTap: onPreferenceTap,
          ),
        ],
      ),
      MealCategory(
        categoryName: t('Flaschenbiere', 'Bottled Beers'),
        meals: [
          MealItem(
            name: t(
              'Franziskaner (Hefe-Weizen hell, dunkel oder Alkoholfrei) - 0,50L',
              'Franziskaner (wheat beer: light, dark, or alcohol-free) - 0.50L',
            ),
            price: '2,30€',
            onPreferenceTap: onPreferenceTap,
          ),
          MealItem(name: 'Beck\'s - 0,33L', price: '2,70€', onPreferenceTap: onPreferenceTap),
          MealItem(name: 'Beck\'s Gold - 0,33L', price: '2,70€', onPreferenceTap: onPreferenceTap),
          MealItem(name: 'Beck\'s Ice - 0,33L', price: '2,70€', onPreferenceTap: onPreferenceTap),
          MealItem(name: 'Beck\'s Green Lemon - 0,33L', price: '2,70€', onPreferenceTap: onPreferenceTap),
          MealItem(
            name: t('Jever Alkoholfrei - 0,33L', 'Jever Alcohol-Free - 0.33L'),
            price: '2,70€',
            onPreferenceTap: onPreferenceTap,
          ),
          MealItem(
            name: t('Malzbier - 0,33L', 'Malt beer (Malzbier) - 0.33L'),
            price: '2,70€',
            onPreferenceTap: onPreferenceTap,
          ),
          MealItem(
            name: t('Berliner Weisse rot/grün - 0,33L', 'Berliner Weisse red/green - 0.33L'),
            price: '2,70€',
            onPreferenceTap: onPreferenceTap,
          ),
          MealItem(name: 'Desperados - 0,33L', price: '2,70€', onPreferenceTap: onPreferenceTap),
        ],
      ),
      MealCategory(
        categoryName: t('Spirituosen', 'Spirits'),
        meals: [
          MealItem(name: 'Amaretto - 2cl', price: '2,50€', onPreferenceTap: onPreferenceTap),
          MealItem(name: 'Bacardi Rum - 2cl', price: '2,50€', onPreferenceTap: onPreferenceTap),
          MealItem(name: 'Havana Rum - 2cl', price: '2,50€', onPreferenceTap: onPreferenceTap),
          MealItem(name: 'Baileys - 2cl', price: '2,50€', onPreferenceTap: onPreferenceTap),
          MealItem(name: 'Ballantine\'s, Scotch - 2cl', price: '2,50€', onPreferenceTap: onPreferenceTap),
          MealItem(name: 'Campari - 2cl', price: '2,50€', onPreferenceTap: onPreferenceTap),
          MealItem(name: 'Gin - 2cl', price: '2,50€', onPreferenceTap: onPreferenceTap),
          MealItem(name: 'Jägermeister - 2cl', price: '2,50€', onPreferenceTap: onPreferenceTap),
          MealItem(name: 'Jim Beam, Bourbon - 2cl', price: '2,50€', onPreferenceTap: onPreferenceTap),
          MealItem(name: 'Johnnie Walker - 2cl', price: '2,50€', onPreferenceTap: onPreferenceTap),
          MealItem(name: 'Ouzo - 2cl', price: '2,50€', onPreferenceTap: onPreferenceTap),
          MealItem(name: 'Martini Bianco - 2cl', price: '2,50€', onPreferenceTap: onPreferenceTap),
          MealItem(name: 'Ramazzotti - 2cl', price: '2,50€', onPreferenceTap: onPreferenceTap),
          MealItem(name: 'Southern Comfort - 2cl', price: '2,50€', onPreferenceTap: onPreferenceTap),
          MealItem(name: 'Tequila Silver - 2cl', price: '2,50€', onPreferenceTap: onPreferenceTap),
          MealItem(name: 'Tequila Gold - 2cl', price: '2,50€', onPreferenceTap: onPreferenceTap),
          MealItem(name: t('Wodka - 2cl', 'Vodka - 2cl'), price: '2,50€', onPreferenceTap: onPreferenceTap),
          MealItem(
            name: t('Red Bull & Wodka - 2cl', 'Red Bull & Vodka - 2cl'),
            price: '3,90€',
            onPreferenceTap: onPreferenceTap,
          ),
          MealItem(name: 'Red Bull & Jägermeister - 2cl', price: '3,90€', onPreferenceTap: onPreferenceTap),
          MealItem(
            name: t('Red Bull & Sekt - 2cl', 'Red Bull & Sparkling Wine - 2cl'),
            price: '3,90€',
            onPreferenceTap: onPreferenceTap,
          ),
          MealItem(
            name: t('Longdrinks zzgl. 1,40€', 'Long drinks (+ €1.40)'),
            price: '3,90€ / 4,30€',
            onPreferenceTap: onPreferenceTap,
          ),
        ],
      ),
    ];
  }
}
