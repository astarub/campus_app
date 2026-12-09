import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:campus_app/core/themes.dart';
import 'package:campus_app/l10n/l10n.dart';
import 'package:campus_app/utils/widgets/campus_icon_button.dart';
import 'package:campus_app/utils/widgets/styled_html.dart';

class ImprintPage extends StatelessWidget {
  const ImprintPage({super.key});

  static const String _imprintHtmlDe = '''
                    <h4>Inhaltlich Verantwortliche gemäß § 10 Absatz 3 MDStV:</h4>

                    Studierendenschaft der Ruhr-Universität Bochum<br>
                    Allgemeiner Studierendenausschuss<br>
                    SH 0/11<br>
                    Universitätsstr. 150<br>
                    44780 Bochum<br>
                    <br>
                    Inhaltlich Verantwortlich:<br>
                    Jasmin Al Osman (Vorsitzende)<br>
                    <br>
                    Vertretungsberechtigter Vorstand:<br>
                    Tim Barsch<br>
                    Tobias Beckschulte<br>
                    Jan Hendrick Gallert<br>
                    Viviane Götten<br>
                    Paul Hoffstiepel<br>
                    Nathalie Lämmer<br>
                    Roni Özdemir<br>
                    Meliena Walm<br>
                    <br>
                    Telefon: <a href="tel:+492343222416">+49 234 3222416</a><br>
                    E-Mail: <a href="mailto:info@asta-bochum.de">info@asta-bochum.de</a><br>
                    Internet: <a href="https://www.asta-bochum.de">https://www.asta-bochum.de</a><br>
                    <br>
                    Die Studierendenschaft ist eine Teilkörperschaft öffentlichen Rechts.
                    <br>
                    <h4>Inhalte</h4><br>
                    Die Inhalte unserer Seiten wurden mit größter Sorgfalt erstellt. Für die Richtigkeit, Vollständigkeit und Aktualität der Inhalte können wir jedoch keine Gewähr übernehmen. 
                    Als Diensteanbieter sind wir gemäß § 7 Abs.1 TMG für eigene Inhalte auf diesen Seiten nach den allgemeinen Gesetzen verantwortlich. 
                    Nach §§ 8 bis 10 TMG sind wir als Diensteanbieter jedoch nicht verpflichtet, übermittelte oder gespeicherte fremde Informationen zu überwachen oder nach Umständen zu forschen, die auf eine rechtswidrige Tätigkeit hinweisen. 
                    Verpflichtungen zur Entfernung oder Sperrung der Nutzung von Informationen nach den allgemeinen Gesetzen bleiben hiervon unberührt.<br>Eine diesbezügliche Haftung ist jedoch erst ab dem Zeitpunkt der Kenntnis einer konkreten Rechtsverletzung möglich. 
                    Bei Bekanntwerden von entsprechenden Rechtsverletzungen werden wir diese Inhalte umgehend entfernen.
                    <h4>Haftungshinweis</h4>
                    Unser Angebot enthält Links zu externen Webseiten Dritter, auf deren Inhalte wir keinen Einfluss haben. 
                    Deshalb können wir für diese fremden Inhalte auch keine Gewähr übernehmen. 
                    Für die Inhalte der verlinkten Seiten ist stets der jeweilige Anbieter oder Betreiber der Seiten verantwortlich. 
                    Die verlinkten Seiten wurden zum Zeitpunkt der Verlinkung auf mögliche Rechtsverstöße überprüft. 
                    Rechtswidrige Inhalte waren zum Zeitpunkt der Verlinkung nicht erkennbar. 
                    Eine permanente inhaltliche Kontrolle der verlinkten Seiten ist jedoch ohne konkrete Anhaltspunkte einer Rechtsverletzung nicht zumutbar. 
                    Bei Bekanntwerden von Rechtsverletzungen werden wir derartige Links umgehend entfernen.
                    ''';

  static const String _imprintHtmlEn = '''
                    <h4>Responsible for content pursuant to § 10 (3) MDStV:</h4>

                    Studierendenschaft der Ruhr-Universität Bochum<br>
                    Allgemeiner Studierendenausschuss (AStA)<br>
                    SH 0/11<br>
                    Universitätsstr. 150<br>
                    44780 Bochum<br>
                    <br>
                    Responsible for content:<br>
                    Jasmin Al Osman (Chair)<br>
                    <br>
                    Authorized Executive Board:<br>
                    Tim Barsch<br>
                    Tobias Beckschulte<br>
                    Jan Hendrick Gallert<br>
                    Viviane Götten<br>
                    Paul Hoffstiepel<br>
                    Nathalie Lämmer<br>
                    Roni Özdemir<br>
                    Meliena Walm<br>
                    <br>
                    Phone: <a href="tel:+492343222416">+49 234 3222416</a><br>
                    Email: <a href="mailto:info@asta-bochum.de">info@asta-bochum.de</a><br>
                    Website: <a href="https://www.asta-bochum.de">https://www.asta-bochum.de</a><br>
                    <br>
                    The student body (Studierendenschaft) is a public-law corporation (Teilkörperschaft öffentlichen Rechts).
                    <br>
                    <h4>Content</h4><br>
                    The contents of our pages were created with the utmost care. However, we cannot guarantee the accuracy, completeness, or timeliness of the content.
                    As a service provider, we are responsible for our own content on these pages under general laws pursuant to § 7 (1) TMG.
                    Pursuant to §§ 8 to 10 TMG, however, we as a service provider are not obliged to monitor transmitted or stored third-party information or to investigate circumstances that indicate illegal activity.
                    Obligations to remove or block the use of information under general laws remain unaffected.<br>Liability in this regard is only possible from the time we become aware of a specific infringement.
                    If we become aware of any such legal infringements, we will remove this content immediately.
                    <h4>Liability for Links</h4>
                    Our offering contains links to external third-party websites over whose content we have no influence.
                    Therefore, we cannot assume any liability for this external content.
                    The respective provider or operator of the linked pages is always responsible for their content.
                    The linked pages were checked for possible legal violations at the time of linking.
                    Illegal content was not recognizable at the time of linking.
                    However, permanent monitoring of the content of linked pages is not reasonable without concrete evidence of a legal violation.
                    If we become aware of any legal infringements, we will remove such links immediately.
                    ''';

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isGerman = Localizations.localeOf(context).languageCode == 'de';

    return Scaffold(
      backgroundColor: Provider.of<ThemesNotifier>(context).currentThemeData.colorScheme.surface,
      body: Padding(
        padding: const EdgeInsets.only(top: 20),
        child: Column(
          children: [
            // Back button & page title
            Padding(
              padding: const EdgeInsets.only(bottom: 20, left: 20, right: 20),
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
                        l10n.moreImprint,
                        style: Provider.of<ThemesNotifier>(context).currentThemeData.textTheme.displayMedium,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            // Content
            Expanded(
              child: Padding(
                padding: const EdgeInsets.only(bottom: 20, left: 20, right: 20),
                child: SingleChildScrollView(
                  child: StyledHTML(
                    context: context,
                    text: isGerman ? _imprintHtmlDe : _imprintHtmlEn,
                    textAlign: TextAlign.justify,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
