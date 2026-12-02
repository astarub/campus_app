import 'dart:io' show Platform;

import 'package:firebase_messaging/firebase_messaging.dart';

import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

import 'package:provider/provider.dart';

import 'package:campus_app/main.dart';
import 'package:campus_app/core/exceptions.dart';
import 'package:campus_app/core/themes.dart';
import 'package:campus_app/core/settings.dart';
import 'package:campus_app/core/injection.dart';
import 'package:campus_app/core/backend/backend_repository.dart';
import 'package:campus_app/pages/home/widgets/study_course_popup.dart';
import 'package:campus_app/pages/more/widgets/leading_button.dart';
import 'package:campus_app/pages/more/widgets/leading_text_switch.dart';
import 'package:campus_app/pages/more/navigation_settings_page.dart';
import 'package:campus_app/utils/pages/main_utils.dart';
import 'package:campus_app/utils/widgets/campus_icon_button.dart';
import 'package:campus_app/utils/widgets/animated_conditional.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:campus_app/pages/email_client/services/email_auth_service.dart';
import 'package:campus_app/pages/email_client/services/email_background_service.dart';
import 'package:campus_app/utils/widgets/bubble_message.dart';
import 'package:campus_app/utils/widgets/bubble_service.dart';
import 'package:campus_app/utils/widgets/campus_textfield.dart';

import 'package:campus_app/l10n/l10n.dart';

/// This page displays the app settings
class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => SettingsPageState();
}

class SettingsPageState extends State<SettingsPage> {
  late Settings settings;

  String? _displayName;
  bool? _authenticated;
  bool _emailNotifications = false;
  bool _emailNotificationDetails = false;

  final GlobalKey<AnimatedConditionalState> _darkmodeAnimationKey = GlobalKey();

