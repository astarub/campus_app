import 'dart:async';
import 'dart:io' show Platform;
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:campus_app/core/themes.dart';
import 'package:campus_app/core/settings.dart';
import 'package:campus_app/core/injection.dart';
import 'package:campus_app/core/failures.dart';
import 'package:campus_app/pages/mensa/dish_entity.dart';
import 'package:campus_app/pages/mensa/mensa_usecases.dart';
import 'package:campus_app/pages/home/widgets/page_navigation_animation.dart';
import 'package:campus_app/pages/mensa/widgets/day_selection.dart';
import 'package:campus_app/pages/mensa/widgets/expandable_restaurant.dart';
import 'package:campus_app/pages/mensa/widgets/preferences_popup.dart';
import 'package:campus_app/pages/mensa/widgets/allergenes_popup.dart';
import 'package:campus_app/utils/widgets/campus_button.dart';
import 'package:campus_app/utils/widgets/scroll_to_top_button.dart';
import 'package:campus_app/utils/pages/mensa_utils.dart';

import 'package:campus_app/l10n/l10n.dart';
import 'package:campus_app/pages/mensa/mensa_translation_service.dart';
import 'package:campus_app/utils/widgets/bubble_message.dart';
import 'package:campus_app/utils/widgets/bubble_service.dart';

class MensaPage extends StatefulWidget {
  final GlobalKey<NavigatorState> mainNavigatorKey;
  final GlobalKey<AnimatedEntryState> pageEntryAnimationKey;
  final GlobalKey<AnimatedExitState> pageExitAnimationKey;

  const MensaPage({
    super.key,
    required this.mainNavigatorKey,
    required this.pageEntryAnimationKey,
    required this.pageExitAnimationKey,
  });

  @override
  State<MensaPage> createState() => MensaPageState();
}

class MensaPageState extends State<MensaPage> with WidgetsBindingObserver, AutomaticKeepAliveClientMixin<MensaPage> {
  final ScrollController scrollController = ScrollController();

  late Settings settings;

  final MensaUsecases mensaUsecases = sl<MensaUsecases>();
  final MensaUtils mensaUtils = sl<MensaUtils>();

  late List<DishEntity> mensaDishes = [];
  late List<DishEntity> roteBeeteDishes = [];
  late List<DishEntity> qwestDishes = [];
  late List<Failure> failures = [];

  final MensaTranslationService _translationService = MensaTranslationService();
  List<DishEntity> _translatedMensaDishes = [];
  List<DishEntity> _translatedRoteBeeteDishes = [];
  List<DishEntity> _translatedQwestDishes = [];

  bool _isDownloadingModel = false;
  bool _isTranslating = false;
  bool _modelsReadyForCurrentLang = false;
  String? _lastLanguageCode;

  int _translationGeneration = 0;

  late int selectedDay;

  DateTime selectedDate = DateTime.now().weekday == 6
      ? DateTime.now().subtract(const Duration(days: 1))
      : DateTime.now().weekday == 7
          ? DateTime.now().subtract(const Duration(days: 2))
          : DateTime.now();

  StreamController<DateTime> streamController = StreamController<DateTime>.broadcast();

  Future<void> _syncTranslationState(String languageCode) async {
    if (!MensaTranslationService.supportsLanguage(languageCode)) {
      if (!mounted) return;
      setState(() {
        _modelsReadyForCurrentLang = false;
      });
      return;
    }

    final downloaded = await _translationService.areModelsDownloaded(languageCode);
    if (!mounted) return;
    setState(() {
      _modelsReadyForCurrentLang = downloaded;
    });

    if (downloaded && settings.translateMensaMenus) {
      await _translateAllDishes(languageCode);
    }
  }

