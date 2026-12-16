import 'package:flutter/foundation.dart';
import 'package:google_mlkit_translation/google_mlkit_translation.dart';

import 'package:campus_app/pages/mensa/dish_entity.dart';

class MensaTranslationService {
  final OnDeviceTranslatorModelManager _modelManager = OnDeviceTranslatorModelManager();
  final Map<String, String> _cache = {};

  OnDeviceTranslator? _translator;
  TranslateLanguage? _activeTargetLanguage;

  static TranslateLanguage? targetLanguageFor(String languageCode) {
    switch (languageCode) {
      case 'en':
        return TranslateLanguage.english;
      case 'ar':
        return TranslateLanguage.arabic;
      default:
        return null;
    }
  }

  static bool supportsLanguage(String languageCode) {
    return targetLanguageFor(languageCode) != null;
  }

  /// Checks whether both the German source model and target model are downloaded.
  Future<bool> areModelsDownloaded(String languageCode) async {
    final target = targetLanguageFor(languageCode);
    if (target == null) return false;

    final hasGerman = await _modelManager.isModelDownloaded(TranslateLanguage.german.bcpCode);
    final hasTarget = await _modelManager.isModelDownloaded(target.bcpCode);
    return hasGerman && hasTarget;
  }

  /// Downloads the German + target models after explicit user consent.
  /// Sets `isWifiRequired: false` so it works on mobile data when the user taps Download.
  Future<bool> downloadModels(String languageCode) async {
    final target = targetLanguageFor(languageCode);
    if (target == null) return false;

    try {
      if (!await _modelManager.isModelDownloaded(TranslateLanguage.german.bcpCode)) {
        final ok = await _modelManager.downloadModel(
          TranslateLanguage.german.bcpCode,
          isWifiRequired: false,
        );
        if (!ok) return false;
      }

      if (!await _modelManager.isModelDownloaded(target.bcpCode)) {
        final ok = await _modelManager.downloadModel(
          target.bcpCode,
          isWifiRequired: false,
        );
        if (!ok) return false;
      }

      return true;
    } catch (e) {
      debugPrint('Failed to download ML Kit translation models: $e');
      return false;
    }
  }

  Future<OnDeviceTranslator?> _getTranslator(String languageCode) async {
    final target = targetLanguageFor(languageCode);
    if (target == null) return null;

    if (_translator != null && _activeTargetLanguage == target) {
      return _translator;
    }

    await _translator?.close();
    _activeTargetLanguage = target;
    _translator = OnDeviceTranslator(
      sourceLanguage: TranslateLanguage.german,
      targetLanguage: target,
    );
    return _translator;
  }

  Future<String> _translateString(OnDeviceTranslator translator, String languageCode, String text) async {
    if (text.trim().isEmpty) return text;

    final cacheKey = '$languageCode|$text';
    final cached = _cache[cacheKey];
    if (cached != null) return cached;

    try {
      final translated = await translator.translateText(text);
      _cache[cacheKey] = translated;
      return translated;
    } catch (e) {
      debugPrint('Translation failed for "$text": $e');
      return text;
    }
  }

  /// Translates dish titles and categories without modifying the original Hive-cached DishEntities.
  /// Translates dish titles and categories for [onlyDay] (or all days if null)
  /// without modifying the original Hive-cached DishEntities.
  Future<List<DishEntity>> translateDishes(
    List<DishEntity> dishes,
    String languageCode, {
    int? onlyDay,
    bool Function()? isCancelled,
  }) async {
    if (dishes.isEmpty || !supportsLanguage(languageCode)) return dishes;

    final translator = await _getTranslator(languageCode);
    if (translator == null) return dishes;

    final translatedDishes = <DishEntity>[];
    for (final dish in dishes) {
      if (isCancelled?.call() == true) return translatedDishes;

      if (onlyDay != null && dish.date != onlyDay) {
        translatedDishes.add(dish);
        continue;
      }

      final translatedTitle = await _translateString(translator, languageCode, dish.title);
      if (isCancelled?.call() == true) return translatedDishes;

      // Keep 'Speiseplan vom ...' intact so MealCategory localizes it via .arb
      final translatedCategory = dish.category.startsWith('Speiseplan vom ')
          ? dish.category
          : await _translateString(translator, languageCode, dish.category);

      translatedDishes.add(
        DishEntity(
          date: dish.date,
          category: translatedCategory,
          title: translatedTitle,
          price: dish.price,
          infos: dish.infos,
          allergenes: dish.allergenes,
          additives: dish.additives,
        ),
      );
    }
    return translatedDishes;
  }

  Future<void> dispose() async {
    await _translator?.close();
    _translator = null;
    _activeTargetLanguage = null;
  }
}
