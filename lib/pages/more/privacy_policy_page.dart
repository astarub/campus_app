import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:campus_app/core/themes.dart';
import 'package:campus_app/l10n/l10n.dart';
import 'package:campus_app/utils/widgets/campus_icon_button.dart';
import 'package:campus_app/utils/widgets/styled_html.dart';

class PrivacyPolicyPage extends StatelessWidget {
  const PrivacyPolicyPage({super.key});

  static const String _privacyHtmlDe = '''
                    <h2>Verantwortliche Stelle im Sinne der Datenschutzgesetze, insbesondere der EU-Datenschutzgrundverordnung (DSGVO), ist:</h2><br>
                    <br>
                    AStA an der Ruhr-Universität Bochum<br>
                    Paul Hoffstiepel (Vorsitzender)<br>
                    <br>
                    Studierendenhaus 0/11<br>
                    Universitätsstr. 150<br>
                    44801 Bochum<br>
                    <br>
                    Telefon: <a href="tel:+492343222416">+49 234 3222416</a><br>
                    E-Mail: <a href="mailto:info@asta-bochum.de">info@asta-bochum.de</a><br>
                    <br>
                    Sie können sich jederzeit mit einer Beschwerde an die zuständige Aufsichtsbehörde wenden. Diese ist:
                    <br>
                    Landesbeauftragte für Datenschutz und Informationsfreiheit Nordrhein-Westfalen<br>
                    Postfach 20 04 44<br>
                    40102 Düsseldorf<br>
                    Tel.: <a href="tel:+49211384240">+49 211 384240</a><br>
                    Fax: +49 211 3842410<br>
                    E-Mail: <a href="mailto:poststelle@ldi.nrw.de">poststelle@ldi.nrw.de</a><br>
                    Internet: <a href="https://ldi.nrw.de">https://ldi.nrw.de</a><br>
                    <br>
                    <h2>Datenverarbeitung durch die Nutzung der Campus App</h2><br>
                    Bei der Nutzung der Campus App werden Daten erhoben und ausgetauscht, die zur Verwendung des Angebotes erforderlich sind. Dies sind:<br>
                    - IP-Adresse<br>
                    - Verwendetes Betriebssystem<br>
                    - Uhrzeit der Serveranfrage<br>
                    - Übertragene Datenmenge<br>
                    - Standortdaten<br>
                    <br>
                    Diese Daten werden bei der Nutzung der Campus App ebenfalls in Log-Dateien über den Zeitpunkt des Besuches hinaus auf einem Server, welcher durch den AStA betrieben wird und ggf. auf einem Server einer besuchten Seite gespeichert.<br>
                    Unsere App stellt Neuigkeiten verschiedener Internetseiten bereit, die nicht von der verfassten Studierendenschaft der Ruhr-Universität Bochum betrieben werden. 
                    Ein Einfluss auf die Verarbeitung der dort erhobenen Daten besteht nicht. 
                    Die oben genannten Nutzungsdaten werden dabei an folgende Anbieter übermittelt: <br>
                    - ruhr-uni-bochum.de, Universitätsstraße 150, 44801 Bochum. Datenschutzerklärung: <a href="https://www.ruhr-uni-bochum.de/de/datenschutz">https://www.ruhr-uni-bochum.de/de/datenschutz</a><br>
                    <br>
                    Bei der Installation der App werden Benutzer:innen danach gefragt, ob sie Push Notifications zu bestimmten Themen bekommen möchten. 
                    Wenn Nutzer:innen in den Bezug von Push Notifications einwilligen, werden personenbezogene Daten wie z.B. IP-Adresse und die gewählten Themen an Server der Firma Google Inc. übertragen. 
                    Die Daten werden ohne angemessenes Schutzniveau im Sinne von Art. 46 DSGVO an Server von Google in die USA übertragen. 
                    Siehe dazu auch „Schrems II-Urteil“ (Az.: C-311/18 vom 16.07.2020) des EuGH. 
                    Es besteht das Risiko, dass US-Sicherheitsbehörden auf die Daten zugreifen, ohne dass Betroffene darüber informiert werden und ohne dass Rechtsbehelfe eingelegt werden können. 
                    Die Übermittlung erfolgt daher nur auf Grundlage der ausdrücklichen Einwilligung nach Art. 49 Abs. 1 a der DSGVO.
                    <br>
                    Die Einwilligung kann jederzeit in der Campus App unter dem Menüpunkt „Mehr“, im Untermenü „Einstellungen“ widerrufen werden.<br>
                    <br>
                    Weitere Informationen in den Datenschutzhinweisen zu Firebase von Google: <a href="https://firebase.google.com/support/privacy">https://firebase.google.com/support/privacy</a><br>
                    „Schrems II“ – Urteil des EuGH: <a href="https://curia.europa.eu/juris/liste.jsf?language=de&num=C-311/18">https://curia.europa.eu/juris/liste.jsf?language=de&num=C-311/18</a><br>
                    <br>
                    Die Campus App enthält Links zu Webseiten anderer Anbieter.<br>
                    Wir haben keinen Einfluss darauf, dass diese Anbieter die Datenschutzbestimmungen einhalten.<br> 
                    Eine permanente Überprüfung der Links ist ohne konkrete Hinweise auf Rechtsverstöße nicht zumutbar.<br> 
                    Bei Bekanntwerden von Rechtsverstößen werden betroffene Links unverzüglich gelöscht.<br>
                    <br>
                    Bei der Nutzung des Raumfinders der Campus App werden die aktuellen Standortdaten des Endgerätes verarbeitet und bis zum Schließen der App zwischengespeichert.<br> 
                    Eine Einwilligung wird hierfür vom Betriebssystem eingeholt und kann jederzeit durch den Nutzer widerrufen werden.<br>
                    <br>
                    Bei der Nutzung der Funktion zum Anzeigen des Semestertickets werden die RUB Logindaten (LoginID, Passwort) lokal auf dem Gerät gespeichert; dies ist zum Abrufen des Tickets unabdingbar. Eine Übermittlung der Daten erfolgt nur an den offiziellen SSO Provider der RUB.
                    <br>
                    <h2>Zweck der Datenverarbeitung</h2><br>
                    Die Verarbeitung der personenbezogenen Daten der Nutzer ist für den ordnungsgemäßen Betrieb der App erforderlich.<br> 
                    Dabei ist es unerlässlich, dass beispielsweise beim Abrufen der Speisepläne durch einen Server des AStAs personenbezogene Daten erhoben werden.<br>
                    Des Weiteren werden beim Laden der Artikel im Newsfeed Daten an die oben genannten Seiten übermittelt.<br>
                    <br>
                    <h2>Löschung bzw. Sperrung der Daten</h2><br>
                    Nach den Grundsätzen der Datenvermeidung und der Datensparsamkeit speichern wir alle Daten, die wir für die in dieser Datenschutzerklärung genannten bzw. anderen rechtlich vorgeschriebenen Gründe erhoben haben, nur so lange, wie dies für den jeweiligen Zweck notwendig ist. Nach Wegfall des Zweckes bzw. nach Ablauf der Fristen werden die Daten entsprechend der gesetzlichen Vorgaben gelöscht, vernichtet oder gesperrt.<br>
                    <br>
                    Gesetzliche Grundlagen für die Aufbewahrungsfristen werden in der Abgabenordnung §§ 147 und 257 geregelt.<br>
                    <br>
                    <h2>Rechtsgrundlagen (nach Art. 13 DSGVO)</h2><br>
                    Wir speichern Ihre Daten nur so lange, wie es notwendig ist. Wir verarbeiten Ihre Daten auf den folgenden Rechtsgrundlagen:<br>
                    <br>
                    Artikel 6 Absatz 1 und Artikel 7 DSGVO für die Erfüllung von Leistungen und rechtlicher Verpflichtungen.<br>
                    Artikel 28 DSGVO für die Verarbeitung von personenbezogenen Daten im Auftrag.<br>
                    Nach Ablauf der Fristen werden Ihre Daten routinemäßig gelöscht.<br>
                    <br>
                    <h2>Ihre Rechte</h2><br>
                    Die Datenschutzgrundverordnung räumt Ihnen folgende Rechte ein:<br>
                    <br>
                    Verlangen einer Bestätigung über die Verarbeitung Sie betreffender personenbezogener Daten (Art. 15)<br>
                    Verlangen einer Kopie der Daten (Art. 15)<br>
                    Recht auf Korrektur unrichtiger Sie betreffender personenbezogener Daten (Art. 16)<br>
                    Recht auf Vervollständigung unvollständiger Sie betreffender personenbezogener Daten (Art. 16)<br>
                    Recht auf Löschung Sie betreffender personenbezogener Daten („Recht auf Vergessenwerden“, Art. 17)<br>
                    Recht auf Einschränkung Sie betreffender personenbezogener Daten (Art. 18)<br>
                    Recht auf die Übertragung der Daten an einen Dritten (Art. 20)<br>
                    Beschwerde bei der oben genannten Aufsichtsbehörde (Art. 77)<br>
                    Erteilte Einwilligungen können Sie mit Wirkung für die Zukunft widerrufen (Art. 7 Abs. 3)<br>
                    Recht auf Widerspruch der Verarbeitung Sie betreffender personenbezogener Daten (Art. 21)<br>
                    Sollten Sie Fragen zu einzelnen Punkten haben oder eines Ihrer Rechte ausüben wollen, wenden Sie sich an die oben angegebene verantwortliche Stelle oder an unseren Datenschutzbeauftragten unter <a href="mailto:datenschutz@asta-bochum.de">datenschutz@asta-bochum.de</a>.<br>
                    <br>
                    ''';

