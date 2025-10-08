import 'package:flutter_application_1api/core/localization/language_setting.dart';

class TranslationManager {
  final Map<String, Map<SupportedLanguage, String>> _translations = {
    'none': {
      SupportedLanguage.english: 'None',
      SupportedLanguage.turkish: 'Hiçbiri',
      SupportedLanguage.german: 'Keine',
    },
    'my_library': {
      SupportedLanguage.english: 'My Story World',
      SupportedLanguage.turkish: 'Benim Hikaye Dünyam',
      SupportedLanguage.german: 'Meine Geschichtenwelt',
    },
    'memory_wall': {
      SupportedLanguage.english: 'My Story Journey',
      SupportedLanguage.turkish: 'Hikaye Yolculuğum',
      SupportedLanguage.german: 'Meine Geschichtenreise',
    },
    'where_every_story_becomes_a_memory': {
      SupportedLanguage.english: 'Where Every Story Belongs to You',
      SupportedLanguage.turkish: 'Her Hikaye Size Özel',
      SupportedLanguage.german: 'Wo jede Geschichte dir gehört',
    },
    'no_recent_stories': {
      SupportedLanguage.english: 'Your Story World is Waiting',
      SupportedLanguage.turkish: 'Hikaye Dünyan Seni Bekliyor',
      SupportedLanguage.german: 'Deine Geschichtenwelt wartet auf dich',
    },
    'years': {
      SupportedLanguage.english: 'years',
      SupportedLanguage.turkish: 'yaş',
      SupportedLanguage.german: 'Jahre',
    },
    'character_information': {
      SupportedLanguage.english: 'Character Information',
      SupportedLanguage.turkish: 'Karakter Bilgileri',
      SupportedLanguage.german: 'Charakterinformationen',
    },
    'character_details': {
      SupportedLanguage.english: 'Character Details',
      SupportedLanguage.turkish: 'Karakter Detayları',
      SupportedLanguage.german: 'Charakterdetails',
    },
    'story_information': {
      SupportedLanguage.english: 'Story Information',
      SupportedLanguage.turkish: 'Hikaye Bilgileri',
      SupportedLanguage.german: 'Geschichteninformationen',
    },
  'enter_character_name': {
    SupportedLanguage.english: 'Enter Character Name',
    SupportedLanguage.turkish: 'Ana Karakterinizin İsmi',
    SupportedLanguage.german: 'Name der Hauptfigur eingeben',
  },
  'enter_your_character_name': {
    SupportedLanguage.english: 'Enter Your Character Name',
    SupportedLanguage.turkish: 'Ana Karakterinizin İsmi',
    SupportedLanguage.german: 'Gib den Namen deiner Hauptfigur ein',
  },
    'age': {
      SupportedLanguage.english: 'Age',
      SupportedLanguage.turkish: 'Yaş',
      SupportedLanguage.german: 'Alter',
    },
    'gender': {
      SupportedLanguage.english: 'Gender',
      SupportedLanguage.turkish: 'Cinsiyet',
      SupportedLanguage.german: 'Geschlecht',
    },
    'skin_tone': {
      SupportedLanguage.english: 'Skin Tone',
      SupportedLanguage.turkish: 'Ten Rengi',
      SupportedLanguage.german: 'Hautfarbe',
    },
    'body_type': {
      SupportedLanguage.english: 'Body Type',
      SupportedLanguage.turkish: 'Vücut Tipi',
      SupportedLanguage.german: 'Körpertyp',
    },
    'hair_style': {
      SupportedLanguage.english: 'Hair Style',
      SupportedLanguage.turkish: 'Saç Stili',
      SupportedLanguage.german: 'Frisur',
    },
    'hair_color': {
      SupportedLanguage.english: 'Hair Color',
      SupportedLanguage.turkish: 'Saç Rengi',
      SupportedLanguage.german: 'Haarfarbe',
    },
    'eye_color': {
      SupportedLanguage.english: 'Eye Color',
      SupportedLanguage.turkish: 'Göz Rengi',
      SupportedLanguage.german: 'Augenfarbe',
    },
    'unique_traits': {
      SupportedLanguage.english: 'Unique Traits',
      SupportedLanguage.turkish: 'Benzersiz Özellikler',
      SupportedLanguage.german: 'Besondere Merkmale',
    },
    'extra_visual_details': {
      SupportedLanguage.english: 'Extra Visual Details',
      SupportedLanguage.turkish: 'Ek Görsel Detaylar',
      SupportedLanguage.german: 'Zusätzliche visuelle Details',
    },
    'what_does_your_child_love': {
      SupportedLanguage.english: 'What Does Your Child Love',
      SupportedLanguage.turkish: 'Çocuğunuz Neleri Seviyor?',
      SupportedLanguage.german: 'Was liebt dein Kind?',
    },
    'what_should_the_story_be_about': {
      SupportedLanguage.english: 'What Should the Story Be About',
      SupportedLanguage.turkish: 'Hikaye Ne Hakkında Olmalı?',
      SupportedLanguage.german: 'Worum soll es in der Geschichte gehen?',
    },
    'story_theme': {
      SupportedLanguage.english: 'Story Theme',
      SupportedLanguage.turkish: 'Hikaye Teması',
      SupportedLanguage.german: 'Thema der Geschichte',
    },
    'story_language': {
      SupportedLanguage.english: 'Story Language',
      SupportedLanguage.turkish: 'Hikaye Dili',
      SupportedLanguage.german: 'Sprache der Geschichte',
    },
    'other_please_specify': {
      SupportedLanguage.english: 'Other (Please specify)',
      SupportedLanguage.turkish: 'Diğer (Lütfen belirtin)',
      SupportedLanguage.german: 'Sonstiges (bitte angeben)',
    },
    'please_provide_details_in_story_idea_section': {
      SupportedLanguage.english:
          'Please provide details in "Story Idea" section',
      SupportedLanguage.turkish: '"Hikaye Fikri" bölümüne detayları giriniz',
      SupportedLanguage.german:
          'Bitte gib die Details im Abschnitt „Geschichtsidee“ an',
    },
    'extra_visual_details_example': {
      SupportedLanguage.english:
          'E.g: She wears blue glasses and loves wearing her favorite red hoodie ...',
      SupportedLanguage.turkish:
          'Örn: Mavi gözlük kullanıyor ve en sevdiği kırmızı kapüşonlusunu giymeyi çok seviyor...',
      SupportedLanguage.german:
          'Beispiel: Sie trägt eine blaue Brille und liebt es, ihren roten Lieblingshoodie zu tragen...',
    },
    'what_does_your_child_love_example': {
      SupportedLanguage.english:
          'E.g. She loves painting and building puzzles. Recently, she has been interested with dinosaurs and enjoys learning about them. / He enjoys playing the drums, and has recently discovered a love for ice skating.',
      SupportedLanguage.turkish:
          'Örn: Resim yapmayı ve puzzle yapmayı çok seviyor. Son zamanlarda dinozorlara ilgi duyuyor ve onlar hakkında bilgi edinmeyi seviyor. / Davul çalmaktan keyif alıyor ve son zamanlarda buz patenine merak sardı.',
      SupportedLanguage.german:
          'Beispiel: Sie malt gern und macht gern Puzzles. In letzter Zeit interessiert sie sich für Dinosaurier und lernt gern mehr über sie. / Er spielt gern Schlagzeug und hat kürzlich das Eislaufen für sich entdeckt.',
    },
    'what_should_the_story_be_about_example': {
      SupportedLanguage.english:
          'E.g. I want a story should be around eating healthy, he has been eating a lot of chocolate lately / a story about sharing, since she struggles with letting her siblings play with her toys / a story explaining racism in a way a child can understand / a story breaking gender norms, like a boy loving playing with dolls or a girl playing with trucks.',
      SupportedLanguage.turkish:
          'Örn: Sağlıklı beslenme üzerine bir hikaye istiyorum çünkü son zamanlarda çok fazla çikolata yemeye başladı / Oyuncaklarını kardeşleriyle paylaşmakta zorlandığı için paylaşmayı anlatan bir hikaye / Irkçılığı bir çocuğun anlayabileceği şekilde anlatan bir hikaye / Toplumsal cinsiyet kalıplarını yıkan bir hikaye; örneğin bebeklerle oynamayı seven bir erkek çocuk ya da kamyonlarla oynamayı seven bir kız.',
      SupportedLanguage.german:
          'Beispiel: Ich wünsche mir eine Geschichte über gesunde Ernährung, weil er in letzter Zeit viel Schokolade isst / Eine Geschichte über das Teilen, weil sie Schwierigkeiten hat, ihre Spielsachen mit den Geschwistern zu teilen / Eine Geschichte, die Rassismus kindgerecht erklärt / Eine Geschichte, die Geschlechterklischees hinterfragt – zum Beispiel ein Junge, der gerne mit Puppen spielt, oder ein Mädchen, das gerne mit Lastwagen spielt.',
    },
    'adventure': {
      SupportedLanguage.english: 'Adventure',
      SupportedLanguage.turkish: 'Macera',
      SupportedLanguage.german: 'Abenteuer',
    },
    'animal_stories': {
      SupportedLanguage.english: 'Animal',
      SupportedLanguage.turkish: 'Hayvan',
      SupportedLanguage.german: 'Tier',
    },
    'comedy': {
      SupportedLanguage.english: 'Comedy',
      SupportedLanguage.turkish: 'Komedi',
      SupportedLanguage.german: 'Komödie',
    },
    'educational': {
      SupportedLanguage.english: 'Educational',
      SupportedLanguage.turkish: 'Eğitim',
      SupportedLanguage.german: 'Bildung',
    },
    'friendship_stories': {
      SupportedLanguage.english: 'Friendship',
      SupportedLanguage.turkish: 'Arkadaşlık',
      SupportedLanguage.german: 'Freundschaft',
    },
    'inspirational': {
      SupportedLanguage.english: 'Inspirational',
      SupportedLanguage.turkish: 'İnspirasyon',
      SupportedLanguage.german: 'Einflussreich',
    },
    'science_fiction': {
      SupportedLanguage.english: 'Science Fiction',
      SupportedLanguage.turkish: 'Bilimkurgu',
      SupportedLanguage.german: 'Wissenschaftsfiction',
    },
    'space_exploration': {
      SupportedLanguage.english: 'Space Exploration',
      SupportedLanguage.turkish: 'Uzay Keşifleri',
      SupportedLanguage.german: 'Raumfahrt',
    },
    'sports_stories': {
      SupportedLanguage.english: 'Sports',
      SupportedLanguage.turkish: 'Spor',
      SupportedLanguage.german: 'Sport',
    },
    'take_quiz': {
      SupportedLanguage.english: 'Take Quiz!',
      SupportedLanguage.turkish: 'Test Yapın!',
      SupportedLanguage.german: 'Quiz nehmen!',
    },
    'question': {
      SupportedLanguage.english: 'Question',
      SupportedLanguage.turkish: 'Soru',
      SupportedLanguage.german: 'Frage',
    },

    'slim': {
      SupportedLanguage.english: 'Slim',
      SupportedLanguage.turkish: 'Zayıf',
      SupportedLanguage.german: 'Dünn',
    },
    'average_build': {
      SupportedLanguage.english: 'Average Build',
      SupportedLanguage.turkish: 'Ortalama Beden',
      SupportedLanguage.german: 'Mittel',
    },
    'chubby': {
      SupportedLanguage.english: 'Chubby',
      SupportedLanguage.turkish: 'Tombul',
      SupportedLanguage.german: 'Fettig',
    },
    'athletic': {
      SupportedLanguage.english: 'Athletic',
      SupportedLanguage.turkish: 'Atletik',
      SupportedLanguage.german: 'Sportlich',
    },
    'small': {
      SupportedLanguage.english: 'Small',
      SupportedLanguage.turkish: 'Küçük',
      SupportedLanguage.german: 'Klein',
    },
    'other': {
      SupportedLanguage.english: 'Other',
      SupportedLanguage.turkish: 'Diğer',
      SupportedLanguage.german: 'Sonstiges',
    },
    'prosthetics_and_adaptive_devices': {
      SupportedLanguage.english: 'Users of prosthetics and adaptive devices like wheelchairs',
      SupportedLanguage.turkish: 'Protez veya tekerlekli sandalye gibi yardımcı cihaz kullananlar',
      SupportedLanguage.german: 'Personen mit Prothesen oder Mobilitätshilfen wie Rollstühlen',
    },
    'adhd': {
      SupportedLanguage.english: 'ADHD',
      SupportedLanguage.turkish: 'ADHD (Dikkat Eksikliği ve Hiperaktivite Bozukluğu)',
      SupportedLanguage.german: 'ADHS (Aufmerksamkeitsdefizit-/Hyperaktivitätsstörung)',
    },
    'autism': {
      SupportedLanguage.english: 'Autism Spectrum Disorder',
      SupportedLanguage.turkish: 'Otizm Spektrum Bozukluğu',
      SupportedLanguage.german: 'Autismus-Spektrum-Störung',
    },
    'down_syndrome': {
      SupportedLanguage.english: 'Down Syndrome',
      SupportedLanguage.turkish: 'Down Sendromu',
      SupportedLanguage.german: 'Down-Syndrom',
    },
    'speech_delay': {
      SupportedLanguage.english: 'Speech Delay',
      SupportedLanguage.turkish: 'Konuşma Gecikmesi',
      SupportedLanguage.german: 'Sprachentwicklungsverzögerung',
    },
    'cultural_religious_practices': {
      SupportedLanguage.english: 'Cultural or Religious Practices (e.g. dress codes, dietary restrictions)',
      SupportedLanguage.turkish: 'Kültürel veya Dini Uygulamalar (örn. kıyafet kuralları, beslenme tercihleri)',
      SupportedLanguage.german: 'Kulturelle oder religiöse Praktiken (z. B. Kleidungsvorschriften, Ernährung)',
    },
    'lgbtq_parents': {
      SupportedLanguage.english: 'LGBTQ+ Parents',
      SupportedLanguage.turkish: 'LGBTQ+ Ebeveynler',
      SupportedLanguage.german: 'LGBTQ+-Eltern',
    },
    
  };
  String translate(String key) {
    final language = LanguageSettings().currentLanguage;
    return _translations[key]?[language] ?? key;
  }
}
