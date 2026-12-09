List<Map<String, String>> getFaqEntries(String languageCode) {
  switch (languageCode) {
    case 'de':
      return faqEntriesDe;
    case 'en':
    default:
      return faqEntriesEn;
  }
}

const List<Map<String, String>> faqEntriesDe = [
  {
    'title': 'Anwesenheitspflicht',
    'content': '''
      Unabhängig von digitalen Semestern, was historisch betrachtet eine Ausnahmefallregelung an der RUB darstellt, 
      gilt in einigen Ausnahmefällen und bestimmten Kursformaten eine Anwesenheitspflicht. Die Anwesenheitspflicht, 
      die früher bestand, ist mit Inkrafttreten des Hochschulzukunftsgesetzes NRW zum Oktober 2014 abgeschafft worden. 
      Danach ist es grundsätzlich verboten die Erbringung und Eintragung einer Leistung von der Anwesenheit in einer 
      Lehrveranstaltung abhängig zu machen. Davon ausgenommen sind jedoch vor allem Exkursionen, Sprachkurse, Praktika, 
      praktische Übungen und vergleichbare Lehrveranstaltungen. Sollte in einer deiner Veranstaltungen trotz des Verbotes 
      eine Anwesenheitspflicht verlangt werden, kannst du dich hier melden: 
      <a href="https://asta-bochum.de/anwesenheitspflicht">https://asta-bochum.de/anwesenheitspflicht</a>
    ''',
  },
  {
    'title': 'AStA-Messenger',
    // DIN 5008 for Phone Numbers
    'content': '''
      Ab sofort sind wir unter der Mobilfunknummer <a href="https://wa.me/4915222614240">+49 152 22614240</a>  für 
      allgemeine Fragen bei Whatsapp erreichbar.
    ''',
  },
  {
    'title': 'Barrierefreiheit',
    'content': '''
      Barrierefreiheit bedeutet die Umwelt und Infrastruktur in dem Sinne zu gestalten, dass sie auch von Menschen mit 
      Beeinträchtigungen ohne zusätzliche Hilfe in Anspruch genommen werden kann. Das Studium für Menschen mit 
      Beeinträchtigungen ist in vielerlei Hinsicht erschwert. Die RUB besitzt jedoch Initiativen den Studienalltag so 
      weit wie möglich zu vereinfachen und jeder bzw. jedem Studierenden zugänglich zu machen. Unserer „Autonomes 
      Referat für Menschen mit Behinderungen und sämtlichen Beeinträchtigungen“ und das BZI des AkaFö sind dabei eure 
      erste Anlaufstelle für einen Einblick in die Angebote. So bietet die Universitätsbibliothek (UB) z.B. einen 
      Service zur Literaturbeschaffung an, um Barrierefreiheit zu ermöglichen. Auf der Internetseite 
      <a href="https://uni.ruhr-uni-bochum.de/de/inklusion">https://uni.ruhr-uni-bochum.de/de/inklusion</a> 
      sind weitergehende Informationen für euch aufgelistet.
    ''',
  },
  {
    'title': 'Bibliotheken',
    'content': '''
      Das Bibliothekssystem der RUB setzt sich aus der Universitätsbibliothek (UB), dem zentralen Gebäude des Campus 
      und den in den Gebäuden verteilten Fachbibliotheken zusammen. Diese bieten dir einen Raum zum Lernen und 
      Recherchieren für Hausarbeiten und Referate oder zum Lernen für Klausuren. Für jede einzelne Bibliothek bestehen 
      gesonderte Regeln, was eine mögliche Ausleihe und die Öffnungszeiten betrifft. Die UB ist in den Zeiten von MO-FR: 
      8.00 bis 23.00 Uhr und SA-SO: von 10.00 bis 19.00 Uhr geöffnet. Die UB stellt eine große Zahl an Arbeitsplätzen mit 
      und ohne PC bereit. Für die Benutzung der Schließfächer ist eine 2€-Münze erforderlich! Erfahrt alle auf Corona 
      bezogenen und alle aktualisierten Informationen auf der Internetseite der UB. Im Servicereferat des AStA kannst du 
      auch kostenfrei einen AStA-Chip erhalten, der in die UB-Schließfächer passt. Eine Auflistung aller Fachbibliotheken 
      und weitere Informationen: <a href="https://www.ub.rub.de">https://www.ub.rub.de</a>
    ''',
  },
  {
    'title': 'Credit Points',
    'content': '''
      Credit Points (CP) werden für jede erbrachte Prüfungsleistung vergeben. Du brauchst eine gewisse Anzahl von CP, 
      um Module abzuschließen und dich letztlich für deine Abschlussprüfungen anzumelden. Dabei soll 1 CP einem 
      Arbeitsaufwand von 30 Semesterwochenstunden entsprechen. Dieser umfasst die Vor- und Nachbereitung sowie die 
      Wochenstunden der Veranstaltung. Wie viele CP für eine Lehrveranstaltung vergeben werden kannst du deiner 
      Prüfungsordnung entnehmen.
    ''',
  },
  {
    'title': 'eCampus',
    'content': '''
      eCampus ist ein zentrales Verwaltungsportal für Studenten. Dort kann nach der Anmeldung das Semesterticket abgerufen 
      werden oder auch der zu zahlende Semesterbeitrag eingesehen werden. Weitere Informationen finden sich unter 
      <a href="https://www.it-services.ruhr-uni-bochum.de/services/ecampus.html.de">
      https://www.it-services.ruhr-uni-bochum.de/services/ecampus.html.de</a>
    ''',
  },
  {
    'title': 'ECTS',
    'content': '''
      Das „European Credit Transfer System“ (Europäisches System zur Übertragung und Akkumulierung von Studienleistungen), 
      kurz ECTS, bietet die Möglichkeit, die an einer Hochschuleinrichtung erworbenen Leistungspunkte auf ein Studium an 
      einer anderen Hochschuleinrichtung anzurechnen. ECTS-Leistungspunkte entsprechen dem Lernen auf der Grundlage von 
      definierten Lernzielen und dem damit verbundenen Arbeitspensum. Es soll Studierende bei einem Umzug von einem Land 
      in ein anderes behilflich sein und sie dabei unterstützen, ihre akademischen Qualifikationen und Studienzeiten im 
      Ausland anerkennen zu lassen. Mehr Infos findet ihr unter: 
      <a href="https://education.ec.europa.eu/de/europaeisches-system-zur-uebertragung-und-akkumulierung-von-studienleistungen-ects">
      https://education.ec.europa.eu/de/europaeisches-system-zur-uebertragung-und-akkumulierung-von-studienleistungen-ects</a>
    ''',
  },
  {
    'title': 'Inklusion',
    'content': '''
      Unter Inklusion verstehen wir die Teilhabe aller Menschen an der Gesellschaft. Konnotiert ist dieser Begriff 
      insbesondere durch die Berücksichtigung benachteiligter Personengruppen, denen eine soziale Ungleichheit und mangelnde 
      Chancengleichheit infolge einer studienerschwerenden gesundheitlichen Beeinträchtigung vorausgeht. Wir an der RUB sind 
      bestrebt die Chancen und das Recht auf Bildung für alle Menschen gleich zu gestalten. An der RUB gibt es diverse Initiativen, 
      die euch in diesen Belangen mit Rat und Tat zur Seite stehen. Unser „Autonomes Referat für Menschen mit Behinderungen und 
      sämtlichen Beeinträchtigungen“ ist hierzu neben dem „BZI“ des AkaFö, dem Beratungszentrum zur Inklusion Behinderter, eure 
      erste Anlaufstelle. Neu ist das Förderprojekt „Inklusive Hochschule“, das sich dem Ziel verschrieben hat, Studierenden 
      mit Behinderung oder chronischer Erkrankung die gleichberechtigte Teilhabe am Studium zu ermöglichen. Dorthin könnt 
      Ihr Euch auch mit Kritik, Lob und Euren Wünschen zum Thema Inklusion an der RUB wenden (z.B. per Mail an 
      <a href="mailto:inklusion@rub.de">inklusion@rub.de</a>). Auf der Internetseite 
      <a href="https://uni.ruhr-uni-bochum.de/de/inklusion">https://uni.ruhr-uni-bochum.de/de/inklusion</a> sind Informationen 
      zum BZI für euch aufgelistet. Auch die zentrale Studienberatung (ZSB) kann euch eine erste Hilfestellung in diesen 
      Belangen geben.
    ''',
  },
  {
    'title': 'Labor-Praktika',
    'content': '''
      Das Absolvieren von Labor-Praktika wird vor allem in naturwissenschaftlichen und ingenieurswissenschaftlichen 
      Studiengängen sowie in der Medizin von dir erwartet. Es werden vorbereitende Einführungsveranstaltungen und Sicherheitsbelehrungen 
      angeboten. Außerdem musst du weitere Anforderungen erfüllen. Diese kannst du auf den Webseiten der Lehrstühle erfahren.
    ''',
  },
  {
    'title': 'Nachteilsausgleich',
    'content': '''
      Ein „Nachteilsausgleich“ bezeichnet im sozialrechtlichen Sinne die Ansprüche auf Hilfe und Ausgleich, die einem 
      jeden Studierenden mit Beeinträchtigungen unter bestimmten Voraussetzungen zustehen. Umfasst werden hinsichtlich 
      des Studiums an der RUB dabei Lehr- und Prüfungsbedingungen des jeweiligen Studiengangs. Neben der Verlängerung 
      der Schreibzeit bei Klausuren können insbesondere flexible Pausenregelungen, die Notwendigkeit bestimmter technischer, 
      elektronischer oder sonstiger apparativer Hilfen sowie einer Veränderung der Arbeitsplatzorganisation berücksichtigt 
      werden. Unser „Autonomes Referat für Menschen mit Behinderungen und sämtlichen Beeinträchtigungen“ ist hierzu neben 
      dem „BZI“ des AkaFö, dem Beratungszentrum zur Inklusion Behinderter, eure erste Anlaufstelle. Hier erhaltet ihr 
      Beratungsangebote und eine erste Hilfe und Information zu euren Möglichkeiten an der RUB.
    ''',
  },
  {
    'title': 'Optionalbereich',
    'content': '''
      Neben den Lehrveranstaltungen deines spezifischen Bachelor-Studienganges musst du zudem eine gewisse Anzahl von Kursen 
      belegen, in denen der Erwerb von fächerübergreifenden Kenntnissen und Kompetenzen im Vordergrund steht. Diese kannst 
      du weitestgehend nach Interesse aus verschiedenen geistes-, gesellschafts- und naturwissenschaftlichen Bereichen auswählen. 
      Zudem erhältst du Einblicke in Fremdsprachen, Präsentations- und Kommunikationstechniken, Informationstechnologien 
      und interdisziplinäre oder schul- und unterrichtsbezogene Module. 
      <a href="https://rub.de/optionalbereich/">https://rub.de/optionalbereich/</a>
    ''',
  },
  {
    'title': 'Prüfungsleistungen',
    'content': '''
      Welche Leistungen von dir im Rahmen einer Lehrveranstaltung erbracht werden müssen kannst du dem Modulhandbuch deines 
      Studienfaches, dem Vorlesungsverzeichnis oder eCampus entnehmen. Es gibt sowohl benotete als auch unbenotete 
      Veranstaltungen. Die meisten Prüfungsleistungen bestehen aus Klausuren, Referaten und/oder Hausarbeiten.
    ''',
  },
  {
    'title': 'Prüfungsordnungen',
    'content': '''
      In der Prüfungsordnung deines Studienganges sind diejenigen Prüfungsleistungen aufgeführt, die du für deinen Abschluss 
      erbringen musst. Auch ist dort geregelt, ob und wie oft du eine nicht bestandene Prüfung wiederholen bzw. verschieben 
      kannst. Schon allein im Hinblick auf deinen Studienverlauf und deinen Abschluss ist ein Blick in die Prüfungsordnung 
      dringend zu empfehlen!
    ''',
  },
  {
    'title': 'Raum der Stille',
    'content': '''
      Der „Raum der Stille“ soll zu Beginn des Wintersemesters am 11.10. eingeweiht werden und religionsübergreifend spirituellen 
      Bedürfnissen und dem individuellen Gebet Raum geben. Er wird aber auch für Menschen da sein, die aus nicht-religiösen 
      Gründen die Stille suchen, um etwas für ihre Gesundheit und ihr Wohlbefinden zu tun. Die Anerkennung und Förderung 
      religiöser Vielfalt schafft eine Atmosphäre der gegenseitigen Verbundenheit und Wertschätzung. Der Raum befindet sich 
      im Gebäude der Mensa auf der Ebene der Roten Beete.
    ''',
  },
  {
    'title': 'Semesterticket',
    'content': '''
      Das Deutschland-Semesterticket gilt deutschlandweit für den öffentlichen Nahverkehr. 
      Es können alle Verkehrsmittel des ÖPNV (alle Fahrzeuge des Nahverkehrs, Busse, Straßen-, Stadt- und U-Bahnen sowie S-Bahnen, Regionalbahnen und Regionalexpresse der 2. Klasse) benutzt werden. 
      Es ist keine Fahrrad- und Personenmitnahme möglich.
      IC/EC, ICE, dürfen grundsätzlich nicht benutzt werden, es sei denn diese Züge werden aufgrund außergewöhnlicher Verspätungen der REs und RBs für Deutschland-Semestertickets freigegeben.
      Das Deutschland-Semesterticket ist jeweils gültig vom 01.04. bis zum 30.09. für ein Sommersemester und vom 01.10. bis zum 31.03. für ein Wintersemester. Also denk daran, dich rechtzeitig zurückzumelden und den Fahrausweis verlängern zu lassen.

      Dein Ticket ist nur in Verbindung mit einem amtlichen Lichtbildausweis wie Personalausweis oder Reisepass gültig. Aufgrund der bundesweiten Tarifbestimmung ist das Ticket ausschließlich in digitaler Form gültig, und zwar als Download, den du in deinem Handy-Wallet mitführst oder online aufgerufen im RIDE Ticketing Campusportal.
      
      Für das Mitführen des Tickets auf einem digitalen Endgerät (z.B. Smartphone, Tablet, Laptop) gilt:
      Das Gerät muss bei Nutzung der Angebote geladen und voll funktionsfähig sein
      Bestimmte Ticketmerkmale müssen darstellbar sein: Name, Geburtsdatum, QR-Code
      Falls du dein Ticket vergessen hast und kontrolliert wirst, so gilt dies nicht als Schwarzfahren. Du musst später dein Deutschland-Semesterticket vorzeigen und eine Verwaltungsgebühr zahlen. Die Gebühr ist abhängig vom jeweiligen Verkehrsbetrieb und liegt in der Regel zwischen 4 und 8 Euro. Das gültige Ticket muss dann meist innerhalb von 7 Tagen nachgezeigt werden.
      
      Es ist keine Fahrrad- und Personenmitnahme möglich. 
      Für die Fahrradmitnahme muss eine Erweiterung hinzugebucht werden (z.B. Fahrradticket für 24h, NRWupgrade Fahrrad für die Nutzung in NRW).

      <a href="https://asta-bochum.de/informationen-zum-deutschland-semesterticket-ab-dem-sommersemester-2024/">Weitere Infos</a>

      <a href="https://abo.ride-ticketing.de/app/login?partnerId=61b1cbf4604e623aef325ef0e4226cea">Buchung/Infos</a>
    ''',
  },
  {
    'title': 'Sozialbeitrag',
    'content': '''
      Der Sozialbeitrag ist ein von jedem Studierenden für jedes Semester erneut zu entrichtender Pflichtbeitrag. 
      Der Betrag beläuft sich im Sommersemester 2024 auf insgesamt 325 €. 
      Enthalten sind 125 € für das Akademische Förderungswerk (AKAFÖ), welches z.B. für die Mensa und Wohnheime zuständig 
      ist, 176,4 € (regulär) für das Semesterticket sowie 23,6 € für die Studierendenschaft der RUB (AStA).
    ''',
  },
  {
    'title': 'Studierendensekretariat',
    'content': '''
      Das Studierendensekretariat (Gebäude SSC, Ebene 0, Raum 229) sowie die Infopoints, die über den Campus verteilt 
      sind, sind Anlaufstellen für Studierende zur Information rund um die Organisation des Studiums. Für weitere 
      Informationen und die einzelnen Standorte verweisen wir auf folgende Links: 
      <a href="https://rub.de/campusservice/standorte">Standorte</a> und <a href="https://rub.de/studierendensekretariat">
      Studierendensekretariat</a>
    ''',
  },
  {
    'title': 'Teamspeak',
    'content': '''
      Der Teamspeak-Server des AStA (TS³) bietet zu Zeiten von Corona eine persönliche Kontaktmöglichkeit des AStA zur 
      Studierendenschaft. Meldet euch hierzu einfach unter "AStARUB" an.
    ''',
  },
  {
    'title': 'UNIC',
    'content': '''
      Die Ruhr-Universität Bochum ist Teil des internationalen Universitätskonsortiums UNIC - „European University of 
      Post-Industrial Cities“. Es ist ein Verbund von acht Universitäten, der sich der Förderung von studentischer Mobilität 
      und gesellschaftlicher Integration widmet. Mit der Schaffung einer europäischen Universität soll der Austausch und 
      die Kooperation von Lehre, Forschung und Transfer gesteigert werden. Studierende, Forschende, Lehrende und das Personal 
      aus der Verwaltung sollen von den Möglichkeiten eines europäischen Campus profitieren. Zu UNIC gehören neben der RUB 
      die Universitäten aus Bilbao, Cork, Istanbul, Liège, Oulu, Rotterdam und Zagreb.
    ''',
  },
  {
    'title': 'Veranstaltungen',
    'content': '''
      Die Veranstaltungen deines Studienganges können sich von denen anderer Studienfächer unterscheiden. Die gängigsten 
      Formen und Bezeichnungen haben wir für euch aufgeführt. Vorlesungen sind dadurch gekennzeichnet, dass ein:e Dozierende:r 
      meistens frontal oder unter Einbeziehung des oft großen Auditoriums den Stoff vermittelt. Arbeitsgemeinschaften, 
      Übungen, Tutorien und Seminare sind in der Regel auf eine geringere Anzahl an Teilnehmer:innen begrenzt. In diesen 
      steht oftmals das Erlernen der wissenschaftlichen Arbeitsweise des Studienganges im Vordergrund. Tutorien zeichnen 
      zudem aus, dass sie von erfahrenen Studierenden geführt werden und den Übergang von der Schule zur Universität 
      erleichtern sollen. Welche Leistungen du erbringen musst, hängt auch hier von deiner Studienordnung ab. Falls du 
      deine Dozierenden "bewerten" möchtest, die Didaktik nicht angemessen findest oder eine Meinung zur Digitalisierung 
      abgeben möchtest, benutze den Melder des AStAs auf der Homepage: 
      <a href="https://asta-bochum.de/melder-fuer-probleme-mit-digitaler-lehre/">
      https://asta-bochum.de/melder-fuer-probleme-mit-digitaler-lehre/</a>
    ''',
  },
  {
    'title': 'Wohnungen',
    'content': '''
      Für alle Studierende, die nicht mehr zu Hause wohnen möchten oder denen dieses aufgrund eines studienbedingten 
      Ortswechsels nicht mehr möglich ist, stellt sich zwangsläufig die Frage wo sie eine neue Bleibe finden. Abhilfe 
      können die 21 Wohnheime des Akademischen Förderungswerkes (AKAFÖ) schaffen. Diese sind auf studentisches Wohnen 
      ausgerichtet und in der Nähe der RUB angesiedelt. Es gibt sowohl die Möglichkeit in Apartments oder Einzelzimmern 
      auf einer Gemeinschaftsetage als auch in Wohngemeinschaften zu leben. Zudem gibt es Wohnheime in privater 
      Trägerschaft. Doch auch abseits von Wohnheimen ist der Wohnungsmarkt in Bochum nicht so belastet wie in anderen 
      Universitätsstädten, sodass du in der Umgebung Bochums leicht eine passende Wohnung oder eine WG finden wirst. 
      Auch dabei bietet dir der AStA gerne eine Orientierungshilfe. AStA Wohnen findet sich unter:
      <a href="https://akafoe.de/wohnen">https://akafoe.de/wohnen</a> bzw. 
      <a href="https://asta-bochum.de/wohnungsboerse/">https://asta-bochum.de/wohnungsboerse</a>
    ''',
  },
  {
    'title': 'Zoom',
    'content': '''
      Zoom stellt eine Möglichkeit dar, virtuell an Veranstaltungen teilzunehmen. Welche Plattformen eure Dozierenden 
      präferieren, erfahrt ihr von eurer Fakultät. Informationen zur Teilnahme und Erstellung einer Zoom Videokonferenz 
      findet ihr unter <a href="https://it-services.ruhr-uni-bochum.de/bk/zoom.html.de">
      https://it-services.ruhr-uni-bochum.de/bk/zoom.html.de</a>
    ''',
  },
  {
    'title': 'Zentrale Notrufnummer RUB',
    // DIN 5008 for Phone Numbers
    'content': '''
      Die Ruhr-Universität verfügt über eine Leitwarte, die 24 Stunden besetzt und über die Nummer durchgehend erreichbar 
      ist. Bei Notfällen alarmiert sie Feuerwehr, Notarzt oder Polizei und zuständige Stellen innerhalb der Universität. 
      Speichert euch die Notruf-Nummer am besten in euer Handy ein: <a href="tel:+492343223333">0234 3223333</a>
    ''',
  },
];