  static const String _privacyHtmlEn = '''
                    <h2>Controller within the meaning of data protection laws, in particular the EU General Data Protection Regulation (GDPR):</h2><br>
                    <br>
                    AStA at Ruhr-Universität Bochum<br>
                    Paul Hoffstiepel (Chair)<br>
                    <br>
                    Studierendenhaus 0/11<br>
                    Universitätsstr. 150<br>
                    44801 Bochum<br>
                    <br>
                    Phone: <a href="tel:+492343222416">+49 234 3222416</a><br>
                    Email: <a href="mailto:info@asta-bochum.de">info@asta-bochum.de</a><br>
                    <br>
                    You may lodge a complaint with the competent supervisory authority at any time. This is:<br>
                    Landesbeauftragte für Datenschutz und Informationsfreiheit Nordrhein-Westfalen<br>
                    Postfach 20 04 44<br>
                    40102 Düsseldorf<br>
                    Phone: <a href="tel:+49211384240">+49 211 384240</a><br>
                    Fax: +49 211 3842410<br>
                    Email: <a href="mailto:poststelle@ldi.nrw.de">poststelle@ldi.nrw.de</a><br>
                    Website: <a href="https://ldi.nrw.de">https://ldi.nrw.de</a><br>
                    <br>
                    <h2>Data Processing When Using the Campus App</h2><br>
                    When you use the Campus App, data required to provide the service is collected and exchanged. This includes:<br>
                    - IP address<br>
                    - Operating system used<br>
                    - Time of the server request<br>
                    - Amount of data transferred<br>
                    - Location data<br>
                    <br>
                    When using the Campus App, this data is also stored in log files beyond the duration of your visit on a server operated by the AStA and, where applicable, on a server of a visited website.<br>
                    Our app displays news from various websites that are not operated by the student body of Ruhr-Universität Bochum.
                    We have no influence over the processing of data collected there.
                    The usage data listed above is transmitted to the following providers:<br>
                    - ruhr-uni-bochum.de, Universitätsstraße 150, 44801 Bochum. Privacy policy: <a href="https://www.ruhr-uni-bochum.de/de/datenschutz">https://www.ruhr-uni-bochum.de/de/datenschutz</a><br>
                    <br>
                    When installing the app, users are asked whether they wish to receive push notifications on specific topics.
                    If users consent to receiving push notifications, personal data such as IP address and selected topics are transmitted to servers of Google Inc.
                    This data is transferred to Google servers in the USA without an adequate level of protection within the meaning of Art. 46 GDPR.
                    See also the "Schrems II" ruling (Case C-311/18 of July 16, 2020) of the CJEU.
                    There is a risk that U.S. security authorities may access this data without data subjects being informed and without legal remedies being available.
                    The transfer therefore takes place solely on the basis of explicit consent pursuant to Art. 49 (1)(a) GDPR.<br>
                    Consent can be revoked at any time in the Campus App under the menu item "More" → "Settings".<br>
                    <br>
                    Further information in Google's Firebase privacy notice: <a href="https://firebase.google.com/support/privacy">https://firebase.google.com/support/privacy</a><br>
                    "Schrems II" ruling of the CJEU: <a href="https://curia.europa.eu/juris/liste.jsf?language=en&num=C-311/18">https://curia.europa.eu/juris/liste.jsf?language=en&num=C-311/18</a><br>
                    <br>
                    The Campus App contains links to websites of other providers.<br>
                    We have no influence over whether these providers comply with data protection regulations.<br>
                    Permanent monitoring of links without concrete indications of legal violations is not reasonable.<br>
                    If we become aware of legal violations, affected links will be deleted immediately.<br>
                    <br>
                    When using the room finder feature of the Campus App, the device's current location data is processed and cached until the app is closed.<br>
                    Consent is requested by the operating system and can be revoked by the user at any time.<br>
                    <br>
                    When using the semester ticket display feature, your RUB login credentials (LoginID, password) are stored locally on the device; this is strictly necessary to retrieve the ticket. Data is transmitted exclusively to the official RUB SSO provider.<br>
                    <h2>Purpose of Data Processing</h2><br>
                    Processing users' personal data is necessary for the proper operation of the app.<br>
                    For example, personal data must be collected by an AStA server when retrieving cafeteria menus.<br>
                    Furthermore, data is transmitted to the websites listed above when loading articles in the news feed.<br>
                    <br>
                    <h2>Deletion or Blocking of Data</h2><br>
                    In accordance with the principles of data avoidance and data minimization, we store all data collected for the reasons stated in this privacy policy or for other legally prescribed reasons only as long as necessary for the respective purpose. Once the purpose ceases to apply or the statutory periods expire, the data is deleted, destroyed, or blocked in accordance with legal requirements.<br>
                    <br>
                    Statutory retention periods are regulated in §§ 147 and 257 of the German Fiscal Code (Abgabenordnung).<br>
                    <br>
                    <h2>Legal Basis (pursuant to Art. 13 GDPR)</h2><br>
                    We store your data only as long as necessary. We process your data on the following legal bases:<br>
                    <br>
                    Article 6 (1) and Article 7 GDPR for the fulfillment of services and legal obligations.<br>
                    Article 28 GDPR for commissioned processing of personal data.<br>
                    Once the retention periods expire, your data is routinely deleted.<br>
                    <br>
                    <h2>Your Rights</h2><br>
                    The General Data Protection Regulation grants you the following rights:<br>
                    <br>
                    Right to request confirmation of whether personal data concerning you is being processed (Art. 15)<br>
                    Right to request a copy of the data (Art. 15)<br>
                    Right to rectification of inaccurate personal data concerning you (Art. 16)<br>
                    Right to completion of incomplete personal data concerning you (Art. 16)<br>
                    Right to erasure of personal data concerning you ("right to be forgotten", Art. 17)<br>
                    Right to restriction of processing of personal data concerning you (Art. 18)<br>
                    Right to data portability to a third party (Art. 20)<br>
                    Right to lodge a complaint with the supervisory authority listed above (Art. 77)<br>
                    Right to withdraw consent at any time with effect for the future (Art. 7 (3))<br>
                    Right to object to the processing of personal data concerning you (Art. 21)<br>
                    If you have questions about any of these points or wish to exercise any of your rights, please contact the controller listed above or our data protection officer at <a href="mailto:datenschutz@asta-bochum.de">datenschutz@asta-bochum.de</a>.<br>
                    <br>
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
                        l10n.morePrivacyPolicy,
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
                    text: isGerman ? _privacyHtmlDe : _privacyHtmlEn,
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