  Future<void> _translateAllDishes(String languageCode) async {
    if (!MensaTranslationService.supportsLanguage(languageCode)) return;

    final generation = ++_translationGeneration;
    bool isCancelled() => !mounted || generation != _translationGeneration;

    if (mounted) {
      setState(() => _isTranslating = true);
    }

    final translatedMensa = await _translationService.translateDishes(
      mensaDishes,
      languageCode,
      onlyDay: selectedDay,
      isCancelled: isCancelled,
    );
    final translatedRoteBeete = await _translationService.translateDishes(
      roteBeeteDishes,
      languageCode,
      onlyDay: selectedDay,
      isCancelled: isCancelled,
    );
    final translatedQwest = await _translationService.translateDishes(
      qwestDishes,
      languageCode,
      onlyDay: selectedDay,
      isCancelled: isCancelled,
    );

    if (isCancelled()) return;
    setState(() {
      _translatedMensaDishes = translatedMensa;
      _translatedRoteBeeteDishes = translatedRoteBeete;
      _translatedQwestDishes = translatedQwest;
      _isTranslating = false;
    });
  }

  Future<void> _onToggleMenuTranslation(bool enable) async {
    final languageCode = Localizations.localeOf(context).languageCode;
    final l10n = AppLocalizations.of(context)!;
    final settingsHandler = Provider.of<SettingsHandler>(context, listen: false);

    // Quick toggle OFF -> immediately revert to original German dishes
    if (!enable) {
      _translationGeneration++;
      setState(() => _isTranslating = false);
      settingsHandler.currentSettings = settingsHandler.currentSettings.copyWith(
        translateMensaMenus: false,
      );
      return;
    }

    // Check if models are already on-device
    final alreadyDownloaded = await _translationService.areModelsDownloaded(languageCode);
    if (!mounted) return;

    if (!alreadyDownloaded) {
      final agreed = await showDialog<bool>(
        context: context,
        builder: (ctx) => AlertDialog(
          title: Text(l10n.mensaTranslateDialogTitle),
          content: Text(l10n.mensaTranslateDialogBody),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: Text(l10n.cancel),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(ctx, true),
              child: Text(l10n.mensaTranslateDialogConfirm),
            ),
          ],
        ),
      );

      if (agreed != true || !mounted) return;

      setState(() => _isDownloadingModel = true);
      final downloaded = await _translationService.downloadModels(languageCode);
      if (!mounted) return;
      setState(() {
        _isDownloadingModel = false;
        _modelsReadyForCurrentLang = downloaded;
      });

