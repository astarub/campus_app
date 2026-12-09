import 'dart:io' show Platform;
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:campus_app/core/themes.dart';
import 'package:campus_app/core/injection.dart';
import 'package:campus_app/pages/home/widgets/page_navigation_animation.dart';
import 'package:campus_app/pages/wallet/ticket_warning_notifier.dart';
import 'package:campus_app/pages/wallet/ticket/ticket_repository.dart';
import 'package:campus_app/pages/wallet/faq_page.dart';
import 'package:campus_app/pages/wallet/mensa_balance_page.dart';
import 'package:campus_app/utils/widgets/subpage_button.dart';
import 'package:campus_app/pages/wallet/widgets/leitwarte_button.dart';
import 'package:campus_app/pages/wallet/widgets/wallet.dart';
import 'package:campus_app/utils/widgets/bubble_service.dart';

import 'package:campus_app/l10n/l10n.dart';

class WalletPage extends StatefulWidget {
  final GlobalKey<AnimatedEntryState> pageEntryAnimationKey;
  final GlobalKey<AnimatedExitState> pageExitAnimationKey;

  const WalletPage({
    super.key,
    required this.pageEntryAnimationKey,
    required this.pageExitAnimationKey,
  });

  @override
  State<WalletPage> createState() => _WalletPageState();
}

class _WalletPageState extends State<WalletPage>
    with WidgetsBindingObserver, AutomaticKeepAliveClientMixin<WalletPage> {
  List<Widget> faqExpandables = [const LeitwarteButton()];
  final GlobalKey<BogestraTicketState> _ticketKey = GlobalKey<BogestraTicketState>();
  final TicketRepository ticketRepository = sl<TicketRepository>();

  final double bottomBarHeight = Platform.isIOS ? 88 : 98;

  @override
  Widget build(BuildContext context) {
    super.build(context);
    final l10n = AppLocalizations.of(context)!;

    final showTicketWarning = context.watch<TicketWarningNotifier>().showWarning;

    return Scaffold(
      backgroundColor: Provider.of<ThemesNotifier>(context).currentThemeData.colorScheme.surface,
      body: Column(
        children: [
          // pinned Header
          Container(
            padding: EdgeInsets.only(top: Platform.isAndroid ? 14 : 0, bottom: 20),
            child: Text(
              l10n.navWallet,
              style: Provider.of<ThemesNotifier>(context).currentThemeData.textTheme.displayMedium,
            ),
          ),
          // Scrollable page content for Refresh
          Expanded(
            // manual Ticket Reload
            child: RefreshIndicator(
              onRefresh: () async {
                final state = _ticketKey.currentState;

                final ticketLoaded = await ticketRepository.getAztecCode();

                if (state != null) {
                  await state.loadAndRenderTicket();

                  if (ticketLoaded != null && context.mounted) {
                    BubbleService().show(
                      context,
                      message: l10n.walletTicketUpdated,
                      top: 98,
                    );
                  }
                }
              },
              child: ListView(
                children: [
                  Center(
                    child: AnimatedExit(
                      key: widget.pageExitAnimationKey,
                      child: AnimatedEntry(
                        key: widget.pageEntryAnimationKey,
                        child: Column(
                          children: [
                            SizedBox(
                              height: 310,
                              child: Column(
                                children: [
                                  SizedBox(
                                    height: 265,
                                    child: CampusWallet(ticketKey: _ticketKey),
                                  ),
                                  // conditional Ticket Warning
                                  if (showTicketWarning)
                                    Visibility(
                                      visible: showTicketWarning,
                                      child: Column(
                                        children: [
                                          const Padding(padding: EdgeInsets.only(top: 5)),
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
                                              const Padding(padding: EdgeInsetsGeometry.only(left: 5)),
                                              Column(
                                                children: [
                                                  Text(
                                                    l10n.walletTicketExpiredWarning,
                                                    style: Provider.of<ThemesNotifier>(context)
                                                        .currentThemeData
                                                        .textTheme
                                                        .labelSmall!
                                                        .copyWith(
                                                          color: Colors.redAccent,
                                                        ),
                                                  ),
                                                  Text(
                                                    l10n.walletReenterLogin,
                                                    style: Provider.of<ThemesNotifier>(context)
                                                        .currentThemeData
                                                        .textTheme
                                                        .labelSmall!
                                                        .copyWith(
                                                          color: Colors.redAccent,
                                                        ),
                                                  ),
                                                ],
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                ],
                              ),
                            ),
                            ListView(
                              shrinkWrap: true,
                              children: [
                                if (showTicketWarning) const SizedBox(height: 20),
                                // Leitwarte button
                                const Padding(
                                  padding: EdgeInsets.only(left: 20, right: 20),
                                  child: LeitwarteButton(),
                                ),
                                // Other useful features
                                Padding(
                                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                                  child: Column(
                                    children: [
                                      // AKAFÖ card balance
                                      SubPageButton(
                                        title: l10n.walletMensaBalance,
                                        leadingIconPath: 'assets/img/icons/euro.svg',
                                        trailingIconPath: 'assets/img/icons/chevron-right.svg',
                                        onTap: () {
                                          Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                              builder: (context) => const MensaBalancePage(),
                                            ),
                                          );
                                        },
                                      ),
                                      // FAQ
                                      SubPageButton(
                                        title: l10n.walletCampusAbc,
                                        leadingIconPath: 'assets/img/icons/help-circle.svg',
                                        trailingIconPath: 'assets/img/icons/chevron-right.svg',
                                        onTap: () {
                                          Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                              builder: (context) => FaqPage(),
                                            ),
                                          );
                                        },
                                      ),
                                    ],
                                  ),
                                ),
                                // Future features info
                                Padding(
                                  padding: const EdgeInsets.only(top: 40, bottom: 60, left: 20, right: 20),
                                  child: Row(
                                    children: [
                                      SvgPicture.asset(
                                        'assets/img/icons/info-message.svg',
                                        height: 24,
                                        colorFilter: ColorFilter.mode(
                                          Provider.of<ThemesNotifier>(context)
                                              .currentThemeData
                                              .textTheme
                                              .bodyMedium!
                                              .color!,
                                          BlendMode.srcIn,
                                        ),
                                      ),
                                      Expanded(
                                        child: Padding(
                                          padding: const EdgeInsets.only(left: 16),
                                          child: Text(
                                            l10n.walletFutureFeaturesInfo,
                                            style: Provider.of<ThemesNotifier>(context)
                                                .currentThemeData
                                                .textTheme
                                                .bodyMedium,
                                            overflow: TextOverflow.visible,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Keep state alive
  @override
  bool get wantKeepAlive => true;
}
