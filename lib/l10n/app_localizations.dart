import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

class AppLocalizations {
  final Locale locale;
  AppLocalizations(this.locale);
  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate = _AppLocalizationsDelegate();
  static const localizationsDelegates = [
    GlobalMaterialLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    delegate,
  ];
  static const supportedLocales = [
    Locale('ru'),
    Locale('en'),
    Locale('kk'),
  ];

  static const Map<String, Map<String, String>> _localizedValues = {
    'en': {
      "background_title": "Education and my path into IT",
      "background_story": "I am ethnically Kazakh and a citizen of Uzbekistan. I graduated from school in Uzbekistan with a gold medal. From 2021 to 2025, I studied at S. Seifullin Kazakh Agrotechnical Research University in Astana. I earned a Bachelor degree in Information and Communication Technologies, educational program 6B06115, Digital agricultural systems and complexes (B057, Information technology). My diploma was issued on 30 June 2025. During university, I studied on exchange at the International Information Technology University (IITU) in Almaty and started working at AVR Group. My professional experience was gained in Kazakhstan. My graduation project was Development of a mobile application for preparing agricultural products for sale, graded A− (3.67), Excellent. The application has not yet been published on the App Store.",
      "streamlab_title": "StreamLab Mobile · client project",
      "streamlab_story": "I developed the entire mobile application for a client company in Almaty. The AMANBAY TECH account was used for publishing because the client did not have its own App Store account. The client is a separate company, unrelated to SHAHTECH.",
      "dana_story": "DanaAI is a project at SHAHTECH, my current employer.",
      "akim_story": "Akim AI is a project at SHAHTECH. A Flutter mobile version is planned.",

      'it_specialist': 'IT specialist',
      'headline_title': 'My Personal Portfolio',
      'subtitle_flutter': 'Flutter ',
      'subtitle_developer': 'Developer ',
      'download_cv': 'Download CV',
      'nav_home': 'Home',
      'nav_about': 'About us',
      'nav_projects': 'Projects',
      'description':
          'Flutter developer from Astana. I build commercial apps on Flutter + Firebase. Full cycle: analysis, design, development, publishing.',
      'contact': 'Contact',
      'email': 'Email',
      'github': 'GitHub',
      'skills': 'Skills',
      'latest': 'Latest',
      'read_more': 'Read More >>',
      'check_github': 'Check on Github',
      'knowledge_title': 'Knowledge',
      'knowledge_1': 'Flutter, Dart, Firebase',
      'knowledge_2': 'Android, iOS, Responsive UI',
      'knowledge_3': 'Git, GitHub, CI/CD',
      'knowledge_4': 'SQL, MySQL, PostgreSQL',
      'knowledge_5': 'Kazakh, Russian, English',
      'knowledge_6': 'Builds and publishing to Play Market & App Store',
      'experience_title': 'Experience',
      'experience_role': 'Flutter Developer',
      'exp_p1': 'Develop commercial mobile applications on Flutter.',
      'exp_p2': 'Design architecture, write clean and maintainable code.',
      'exp_p3': 'Integrate Firebase (Auth, Firestore, Storage), REST API.',
      'exp_p4': 'Configure builds, publish to Play Market and App Store.',
      'exp_p5': 'Optimize performance, test and fix bugs.',
      'skill_flutter': 'Flutter',
      'skill_dart': 'Dart',
      'skill_firebase': 'Firebase',
      'skill_sqlite': 'Sqlite',
      'skill_responsive': 'Responsive Design',
      'skill_clean_arch': 'Clean Architecture',
      'skill_bloc': 'Bloc',
      'skill_getx': 'Getx',
      'project_1_name': 'Fintracker (commercial app)',
      'project_1_desc':
          'You can photograph receipts, record voice comments, and log income and expenses in a couple of taps. Helps organize company finances and keep the budget under control at all times.',
      'project_2_name': 'Juie Mobile (commercial app)',
      'project_2_desc':
          'Juie Mobile is the mobile version of the Juie POS terminal: sell products, add items, close shifts, accept payments — all built in.',
      'project_3_name': 'Juie Sales (commercial app)',
      'project_3_desc':
          'Juie Sales for agents: sell products easily, access training, view balance and sales history, and more.',
    },
    'ru': {
      "background_title": "Образование и путь в IT",
      "background_story": "Я казах, гражданин Узбекистана. Окончил школу в Узбекистане с золотой медалью. В 2021–2025 годах учился в Казахском агротехническом исследовательском университете имени С. Сейфуллина в Астане. Получил степень бакалавра в области информационно-коммуникационных технологий по программе 6B06115 «Цифровые агросистемы и комплексы» (B057 «Информационные технологии»). Диплом выдан 30 июня 2025 года. Во время учёбы участвовал в программе обмена в Международном университете информационных технологий (МУИТ / IITU) в Алматы и начал работать в AVR Group. Мой профессиональный опыт сформирован в Казахстане. Тема дипломного проекта — «Разработка мобильного приложения для подготовки сельскохозяйственной продукции к продаже». Оценка — A− (3,67), «Отлично». Приложение пока не опубликовано в App Store.",
      "streamlab_title": "StreamLab Mobile · заказная разработка",
      "streamlab_story": "Полностью разработал мобильное приложение для компании-заказчика из Алматы. Для публикации использовался аккаунт AMANBAY TECH, поскольку у заказчика не было собственного аккаунта App Store. Заказчик — отдельная компания, не SHAHTECH.",
      "dana_story": "DanaAI — проект в SHAHTECH, моём текущем месте работы.",
      "akim_story": "Akim AI — проект в SHAHTECH. Мобильная версия на Flutter запланирована.",

      'it_specialist': 'IT-специалист',
      'headline_title': 'Моё персональное портфолио',
      'subtitle_flutter': 'Flutter ',
      'subtitle_developer': 'Разработчик ',
      'download_cv': 'Скачать резюме',
      'nav_home': 'Главная',
      'nav_about': 'Обо мне',
      'nav_projects': 'Проекты',
      'description':
          'Flutter‑разработчик из Астаны. Делаю коммерческие приложения на Flutter + Firebase. Полный цикл: анализ, дизайн, разработка, публикация.',
      'contact': 'Контакт',
      'email': 'Email',
      'github': 'Github',
      'skills': 'Навыки',
      'latest': 'Последние',
      'read_more': 'Подробнее >>',
      'check_github': 'Смотреть на GitHub',
      'knowledge_title': 'Знания',
      'knowledge_1': 'Flutter, Dart, Firebase',
      'knowledge_2': 'Android, iOS, адаптивные интерфейсы',
      'knowledge_3': 'Git, GitHub, CI/CD',
      'knowledge_4': 'SQL, MySQL, PostgreSQL',
      'knowledge_5': 'Казахский, Русский, Английский',
      'knowledge_6': 'Сборки и публикации в Play Market и App Store',
      'experience_title': 'Опыт',
      'experience_role': 'Flutter‑разработчик',
      'exp_p1': 'Разработка коммерческих мобильных приложений на Flutter.',
      'exp_p2': 'Проектирование архитектуры, чистый и поддерживаемый код.',
      'exp_p3': 'Интеграция Firebase (Auth, Firestore, Storage), REST API.',
      'exp_p4': 'Сборки и публикация в Play Market и App Store.',
      'exp_p5': 'Оптимизация, тестирование, исправление багов.',
      'skill_flutter': 'Flutter',
      'skill_dart': 'Dart',
      'skill_firebase': 'Firebase',
      'skill_sqlite': 'Sqlite',
      'skill_responsive': 'Адаптивный дизайн',
      'skill_clean_arch': 'Чистая архитектура',
      'skill_bloc': 'Bloc',
      'skill_getx': 'Getx',
      'project_1_name': 'Fintracker (коммерческое приложение)',
      'project_1_desc':
          'Можно фотографировать чеки, записывать голосовые комментарии и фиксировать доходы и расходы в пару кликов. Помогает навести порядок в финансах компании и всегда держать бюджет под контролем.',
      'project_2_name': 'Juie Mobile (коммерческое приложение)',
      'project_2_desc':
          'Juie Mobile — мобильная версия POS‑терминала Juie: продажа товаров, добавление, закрытие смены, приём оплат — всё внутри.',
      'project_3_name': 'Juie Sales (коммерческое приложение)',
      'project_3_desc':
          'Juie Sales — приложение для агентов: продавать товары, доступ к обучению, видеть баланс и историю продаж и т.д.',
    },
    'kk': {
      "background_title": "Білім және IT саласындағы жолым",
      "background_story": "Ұлтым қазақ, Өзбекстан азаматымын. Өзбекстанда мектепті алтын медальмен бітірдім. 2021–2025 жылдары Астанадағы С. Сейфуллин атындағы Қазақ агротехникалық зерттеу университетінде оқыдым. 6B06115 «Цифрлық агрожүйелер мен кешендер» бағдарламасы бойынша ақпараттық-коммуникациялық технологиялар саласының бакалавры дәрежесін алдым (B057 «Ақпараттық технологиялар»). Диплом 2025 жылғы 30 маусымда берілді. Оқу кезінде Алматыдағы Халықаралық ақпараттық технологиялар университетінде (ХАТУ / IITU) алмасу бағдарламасына қатысып, AVR Group компаниясында жұмыс істей бастадым. Кәсіби тәжірибем Қазақстанда қалыптасты. Дипломдық жобамның тақырыбы — ауыл шаруашылығы өнімдерін сатуға дайындауға арналған мобильді қосымша әзірлеу. Бағасы — A− (3,67), «Өте жақсы». Қосымша әзірге App Store дүкенінде жарияланбаған.",
      "streamlab_title": "StreamLab Mobile · тапсырыстық жоба",
      "streamlab_story": "Алматыдағы тапсырыс беруші компания үшін мобильді қосымшаны толық әзірледім. Тапсырыс берушінің App Store аккаунты болмағандықтан, жариялау үшін AMANBAY TECH аккаунты пайдаланылды. Тапсырыс беруші — SHAHTECH-пен байланысты емес бөлек компания.",
      "dana_story": "DanaAI — қазіргі жұмыс орным SHAHTECH компаниясындағы жоба.",
      "akim_story": "Akim AI — SHAHTECH жобасы. Flutter негізіндегі мобильді нұсқасы жоспарланған.",

      'it_specialist': 'IT маманы',
      'headline_title': 'Жеке портфолио',
      'subtitle_flutter': 'Flutter ',
      'subtitle_developer': 'Әзірлеуші ',
      'download_cv': 'Түйіндемені жүктеу',
      'nav_home': 'Басты бет',
      'nav_about': 'Мен туралы',
      'nav_projects': 'Жобалар',
      'description':
          'Астанадан Flutter әзірлеуші. Flutter + Firebase арқылы коммерциялық қосымшалар жасаймын. Толық цикл: талдау, дизайн, әзірлеу, жариялау.',
      'contact': 'Байланыс',
      'email': 'Email',
      'github': 'Github',
      'skills': 'Дағдылар',
      'latest': 'Соңғы',
      'read_more': 'Толығырақ >>',
      'check_github': 'GitHub-та қарау',
      'knowledge_title': 'Білімдер',
      'knowledge_1': 'Flutter, Dart, Firebase',
      'knowledge_2': 'Android, iOS, Адаптивті UI',
      'knowledge_3': 'Git, GitHub, CI/CD',
      'knowledge_4': 'SQL, MySQL, PostgreSQL',
      'knowledge_5': 'Қазақ, Орыс, Ағылшын',
      'knowledge_6': 'Жинақтау және Play Market / App Store-ға жариялау',
      'experience_title': 'Тәжірибе',
      'experience_role': 'Flutter әзірлеуші',
      'exp_p1': 'Flutter арқылы коммерциялық мобильді қосымшалар.',
      'exp_p2': 'Архитектура жобалау, таза және қолдаулы код.',
      'exp_p3': 'Firebase (Auth, Firestore, Storage), REST API интеграциясы.',
      'exp_p4': 'Жинақтау және Play Market/ App Store-ға жариялау.',
      'exp_p5': 'Оптимизация, тестілеу, қателерді түзету.',
      'skill_flutter': 'Flutter',
      'skill_dart': 'Dart',
      'skill_firebase': 'Firebase',
      'skill_sqlite': 'Sqlite',
      'skill_responsive': 'Адаптивті дизайн',
      'skill_clean_arch': 'Таза архитектура',
      'skill_bloc': 'Bloc',
      'skill_getx': 'Getx',
      'project_1_name': 'Fintracker (коммерциялық қосымша)',
      'project_1_desc':
          'Чектерді суретке түсіруге, дауыс комментарийлерін жазуға және кірістер мен шығыстарды бірнеше рет басу арқылы тіркеуге болады. Компания қаржысын реттеуге және бюджетті әрдайым бақылауда ұстауға көмектеседі.',
      'project_2_name': 'Juie Mobile (коммерциялық қосымша)',
      'project_2_desc':
          'Juie Mobile — Juie POS терминалының мобильді нұсқасы: тауар сату, қосу, ауысымды жабу, төлем қабылдау — бәрі бар.',
      'project_3_name': 'Juie Sales (коммерциялық қосымша)',
      'project_3_desc':
          'Juie Sales — агенттерге арналған қосымша: тауар сату, оқытуға қолжетім, баланс пен сатылым тарихын көру және т.б.',
    },
  };

  String t(String key) {
    final lang = locale.languageCode;
    return _localizedValues[lang]?[key] ?? _localizedValues['en']![key]!;
  }
}

class _AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();
  @override
  bool isSupported(Locale locale) => ['en', 'ru', 'kk'].contains(locale.languageCode);
  @override
  Future<AppLocalizations> load(Locale locale) async => AppLocalizations(locale);
  @override
  bool shouldReload(covariant LocalizationsDelegate<AppLocalizations> old) => false;
}