      if (!downloaded) {
        BubbleService().show(
          context,
          message: l10n.mensaTranslateDownloadFailed,
          type: BubbleType.error,
          top: 20,
          duration: const Duration(seconds: 3),
        );
        return;
      }
    } else {
      setState(() => _modelsReadyForCurrentLang = true);
    }

    settingsHandler.currentSettings = settingsHandler.currentSettings.copyWith(
      translateMensaMenus: true,
    );
    await _translateAllDishes(languageCode);
  }

  /// This function initiates the loading of the mensa data (and caching)
  Future<void> loadData() async {
    final Future<Map<String, List<dynamic>>> updatedDishes = mensaUsecases.updateDishesAndFailures();

    try {
      await updatedDishes.then(
        (data) => setState(() {
          mensaDishes = data['mensa'] != null ? data['mensa']! as List<DishEntity> : [];
          roteBeeteDishes = data['roteBeete'] != null ? data['roteBeete']! as List<DishEntity> : [];
          qwestDishes = data['qwest'] != null ? data['qwest']! as List<DishEntity> : [];
          failures = data['failures'] != null ? data['failures']! as List<Failure> : [];
        }),
      );
    } catch (e) {
      debugPrint('Error: $e');
    }

    if (mounted && settings.translateMensaMenus && _modelsReadyForCurrentLang) {
      final lang = Localizations.localeOf(context).languageCode;
      await _translateAllDishes(lang);
    }

    debugPrint('Mensa Daten aktualisiert.');
  }

  /// This function saves the new selected preferences with the [SettingsHandler]
  void saveChangedPreferences(List<String> newPreferences) {
    final Settings newSettings =
        Provider.of<SettingsHandler>(context, listen: false).currentSettings.copyWith(mensaPreferences: newPreferences);

    debugPrint('Saving new mensa preferences: ${newSettings.mensaPreferences}');
    Provider.of<SettingsHandler>(context, listen: false).currentSettings = newSettings;
  }

  /// This function saves the new selected preferences with the [SettingsHandler]
  void saveChangedAllergenes(List<String> newAllergenes) {
    final Settings newSettings =
        Provider.of<SettingsHandler>(context, listen: false).currentSettings.copyWith(mensaAllergenes: newAllergenes);

    debugPrint('Saving new mensa allergenes: ${newSettings.mensaAllergenes}');
    Provider.of<SettingsHandler>(context, listen: false).currentSettings = newSettings;
  }

  /// This function is called whenever one of the 3 preferences "vegetarian", "vegan"
  /// or "halal" is selected. It automatically adds or removes the preference from the list.
  void singlePreferenceSelected(String selectedPreference) {
    final List<String> newPreferences = settings.mensaPreferences;

    if (settings.mensaPreferences.contains(selectedPreference)) {
      newPreferences.remove(selectedPreference);
    } else {
      newPreferences.add(selectedPreference);
    }

    saveChangedPreferences(newPreferences);
  }

  @override
  void initState() {
    super.initState();

    // Add observer in order to listen to `didChangeAppLifecycleState`
    WidgetsBinding.instance.addObserver(this);

    switch (DateTime.now().weekday) {
      case 1: // Monday
        selectedDay = 0;
        break;
      case 2: // Tuesday
        selectedDay = 1;
        break;
      case 3: // Wednesday
        selectedDay = 2;
        break;
      case 4: // Thursday
        selectedDay = 3;
        break;
      default: // Friday, Saturday or Sunday
        selectedDay = 4;
        break;
    }

    loadData();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    settings = Provider.of<SettingsHandler>(context).currentSettings;
    final languageCode = Localizations.localeOf(context).languageCode;
    if (languageCode != _lastLanguageCode) {
      _lastLanguageCode = languageCode;
      _syncTranslationState(languageCode);
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    super.didChangeAppLifecycleState(state);

    // Refresh mensa data when app gets back into foreground
    if (state == AppLifecycleState.resumed) {
      loadData();
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _translationService.dispose();
    streamController.close();
    scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    final l10n = AppLocalizations.of(context)!;
    final languageCode = Localizations.localeOf(context).languageCode;
    final showTranslationBar = MensaTranslationService.supportsLanguage(languageCode);
    final isTranslatedActive = showTranslationBar && settings.translateMensaMenus && _modelsReadyForCurrentLang;

    final restaurantConfig = Provider.of<SettingsHandler>(context).currentSettings.mensaRestaurantConfig!;

    return Scaffold(
      backgroundColor: Provider.of<ThemesNotifier>(context).currentThemeData.colorScheme.surface,
      floatingActionButton: ScrollToTopButton(scrollController: scrollController),
      body: Center(
        child: AnimatedExit(
          key: widget.pageExitAnimationKey,
          child: AnimatedEntry(
            key: widget.pageEntryAnimationKey,
            child: Column(
              children: [
                // Header
                Container(
                  padding: EdgeInsets.only(top: Platform.isAndroid ? 10 : 0, bottom: 30),
                  color: Provider.of<ThemesNotifier>(context).currentThemeData.colorScheme.surface,
                  child: Column(
                    children: [
                      // Title
                      Padding(
                        padding: const EdgeInsets.only(bottom: 24),
                        child: Text(
                          l10n.navMensa,
                          style: Provider.of<ThemesNotifier>(context).currentThemeData.textTheme.displayMedium,
                        ),
                      ),
                      // Day selection
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 15),
                        child: MensaDaySelection(
                          onChanged: (int day, DateTime date) {
                            setState(() {
                              selectedDay = day;
                              selectedDate = date;
                            });

                            streamController.add(date);

                            if (settings.translateMensaMenus && _modelsReadyForCurrentLang) {
                              _translateAllDishes(Localizations.localeOf(context).languageCode);
                            }
                          },
                        ),
                      ),
                    ],
                  ),
                ),
                // Place expandables
                Expanded(
                  child: RefreshIndicator(
                    displacement: 10,
                    backgroundColor: Provider.of<ThemesNotifier>(context).currentThemeData.cardColor,
                    color: Provider.of<ThemesNotifier>(context).currentThemeData.primaryColor,
                    strokeWidth: 3,
                    onRefresh: () async {
                      await loadData();
                    },
                    child: ListView.builder(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      physics: const BouncingScrollPhysics(parent: AlwaysScrollableScrollPhysics()),
                      controller: scrollController,
                      itemCount: restaurantConfig.length + 1,
                      itemBuilder: (context, index) {
                        if (index == 0) {
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 24),
                            child: Column(
                              children: [
                                Row(
                                  children: [
                                    // ... your existing Preferences & Allergens buttons ...
                                  ],
                                ),
                                if (showTranslationBar)
                                  Container(
                                    margin: const EdgeInsets.only(top: 12),
                                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                                    decoration: BoxDecoration(
                                      color: Provider.of<ThemesNotifier>(context).currentThemeData.cardColor,
                                      borderRadius: BorderRadius.circular(14),
                                    ),
                                    child: Row(
                                      children: [
                                        Icon(
                                          Icons.translate,
                                          size: 20,
                                          color: Provider.of<ThemesNotifier>(context)
                                              .currentThemeData
                                              .textTheme
                                              .bodyMedium
                                              ?.color,
                                        ),
                                        const SizedBox(width: 12),
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                _isDownloadingModel
                                                    ? l10n.mensaTranslateDownloading
                                                    : _isTranslating
                                                        ? l10n.mensaTranslateInProgress
                                                        : isTranslatedActive
                                                            ? l10n.mensaTranslateToggleOn
                                                            : l10n.mensaTranslateToggleOff,
                                                style: Provider.of<ThemesNotifier>(context)
                                                    .currentThemeData
                                                    .textTheme
                                                    .bodyMedium,
                                              ),
                                              if (isTranslatedActive && !_isDownloadingModel && !_isTranslating)
                                                Text(
                                                  l10n.mensaTranslateShowOriginalHint,
                                                  style: Provider.of<ThemesNotifier>(context)
                                                      .currentThemeData
                                                      .textTheme
                                                      .bodySmall,
                                                ),
                                            ],
                                          ),
                                        ),
                                        if (_isDownloadingModel || _isTranslating)
                                          const SizedBox(
                                            width: 20,
                                            height: 20,
                                            child: CircularProgressIndicator(strokeWidth: 2),
                                          )
                                        else
                                          Switch(
                                            value: isTranslatedActive,
                                            onChanged: _onToggleMenuTranslation,
                                          ),
                                      ],
                                    ),
                                  ),
                              ],
                            ),
                          );
                        } else {
                          // Restaurants (index-1 for calling restaurantConfig)
                          return ExpandableRestaurant(
                            name: restaurantConfig[index - 1]['name'],
                            imagePath: restaurantConfig[index - 1]['imagePath'],
                            date: selectedDate,
                            stream: streamController.stream,
                            meals: index == 1
                                ? mensaUtils.buildKulturCafeRestaurant(
                                    languageCode: Localizations.localeOf(context).languageCode,
                                    onPreferenceTap: singlePreferenceSelected,
                                    mensaAllergenes: Provider.of<SettingsHandler>(context, listen: false)
                                        .currentSettings
                                        .mensaAllergenes,
                                    mensaPreferences: Provider.of<SettingsHandler>(context, listen: false)
                                        .currentSettings
                                        .mensaPreferences,
                                  )
                                : mensaUtils.fromDishListToMealCategoryList(
                                    entities: index == 2
                                        ? (isTranslatedActive && _translatedMensaDishes.isNotEmpty
                                            ? _translatedMensaDishes
                                            : mensaDishes)
                                        : index == 3
                                            ? (isTranslatedActive && _translatedRoteBeeteDishes.isNotEmpty
                                                ? _translatedRoteBeeteDishes
                                                : roteBeeteDishes)
                                            : (isTranslatedActive && _translatedQwestDishes.isNotEmpty
                                                ? _translatedQwestDishes
                                                : qwestDishes),
                                    day: selectedDay,
                                    onPreferenceTap: singlePreferenceSelected,
                                    mensaAllergenes: Provider.of<SettingsHandler>(context, listen: false)
                                        .currentSettings
                                        .mensaAllergenes,
                                    mensaPreferences: Provider.of<SettingsHandler>(context, listen: false)
                                        .currentSettings
                                        .mensaPreferences,
                                  ),
                            openingHours: Map<String, String>.from(restaurantConfig[index - 1]['openingHours']),
                          );
                        }
                      },
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Keep state alive
  @override
  bool get wantKeepAlive => true;
}
