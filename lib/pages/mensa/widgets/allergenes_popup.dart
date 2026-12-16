// ignore_for_file: require_trailing_commas

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:campus_app/core/themes.dart';
import 'package:campus_app/utils/widgets/popup_sheet.dart';
import 'package:campus_app/l10n/l10n.dart';

class AllergenesPopup extends StatefulWidget {
  /// Can be given to show saved preferences on build
  final List<String> allergenes;

  /// The function that is called when the popup is closed by the user.
  /// Returns a List of Strings that represent the selected preferences.
  final void Function(List<String>) onClose;

  const AllergenesPopup({
    super.key,
    this.allergenes = const [],
    required this.onClose,
  });

  @override
  State<AllergenesPopup> createState() => _AllergenesPopupState();
}

class _AllergenesPopupState extends State<AllergenesPopup> {
  late List<String> _selectedAllergenes;

  void selectItem(String selected) {
    if (_selectedAllergenes.contains(selected)) {
      setState(() => _selectedAllergenes.removeWhere((allergene) => allergene == selected));
    } else {
      setState(() => _selectedAllergenes.add(selected));
    }
  }

  @override
  void initState() {
    super.initState();

    _selectedAllergenes = widget.allergenes;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return PopupSheet(
      title: l10n.mensaAllergens,
      openPositionFactor: 0.6,
      onClose: () {
        widget.onClose(_selectedAllergenes);
        Navigator.pop(context);
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        color: Provider.of<ThemesNotifier>(context).currentThemeData.colorScheme.surface,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Title
            Padding(
              padding: const EdgeInsets.only(top: 20, bottom: 10),
              child: Text(
                l10n.mensaAvoid,
                textAlign: TextAlign.left,
                style: Provider.of<ThemesNotifier>(context).currentThemeData.textTheme.headlineSmall,
              ),
            ),
            Expanded(
              child: ListView(
                padding: EdgeInsets.zero,
                physics: const BouncingScrollPhysics(),
                children: [
                  AllergenesListItem(
                      name: l10n.allergenGluten,
                      shortcut: 'a',
                      onTap: selectItem,
                      isActive: _selectedAllergenes.contains('a')),
                  AllergenesListItem(
                      name: l10n.allergenWheat,
                      shortcut: 'a1',
                      onTap: selectItem,
                      isActive: _selectedAllergenes.contains('a1')),
                  AllergenesListItem(
                      name: l10n.allergenRye,
                      shortcut: 'a2',
                      onTap: selectItem,
                      isActive: _selectedAllergenes.contains('a2')),
                  AllergenesListItem(
                      name: l10n.allergenBarley,
                      shortcut: 'a3',
                      onTap: selectItem,
                      isActive: _selectedAllergenes.contains('a3')),
                  AllergenesListItem(
                      name: l10n.allergenOats,
                      shortcut: 'a4',
                      onTap: selectItem,
                      isActive: _selectedAllergenes.contains('a4')),
                  AllergenesListItem(
                      name: l10n.allergenSpelt,
                      shortcut: 'a5',
                      onTap: selectItem,
                      isActive: _selectedAllergenes.contains('a5')),
                  AllergenesListItem(
                      name: l10n.allergenKamut,
                      shortcut: 'a6',
                      onTap: selectItem,
                      isActive: _selectedAllergenes.contains('a6')),
                  AllergenesListItem(
                      name: l10n.allergenCrustaceans,
                      shortcut: 'b',
                      onTap: selectItem,
                      isActive: _selectedAllergenes.contains('b')),
                  AllergenesListItem(
                      name: l10n.allergenEggs,
                      shortcut: 'c',
                      onTap: selectItem,
                      isActive: _selectedAllergenes.contains('c')),
                  AllergenesListItem(
                      name: l10n.allergenFish,
                      shortcut: 'd',
                      onTap: selectItem,
                      isActive: _selectedAllergenes.contains('d')),
                  AllergenesListItem(
                      name: l10n.allergenPeanuts,
                      shortcut: 'e',
                      onTap: selectItem,
                      isActive: _selectedAllergenes.contains('e')),
                  AllergenesListItem(
                      name: l10n.allergenSoybeans,
                      shortcut: 'f',
                      onTap: selectItem,
                      isActive: _selectedAllergenes.contains('f')),
                  AllergenesListItem(
                      name: l10n.allergenMilk,
                      shortcut: 'g',
                      onTap: selectItem,
                      isActive: _selectedAllergenes.contains('g')),
                  AllergenesListItem(
                      name: l10n.allergenTreeNuts,
                      shortcut: 'h',
                      onTap: selectItem,
                      isActive: _selectedAllergenes.contains('h')),
                  AllergenesListItem(
                      name: l10n.allergenAlmond,
                      shortcut: 'h1',
                      onTap: selectItem,
                      isActive: _selectedAllergenes.contains('h1')),
                  AllergenesListItem(
                      name: l10n.allergenHazelnut,
                      shortcut: 'h2',
                      onTap: selectItem,
                      isActive: _selectedAllergenes.contains('h2')),
                  AllergenesListItem(
                      name: l10n.allergenWalnut,
                      shortcut: 'h3',
                      onTap: selectItem,
                      isActive: _selectedAllergenes.contains('h3')),
                  AllergenesListItem(
                      name: l10n.allergenCashew,
                      shortcut: 'h4',
                      onTap: selectItem,
                      isActive: _selectedAllergenes.contains('h4')),
                  AllergenesListItem(
                      name: l10n.allergenPecan,
                      shortcut: 'h5',
                      onTap: selectItem,
                      isActive: _selectedAllergenes.contains('h5')),
                  AllergenesListItem(
                      name: l10n.allergenBrazilNut,
                      shortcut: 'h6',
                      onTap: selectItem,
                      isActive: _selectedAllergenes.contains('h6')),
                  AllergenesListItem(
                      name: l10n.allergenPistachio,
                      shortcut: 'h7',
                      onTap: selectItem,
                      isActive: _selectedAllergenes.contains('h7')),
                  AllergenesListItem(
                      name: l10n.allergenMacadamia,
                      shortcut: 'h8',
                      onTap: selectItem,
                      isActive: _selectedAllergenes.contains('h8')),
                  AllergenesListItem(
                      name: l10n.allergenCelery,
                      shortcut: 'i',
                      onTap: selectItem,
                      isActive: _selectedAllergenes.contains('i')),
                  AllergenesListItem(
                      name: l10n.allergenMustard,
                      shortcut: 'j',
                      onTap: selectItem,
                      isActive: _selectedAllergenes.contains('j')),
                  AllergenesListItem(
                      name: l10n.allergenSesame,
                      shortcut: 'k',
                      onTap: selectItem,
                      isActive: _selectedAllergenes.contains('k')),
                  AllergenesListItem(
                      name: l10n.allergenSulfurDioxide,
                      shortcut: 'l',
                      onTap: selectItem,
                      isActive: _selectedAllergenes.contains('l')),
                  AllergenesListItem(
                      name: l10n.allergenLupins,
                      shortcut: 'm',
                      onTap: selectItem,
                      isActive: _selectedAllergenes.contains('m')),
                  AllergenesListItem(
                      name: l10n.allergenMollusks,
                      shortcut: 'n',
                      onTap: selectItem,
                      isActive: _selectedAllergenes.contains('n')),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class AllergenesListItem extends StatelessWidget {
  final String name;
  final String shortcut;
  final void Function(String) onTap;
  final bool isActive;

  const AllergenesListItem({
    super.key,
    required this.name,
    required this.shortcut,
    required this.onTap,
    this.isActive = false,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Material(
        color: isActive
            ? Provider.of<ThemesNotifier>(context, listen: false).currentTheme == AppThemes.light
                ? const Color.fromRGBO(245, 246, 250, 1)
                : const Color.fromRGBO(34, 40, 54, 1)
            : Provider.of<ThemesNotifier>(context).currentThemeData.colorScheme.surface,
        borderRadius: BorderRadius.circular(6),
        child: InkWell(
          splashColor: const Color.fromRGBO(0, 0, 0, 0.06),
          highlightColor: const Color.fromRGBO(0, 0, 0, 0.04),
          borderRadius: BorderRadius.circular(6),
          onTap: () => onTap(shortcut),
          child: Padding(
            padding: const EdgeInsets.all(8),
            child: Row(
              children: [
                // Checkbox
                Container(
                  width: 20,
                  height: 20,
                  decoration: BoxDecoration(
                    color: Provider.of<ThemesNotifier>(context, listen: false).currentTheme == AppThemes.light
                        ? isActive
                            ? Colors.black
                            : Colors.white
                        : const Color.fromRGBO(18, 24, 38, 1),
                    borderRadius: BorderRadius.circular(6),
                    border: Border.all(
                      color: Provider.of<ThemesNotifier>(context, listen: false).currentTheme == AppThemes.light
                          ? isActive
                              ? Colors.black
                              : Provider.of<ThemesNotifier>(context).currentThemeData.textTheme.bodyMedium!.color!
                          : const Color.fromRGBO(34, 40, 54, 1),
                    ),
                  ),
                  child: isActive
                      ? SvgPicture.asset(
                          'assets/img/icons/x.svg',
                          colorFilter: const ColorFilter.mode(
                            Colors.white,
                            BlendMode.srcIn,
                          ),
                        )
                      : Container(),
                ),
                // Name
                Padding(
                  padding: const EdgeInsets.only(left: 16),
                  child: Text(
                    name,
                    style: Provider.of<ThemesNotifier>(context, listen: false).currentTheme == AppThemes.light
                        ? Provider.of<ThemesNotifier>(context).currentThemeData.textTheme.labelMedium!.copyWith(
                              fontSize: 15,
                              color: Colors.black,
                            )
                        : Provider.of<ThemesNotifier>(context).currentThemeData.textTheme.labelMedium!.copyWith(
                              fontSize: 15,
                              color: Colors.white,
                            ),
                  ),
                ),
                Expanded(
                  child: Text(
                    '($shortcut)',
                    textAlign: TextAlign.end,
                    style: Provider.of<ThemesNotifier>(context).currentThemeData.textTheme.bodyMedium,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