  final BackendRepository backendRepository = sl<BackendRepository>();
  final MainUtils mainUtils = sl<MainUtils>();

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    settings = Provider.of<SettingsHandler>(context).currentSettings;
  }

  @override
  void initState() {
    super.initState();
    _loadDisplayName();
    _loadEmailNotificationPrefs();
  }

  Future<void> _loadEmailNotificationPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    if (!mounted) return;
    setState(() {
      _emailNotifications = prefs.getBool(EmailNotificationsPrefs.enabled) ?? false;
      _emailNotificationDetails = prefs.getBool(EmailNotificationsPrefs.showDetails) ?? false;
    });
  }

  // get the Users Email DisplayName if it is set
  Future<void> _loadDisplayName() async {
    final authService = Provider.of<EmailAuthService>(context, listen: false);
    if (!mounted) return;
    final displayName = await authService.getDisplayName();
    final authenticationStatus = await authService.isAuthenticated();

    setState(() {
      _displayName = displayName;
      _authenticated = authenticationStatus;
    });
  }

  Future<void> _selectLanguage() async {
    final l10n = AppLocalizations.of(context)!;
    final currentLang = settings.languageCode;

    final selectedLang = await showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.settingsLanguageDialogTitle),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              title: const Text('Deutsch'),
              trailing: currentLang == 'de' ? const Icon(Icons.check) : null,
              onTap: () => Navigator.pop(ctx, 'de'),
            ),
            ListTile(
              title: const Text('English'),
              trailing: currentLang == 'en' ? const Icon(Icons.check) : null,
              onTap: () => Navigator.pop(ctx, 'en'),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(l10n.cancel),
          ),
        ],
      ),
    );

    if (selectedLang == null || selectedLang == currentLang || !mounted) return;

    final handler = Provider.of<SettingsHandler>(context, listen: false);
    handler.currentSettings = handler.currentSettings.copyWith(
      languageCode: selectedLang,
    );
  }

  // call an Alert Dialog in which the User can set their Email display Name
  Future<void> _editDisplayName() async {
    final l10n = AppLocalizations.of(context)!;
    final saveFailedMessage = l10n.settingsSaveFailed;
    final authService = Provider.of<EmailAuthService>(context, listen: false);
    final controller = TextEditingController(text: _displayName ?? '');

    final newDisplayName = await showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.settingsChangeDisplayName),
        content: CampusTextField(
          textFieldController: controller,
          textFieldText: l10n.settingsDisplayName,
        ),
        actions: [
          TextButton(
            child: Text(l10n.cancel),
            onPressed: () {
              Navigator.pop(ctx);
            },
          ),
          FilledButton(
            child: Text(l10n.save),
            onPressed: () {
              Navigator.pop(ctx, controller.text.trim());
            },
          ),
        ],
      ),
    );

    controller.dispose();

    if (newDisplayName == null || newDisplayName.isEmpty || newDisplayName == _displayName) return;

    try {
      await authService.setDisplayName(newDisplayName);
      if (!mounted) return;
      setState(() {
        _displayName = newDisplayName;
      });
    } catch (_) {
      _showUpdateMessages(saveFailedMessage, type: BubbleType.error);
    }
  }

  // helper function for the global bubble messeges
  void _showUpdateMessages(String message, {BubbleType type = BubbleType.info}) {
    if (!mounted) return;

    BubbleService().show(
      context,
      message: message,
      type: type,
      top: 20,
      duration: const Duration(seconds: 1),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final currentSettings = Provider.of<SettingsHandler>(context).currentSettings;
    final currentLanguageLabel = currentSettings.languageCode == 'en' ? 'English' : 'Deutsch';

    return Scaffold(
      backgroundColor: Provider.of<ThemesNotifier>(context).currentThemeData.colorScheme.surface,
      body: Padding(
        padding: EdgeInsets.only(
          top: Platform.isAndroid ? 20 : 0,
          left: 20,
          right: 20,
        ),
        child: Column(
          children: [
            // Back button & page title
            Padding(
              padding: const EdgeInsets.only(bottom: 40),
              child: SizedBox(
                width: double.infinity,
                child: Stack(
                  children: [
                    CampusIconButton(
                      iconPath: 'assets/img/icons/arrow-left.svg',
                      onTap: () {
                        Navigator.pop(context);
                      },
                    ),
                    Align(
                      child: Text(
                        l10n.settingsTitle,
                        style: Provider.of<ThemesNotifier>(context).currentThemeData.textTheme.displayMedium,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            // Settings
            Expanded(
              child: ListView(
                physics: const BouncingScrollPhysics(),
                children: [
                  SectionHeadline(headline: l10n.settingsSectionTheming),
                  // System Darkmode
                  LeadingTextSwitch(
                    text: l10n.settingsSystemDarkmode,
                    isActive: currentSettings.useSystemDarkmode,
                    onToggle: (switchValue) {
                      // Notify the UI that the ThemeMode has changed
                      if (switchValue) {
                        Provider.of<ThemesNotifier>(context, listen: false).currentThemeMode = ThemeMode.system;
                        Provider.of<SettingsHandler>(context, listen: false).currentSettings =
                            settings.copyWith(useSystemDarkmode: switchValue);
                      } else {
                        // Apply the system brightness to the useDarkmode setting as a default value
                        // in order to not change the brightness whenever the useSystemDarkmode setting is turned off
                        if (MediaQuery.of(context).platformBrightness == Brightness.light) {
                          Provider.of<ThemesNotifier>(context, listen: false).currentThemeMode = ThemeMode.light;
                          Provider.of<SettingsHandler>(context, listen: false).currentSettings = settings.copyWith(
                            useDarkmode: false,
                            useSystemDarkmode: switchValue,
                          );
                        } else {
                          Provider.of<ThemesNotifier>(context, listen: false).currentThemeMode = ThemeMode.dark;
                          Provider.of<SettingsHandler>(context, listen: false).currentSettings = settings.copyWith(
                            useDarkmode: true,
                            useSystemDarkmode: switchValue,
                          );
                        }
                      }

                      // Show or hide the darkmode option
                      if (switchValue) {
                        _darkmodeAnimationKey.currentState?.animateOut();
                      } else {
                        _darkmodeAnimationKey.currentState?.animateIn();
                      }
                    },
                  ),
                  // Darkmode ~  !! Still not ideal, only animates in, not out
                  Offstage(
                    offstage: currentSettings.useSystemDarkmode,
                    child: AnimatedConditional(
                      key: _darkmodeAnimationKey,
                      child: LeadingTextSwitch(
                        text: l10n.settingsDarkmode,
                        isActive: currentSettings.useDarkmode,
                        onToggle: (switchValue) {
                          Provider.of<SettingsHandler>(context, listen: false).currentSettings =
                              settings.copyWith(useDarkmode: switchValue);

                          // Notify the UI that the currentTheme has changed
                          if (switchValue) {
                            Provider.of<ThemesNotifier>(context, listen: false).currentTheme = AppThemes.dark;
                          } else {
                            Provider.of<ThemesNotifier>(context, listen: false).currentTheme = AppThemes.light;
                          }
                        },
                      ),
                    ),
                  ),
                  SectionHeadline(headline: l10n.settingsSectionGeneral),
                  LeadingButton(
                    text: l10n.settingsStudyCourse,
                    buttonText: l10n.settingsChange,
                    onTap: () => campusAppKey.currentState?.mainNavigatorKey.currentState?.push(
                      PageRouteBuilder(
                        opaque: false,
                        pageBuilder: (context, _, __) => const StudyCoursePopup(),
                      ),
                    ),
                    height: 45,
                    width: 80,
                  ),
                  SectionHeadline(headline: l10n.settingsSectionBehavior),
                  // Language Switcher
                  LeadingButton(
                    text: '${l10n.settingsLanguage} ($currentLanguageLabel)',
                    buttonText: l10n.settingsChange,
                    width: 90,
                    height: 45,
                    onTap: _selectLanguage,
                  ),
                  LeadingButton(
                    text: l10n.settingsStartPageNavbar,
                    buttonText: l10n.settingsChange,
                    width: 120,
                    height: 45,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const NavigationSettingsPage(),
                        ),
                      );
                    },
                  ),
                  // External Browser
                  LeadingTextSwitch(
                    text: l10n.settingsExternalBrowser,
                    isActive: currentSettings.useExternalBrowser,
                    onToggle: (switchValue) {
                      Provider.of<SettingsHandler>(context, listen: false).currentSettings =
                          settings.copyWith(useExternalBrowser: switchValue);
                    },
                  ),
                  // Apply app to system text scaling
                  LeadingTextSwitch(
                    text: l10n.settingsSystemTextScaling,
                    isActive: currentSettings.useSystemTextScaling,
                    onToggle: (switchValue) {
                      Provider.of<SettingsHandler>(context, listen: false).currentSettings =
                          settings.copyWith(useSystemTextScaling: switchValue);
                    },
                  ),
                  // Display semester ticket on a separate page
                  LeadingTextSwitch(
                    text: l10n.settingsFullscreenTicket,
                    isActive: currentSettings.displayFullscreenTicket,
                    onToggle: (switchValue) {
                      Provider.of<SettingsHandler>(context, listen: false).currentSettings = settings.copyWith(
                        displayFullscreenTicket: switchValue,
                      );
                    },
                  ),
                  SectionHeadline(headline: l10n.settingsSectionPrivacy),
                  // Use Google services
                  LeadingTextSwitch(
                    text: l10n.settingsGoogleServices,
                    isActive: currentSettings.useFirebase == FirebaseStatus.permitted,
                    onToggle: (switchValue) async {
                      if (switchValue) {
                        Provider.of<SettingsHandler>(context, listen: false).currentSettings = settings.copyWith(
                          useFirebase: FirebaseStatus.permitted,
                        );

                        await mainUtils.initializeFirebase(context);
                      } else {
                        if (mounted) {
                          Provider.of<SettingsHandler>(context, listen: false).currentSettings = settings.copyWith(
                            useFirebase: FirebaseStatus.forbidden,
                          );
                        }

                        try {
                          await backendRepository.removeAllSavedEvents(
                            Provider.of<SettingsHandler>(
                              context,
                              listen: false,
                            ),
                          );
                          await FirebaseMessaging.instance.deleteToken();
                        } catch (e) {
                          debugPrint(
                            'Could not remove the device from Firebase. Retrying next restart.',
                          );
                        }
                      }
                    },
                  ),
                  SectionHeadline(headline: l10n.settingsSectionPushNotifications),
                  LeadingTextSwitch(
                    text: l10n.settingsSavedEventsNotifications,
                    isActive: currentSettings.savedEventsNotifications,
                    onToggle: (switchValue) async {
                      if (switchValue) {
                        Provider.of<SettingsHandler>(context, listen: false).currentSettings =
                            settings.copyWith(savedEventsNotifications: true);
                      } else {
                        Provider.of<SettingsHandler>(context, listen: false).currentSettings =
                            settings.copyWith(savedEventsNotifications: false);

                        try {
                          final provider = Provider.of<SettingsHandler>(
                            context,
                            listen: false,
                          );

                          await backendRepository.unsubscribeFromAllSavedEvents(
                            provider,
                          );
                          await backendRepository.removeAllSavedEvents(
                            provider,
                          );
                        } on NoConnectionException {
                          debugPrint(
                            'Could not remove all saved events from the backend. Retrying next restart.',
                          );
                        }
                      }
                    },
                  ),

                  SectionHeadline(headline: l10n.settingsSectionEmailClient),
                  if (_authenticated != true)
                    Text(l10n.settingsEmailSetupHint)
                  else ...[
                    LeadingButton(
                      text: '${l10n.settingsDisplayName} (${_displayName ?? '...'})',
                      buttonText: l10n.settingsChange,
                      onTap: _editDisplayName,
                      height: 45,
                      width: 80,
                    ),
                    if (!Platform.isIOS)
                      LeadingTextSwitch(
                        text: l10n.settingsEmailNotifications,
                        isActive: _emailNotifications,
                        onToggle: (switchValue) async {
                          setState(() {
                            _emailNotifications = switchValue;
                          });
                          final prefs = await SharedPreferences.getInstance();
                          await prefs.setBool(EmailNotificationsPrefs.enabled, switchValue);
                        },
                      ),
                    if (_emailNotifications && !Platform.isIOS)
                      LeadingTextSwitch(
                        text: l10n.settingsEmailNotificationDetails,
                        isActive: _emailNotificationDetails,
                        onToggle: (switchValue) async {
                          if (switchValue) {
                            await FlutterLocalNotificationsPlugin()
                                .resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>()
                                ?.requestNotificationsPermission();
                          }
                          setState(() {
                            _emailNotificationDetails = switchValue;
                          });
                          final prefs = await SharedPreferences.getInstance();
                          await prefs.setBool(EmailNotificationsPrefs.showDetails, switchValue);
                        },
                      ),
                  ],

                  const SizedBox(height: 20),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// This widget displays a single section headline in the settings page
class SectionHeadline extends StatelessWidget {
  final String headline;

  const SectionHeadline({
    super.key,
    required this.headline,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 15, bottom: 10),
      child: Text(
        headline,
        textAlign: TextAlign.left,
        style: Provider.of<ThemesNotifier>(context).currentThemeData.textTheme.headlineSmall,
      ),
    );
  }
}