const List<Map<String, String>> faqEntriesEn = [
  {
    'title': 'Accessibility',
    'content': '''
      Accessibility means designing environments and infrastructure so that people with disabilities or impairments can 
      use them without additional assistance. Studying with an impairment can be challenging in many ways, which is why 
      RUB runs initiatives to simplify everyday university life and make it accessible to every student. Our "Autonomous 
      Department for Students with Disabilities and Impairments" and the BZI (Counseling Center for the Inclusion of People 
      with Disabilities) at AKAFÖ are your first points of contact for an overview of available support. For example, the 
      University Library (UB) offers a literature acquisition service to support accessibility. More information is available at 
      <a href="https://uni.ruhr-uni-bochum.de/de/inklusion">https://uni.ruhr-uni-bochum.de/de/inklusion</a>.
    ''',
  },
  {
    'title': 'AStA Messenger',
    'content': '''
      You can reach us for general questions on WhatsApp via the mobile number 
      <a href="https://wa.me/4915222614240">+49 152 22614240</a>.
    ''',
  },
  {
    'title': 'Compensation for Disadvantages (Nachteilsausgleich)',
    'content': '''
      "Nachteilsausgleich" refers to legal entitlements to support and adjustments available under certain conditions to 
      students with disabilities or chronic illnesses. At RUB, this covers teaching and examination conditions within your 
      degree program. In addition to extended exam writing times, flexible break arrangements, technical or electronic aids, 
      and adjustments to workplace organization can be granted. Our "Autonomous Department for Students with Disabilities and 
      Impairments" and the BZI at AKAFÖ are your first points of contact for counseling and information on your options at RUB.
    ''',
  },
  {
    'title': 'Courses & Lectures',
    'content': '''
      The course formats in your degree program may differ from those in other fields. In lectures (Vorlesungen), a lecturer 
      typically presents material to a large audience. Working groups (Arbeitsgemeinschaften), exercises (Übungen), tutorials 
      (Tutorien), and seminars (Seminare) usually have smaller groups and focus on learning academic methods in your discipline. 
      Tutorials are often led by experienced students to help ease the transition from school to university. Which coursework 
      you must complete depends on your examination regulations. If you want to report issues with teaching or digital courses, 
      you can use the AStA reporting tool: 
      <a href="https://asta-bochum.de/melder-fuer-probleme-mit-digitaler-lehre/">
      https://asta-bochum.de/melder-fuer-probleme-mit-digitaler-lehre/</a>
    ''',
  },
  {
    'title': 'Coursework & Exams',
    'content': '''
      You can check your subject's module handbook, the course catalog, or eCampus to see which coursework and exams are 
      required for a course. There are both graded and ungraded courses. Most assessments consist of written exams, 
      presentations, and/or term papers.
    ''',
  },
  {
    'title': 'Credit Points',
    'content': '''
      Credit Points (CP) are awarded for every completed academic assessment. You need a certain number of CPs to finish 
      modules and ultimately register for your final exams. One CP corresponds to a workload of 30 hours, including class time 
      as well as preparation and review. Check your examination regulations to see how many CPs a course awards.
    ''',
  },
  {
    'title': 'eCampus',
    'content': '''
      eCampus is the central administration portal for students. After logging in, you can access your semester ticket or 
      view your semester contribution fee. More information can be found at 
      <a href="https://www.it-services.ruhr-uni-bochum.de/services/ecampus.html.de">
      https://www.it-services.ruhr-uni-bochum.de/services/ecampus.html.de</a>
    ''',
  },
  {
    'title': 'ECTS',
    'content': '''
      The European Credit Transfer and Accumulation System (ECTS) allows credits earned at one higher education institution 
      to be recognized toward a degree at another institution. ECTS credits represent learning based on defined learning 
      outcomes and their associated workload. They help students moving between countries have their academic qualifications 
      and study periods recognized abroad. More info: 
      <a href="https://education.ec.europa.eu/education-levels/higher-education/inclusive-and-connected-higher-education/european-credit-transfer-and-accumulation-system">
      European Commission – ECTS</a>
    ''',
  },
  {
    'title': 'Examination Regulations',
    'content': '''
      Your program's examination regulations (Prüfungsordnung) list all assessments you must complete to graduate. They also 
      specify whether and how many times you can retake or postpone a failed exam. Reviewing your examination regulations 
      early is strongly recommended for planning your studies and graduation!
    ''',
  },
  {
    'title': 'Housing',
    'content': '''
      For students looking for a new place to live, AKAFÖ operates 21 student residences located close to RUB, offering 
      apartments, single rooms on shared floors, and shared flats (WGs). There are also privately run dormitories. Outside 
      of dorms, Bochum's housing market is generally more affordable than in many other university cities, making it easier 
      to find a flat or shared apartment nearby. You can find helpful resources at 
      <a href="https://akafoe.de/wohnen">https://akafoe.de/wohnen</a> and 
      <a href="https://asta-bochum.de/wohnungsboerse/">https://asta-bochum.de/wohnungsboerse</a>.
    ''',
  },
  {
    'title': 'Inclusion',
    'content': '''
      By inclusion, we mean the participation of all people in society, with particular focus on supporting groups facing 
      barriers due to health impairments or disabilities. At RUB, we strive to make educational opportunities equal for 
      everyone. Your first points of contact are our "Autonomous Department for Students with Disabilities and Impairments" 
      and AKAFÖ's BZI. You can also reach out to the "Inclusive University" project with feedback, praise, or suggestions 
      (e.g. via email at <a href="mailto:inklusion@rub.de">inklusion@rub.de</a>). Further information is available at 
      <a href="https://uni.ruhr-uni-bochum.de/de/inklusion">https://uni.ruhr-uni-bochum.de/de/inklusion</a>, and the Central 
      Student Advisory Service (ZSB) can also offer initial guidance.
    ''',
  },
  {
    'title': 'Lab Practicals',
    'content': '''
      Completing lab practicals (Labor-Praktika) is especially common in natural sciences, engineering, and medicine programs. 
      Introductory sessions and safety briefings are provided, and additional requirements may apply. Check your department's 
      or chair's website for details.
    ''',
  },
  {
    'title': 'Libraries',
    'content': '''
      RUB's library system consists of the central University Library (UB) and specialized departmental libraries across 
      campus. They provide spaces for studying, researching papers, and preparing for exams. Each library has its own 
      borrowing rules and opening hours. The UB is open Mon–Fri from 8:00 to 23:00 and Sat–Sun from 10:00 to 19:00, offering 
      many workspaces with and without PCs. Lockers require a €2 coin, or you can pick up a free AStA locker token from the 
      AStA Service Office. A list of all departmental libraries and further details can be found at 
      <a href="https://www.ub.rub.de">https://www.ub.rub.de</a>.
    ''',
  },
  {
    'title': 'Mandatory Attendance',
    'content': '''
      General mandatory attendance at NRW universities was abolished in October 2014 under the NRW Higher Education Future 
      Act. In principle, coursework credit cannot depend solely on attendance. Exceptions apply mainly to excursions, 
      language courses, lab practicals, practical exercises, and comparable formats. If mandatory attendance is demanded 
      in one of your courses despite this prohibition, you can report it here: 
      <a href="https://asta-bochum.de/anwesenheitspflicht">https://asta-bochum.de/anwesenheitspflicht</a>
    ''',
  },
  {
    'title': 'Optionalbereich (Elective Studies)',
    'content': '''
      In addition to courses in your main bachelor's subject, you must take a certain number of interdisciplinary courses in 
      the Optionalbereich. You can choose largely according to your interests from humanities, social sciences, natural 
      sciences, foreign languages, presentation and communication skills, IT, and teaching-related modules. More info: 
      <a href="https://rub.de/optionalbereich/">https://rub.de/optionalbereich/</a>
    ''',
  },
  {
    'title': 'Registrar\'s Office (Studierendensekretariat)',
    'content': '''
      The Registrar's Office (SSC building, level 0, room 229) and the Infopoints across campus are your main contacts for 
      administrative questions about organizing your studies. For locations and more information, visit 
      <a href="https://rub.de/campusservice/standorte">Locations</a> and 
      <a href="https://rub.de/studierendensekretariat">Studierendensekretariat</a>.
    ''',
  },
  {
    'title': 'Room of Silence (Raum der Stille)',
    'content': '''
      The "Room of Silence" offers a space for interfaith spiritual needs and individual prayer, as well as for people who 
      seek quiet for non-religious reasons to support their health and well-being. It fosters an atmosphere of mutual 
      respect and appreciation for diversity. The room is located in the Mensa building on the Rote Beete level.
    ''',
  },
  {
    'title': 'RUB Central Emergency Number',
    'content': '''
      Ruhr-Universität Bochum has a central control center (Leitwarte) staffed 24 hours a day. In an emergency, it alerts 
      the fire brigade, emergency medical services, police, and relevant university personnel. Save the emergency number 
      in your phone: <a href="tel:+492343223333">0234 3223333</a>
    ''',
  },
  {
    'title': 'Semester Ticket',
    'content': '''
      The Deutschland-Semesterticket is valid nationwide for local and regional public transport (buses, trams, subways, 
      S-Bahn, regional trains RB and RE in 2nd class). Taking bicycles or additional passengers is not included.
      Long-distance trains (IC/EC, ICE) may generally not be used unless specifically opened due to major delays of regional trains.
      The ticket is valid from April 1 to September 30 (summer semester) and October 1 to March 31 (winter semester)—make 
      sure to re-register in time to extend it.

      Your ticket is only valid together with an official photo ID (national ID card or passport). Due to nationwide fare 
      regulations, it is only valid in digital form (downloaded in your phone wallet or opened online in the RIDE Ticketing Campus Portal).

      When carrying the ticket on a digital device (smartphone, tablet, laptop):
      Your device must be charged and fully functional, and key details (name, date of birth, QR code) must be clearly readable.
      If you forget your ticket during an inspection, it does not count as fare evasion—you can present your valid ticket 
      later (usually within 7 days) and pay a small administrative fee (typically €4–€8 depending on the transit operator).

      For taking a bicycle, an add-on ticket must be booked separately (e.g. a 24h bike ticket or NRWupgrade Fahrrad).

      <a href="https://asta-bochum.de/informationen-zum-deutschland-semesterticket-ab-dem-sommersemester-2024/">More Info</a>

      <a href="https://abo.ride-ticketing.de/app/login?partnerId=61b1cbf4604e623aef325ef0e4226cea">Booking / Info</a>
    ''',
  },
  {
    'title': 'Social Contribution (Semester Fee)',
    'content': '''
      The social contribution (Sozialbeitrag) is a mandatory fee paid by every student each semester. 
      In Summer Semester 2024, the total amount is €325: €125 for AKAFÖ (which operates the Mensa and student housing), 
      €176.40 (regular) for the semester ticket, and €23.60 for the student body of RUB (AStA).
    ''',
  },
  {
    'title': 'TeamSpeak',
    'content': '''
      The AStA TeamSpeak server (TS³) offers a direct way for students to get in touch with the AStA. Simply connect using "AStARUB".
    ''',
  },
  {
    'title': 'UNIC',
    'content': '''
      Ruhr-Universität Bochum is part of the international university alliance UNIC – "European University of Post-Industrial 
      Cities". This alliance of eight universities promotes student mobility and social inclusion, strengthening cooperation 
      in teaching, research, and knowledge transfer across a shared European campus. Alongside RUB, UNIC includes universities 
      in Bilbao, Cork, Istanbul, Liège, Oulu, Rotterdam, and Zagreb.
    ''',
  },
  {
    'title': 'Zoom',
    'content': '''
      Zoom is one option for attending courses virtually. Check with your faculty to see which platforms your lecturers prefer. 
      Information on joining and hosting Zoom video conferences is available at 
      <a href="https://it-services.ruhr-uni-bochum.de/bk/zoom.html.de">
      https://it-services.ruhr-uni-bochum.de/bk/zoom.html.de</a>.
    ''',
  },
];
