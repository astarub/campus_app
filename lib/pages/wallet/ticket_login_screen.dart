import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';

import 'package:campus_app/core/injection.dart';
import 'package:campus_app/core/themes.dart';
import 'package:campus_app/core/exceptions.dart';
import 'package:campus_app/pages/wallet/ticket/ticket_repository.dart';
import 'package:campus_app/pages/wallet/ticket_warning_notifier.dart';
import 'package:campus_app/utils/pages/wallet_utils.dart';
import 'package:campus_app/utils/widgets/campus_icon_button.dart';
import 'package:campus_app/utils/widgets/campus_textfield.dart';
import 'package:campus_app/utils/widgets/campus_button.dart';

import 'package:campus_app/l10n/l10n.dart';

class TicketLoginScreen extends StatefulWidget {
  final void Function() onTicketLoaded;
  const TicketLoginScreen({super.key, required this.onTicketLoaded});

  @override
  State<TicketLoginScreen> createState() => _TicketLoginScreenState();
}

class _TicketLoginScreenState extends State<TicketLoginScreen> {
  final TicketRepository ticketRepository = sl<TicketRepository>();
  final FlutterSecureStorage secureStorage = sl<FlutterSecureStorage>();
  final WalletUtils walletUtils = sl<WalletUtils>();

  final TextEditingController usernameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController submitButtonController = TextEditingController();

  bool showErrorMessage = false;
  String errorMessage = '';

  bool loading = false;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      backgroundColor: Provider.of<ThemesNotifier>(context).currentThemeData.colorScheme.surface,
      body: Padding(
        padding: const EdgeInsets.only(top: 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Back button
            Padding(
              padding: const EdgeInsets.only(bottom: 12, left: 20, right: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  CampusIconButton(
                    iconPath: 'assets/img/icons/arrow-left.svg',
                    onTap: () {
                      Navigator.pop(context);
                    },
                  ),
                ],
              ),
            ),
            const Padding(padding: EdgeInsets.only(top: 10)),
            Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(
                    'assets/img/icons/rub-link.png',
                    color: Provider.of<ThemesNotifier>(context).currentTheme == AppThemes.light
                        ? const Color.fromRGBO(0, 53, 96, 1)
                        : Colors.white,
                    width: 80,
                    filterQuality: FilterQuality.high,
                  ),
                  const Padding(padding: EdgeInsets.only(top: 30)),
                  CampusTextField(
                    textFieldController: usernameController,
                    textFieldText: l10n.ticketLoginRubId,
                    onTap: () {
                      setState(() {
                        showErrorMessage = false;
                      });
                    },
                  ),
                  const Padding(padding: EdgeInsets.only(top: 10)),
                  CampusTextField(
                    textFieldController: passwordController,
                    obscuredInput: true,
                    textFieldText: l10n.ticketLoginRubPassword,
                    onTap: () {
                      setState(() {
                        showErrorMessage = false;
                      });
                    },
                  ),
                  const Padding(padding: EdgeInsets.only(top: 15)),
                  if (showErrorMessage) ...[
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SvgPicture.asset(
                          'assets/img/icons/error.svg',
                          colorFilter: const ColorFilter.mode(
                            Colors.redAccent,
                            BlendMode.srcIn,
                          ),
                          width: 18,
                        ),
                        const Padding(
                          padding: EdgeInsets.only(left: 5),
                        ),
                        Text(
                          errorMessage,
                          style: Provider.of<ThemesNotifier>(context).currentThemeData.textTheme.labelSmall!.copyWith(
                                color: Colors.redAccent,
                              ),
                        ),
                      ],
                    ),
                  ],
                  const Padding(padding: EdgeInsets.only(top: 15)),
                  CampusButton(
                    text: l10n.login,
                    onTap: () async {
                      final NavigatorState navigator = Navigator.of(context);

                      if (usernameController.text.isEmpty || passwordController.text.isEmpty) {
                        setState(() {
                          errorMessage = l10n.ticketLoginFillBothFields;
                          showErrorMessage = true;
                        });
                        return;
                      }

                      if (await walletUtils.hasNetwork() == false) {
                        setState(() {
                          errorMessage = l10n.ticketLoginCheckInternet;
                          showErrorMessage = true;
                        });
                        return;
                      }

                      setState(() {
                        showErrorMessage = false;
                        loading = true;
                      });

                      final previousLoginId = await secureStorage.read(key: 'loginId');
                      final previousPassword = await secureStorage.read(key: 'password');

                      await secureStorage.write(key: 'loginId', value: usernameController.text);
                      await secureStorage.write(key: 'password', value: passwordController.text);

                      try {
                        await ticketRepository.loadTicket();
                        widget.onTicketLoaded();
                        if (!context.mounted) return;
                        context.read<TicketWarningNotifier>().set(false);
                        navigator.pop();
                      } on InvalidLoginIDAndPasswordException {
                        setState(() {
                          errorMessage = l10n.ticketLoginInvalidCredentials;
                          showErrorMessage = true;
                        });
                      } catch (e) {
                        final ticketLoaded = await ticketRepository.getAztecCode();

                        setState(() {
                          errorMessage = l10n.ticketLoginLoadError;
                          showErrorMessage = true;
                          if (ticketLoaded != null) context.read<TicketWarningNotifier>().set(true);
                        });

                        if (previousLoginId != null && previousPassword != null) {
                          await secureStorage.write(key: 'loginId', value: previousLoginId);
                          await secureStorage.write(key: 'password', value: previousPassword);
                        }
                      }
                      setState(() {
                        loading = false;
                      });
                    },
                  ),
                  const Padding(padding: EdgeInsets.only(top: 25)),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SvgPicture.asset(
                        'assets/img/icons/info.svg',
                        colorFilter: ColorFilter.mode(
                          Provider.of<ThemesNotifier>(context).currentTheme == AppThemes.light
                              ? Colors.black
                              : const Color.fromRGBO(184, 186, 191, 1),
                          BlendMode.srcIn,
                        ),
                        width: 18,
                      ),
                      const Padding(
                        padding: EdgeInsets.only(left: 8),
                      ),
                      SizedBox(
                        width: 320,
                        child: Text(
                          l10n.ticketLoginDataPrivacyNote,
                          style: Provider.of<ThemesNotifier>(context).currentThemeData.textTheme.labelSmall!.copyWith(
                                color: Provider.of<ThemesNotifier>(context).currentTheme == AppThemes.light
                                    ? Colors.black
                                    : const Color.fromRGBO(184, 186, 191, 1),
                              ),
                          overflow: TextOverflow.clip,
                        ),
                      ),
                    ],
                  ),
                  const Padding(padding: EdgeInsets.only(top: 25)),
                  if (loading) ...[
                    CircularProgressIndicator(
                      backgroundColor: Provider.of<ThemesNotifier>(context).currentThemeData.cardColor,
                      color: Provider.of<ThemesNotifier>(context).currentThemeData.primaryColor,
                      strokeWidth: 3,
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
