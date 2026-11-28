import 'package:logos/core/models/scripture_verse_model.dart';

const List<String> kDefaultBibleTranslations = ['KJV', 'TB', 'ESV', 'NIV'];

const List<String> kDefaultNoteCategories = [
  'Grace',
  'Faith',
  'Prayer',
  'Discipleship',
  'Standalone',
];

const List<String> kDefaultNoteSeries = [
  'The Way of Grace',
  'First Grace',
  'Quiet Trust',
];

const List<String> kDefaultNotePreachers = [
  'Daniel Hart',
  'Sarah Jenkins',
  'Marcus Chen',
];

const List<ScriptureVerseModel> kDefaultScriptureVerses = [
  ScriptureVerseModel(
    book: 'John',
    chapter: 3,
    verse: 16,
    textsByTranslation: {
      'KJV':
          'For God so loved the world, that he gave his only begotten Son, '
          'that whosoever believeth in him should not perish, but have '
          'everlasting life.',
      'TB':
          'Karena begitu besar kasih Allah akan dunia ini, sehingga Ia telah '
          'mengaruniakan Anak-Nya yang tunggal, supaya setiap orang yang '
          'percaya kepada-Nya tidak binasa, melainkan beroleh hidup yang '
          'kekal.',
      'ESV':
          'For God so loved the world, that he gave his only Son, that '
          'whoever believes in him should not perish but have eternal life.',
      'NIV':
          'For God so loved the world that he gave his one and only Son, that '
          'whoever believes in him shall not perish but have eternal life.',
    },
  ),
  ScriptureVerseModel(
    book: 'John',
    chapter: 3,
    verse: 17,
    textsByTranslation: {
      'KJV':
          'For God sent not his Son into the world to condemn the world; but '
          'that the world through him might be saved.',
      'TB':
          'Sebab Allah mengutus Anak-Nya ke dalam dunia bukan untuk '
          'menghakimi dunia, melainkan untuk menyelamatkannya oleh Dia.',
      'ESV':
          'For God did not send his Son into the world to condemn the world, '
          'but in order that the world might be saved through him.',
      'NIV':
          'For God did not send his Son into the world to condemn the world, '
          'but to save the world through him.',
    },
  ),
  ScriptureVerseModel(
    book: 'John',
    chapter: 1,
    verse: 1,
    textsByTranslation: {
      'KJV':
          'In the beginning was the Word, and the Word was with God, and the '
          'Word was God.',
      'TB':
          'Pada mulanya adalah Firman; Firman itu bersama-sama dengan Allah '
          'dan Firman itu adalah Allah.',
      'ESV':
          'In the beginning was the Word, and the Word was with God, and the '
          'Word was God.',
      'NIV':
          'In the beginning was the Word, and the Word was with God, and the '
          'Word was God.',
    },
  ),
  ScriptureVerseModel(
    book: 'Romans',
    chapter: 8,
    verse: 1,
    textsByTranslation: {
      'KJV':
          'There is therefore now no condemnation to them which are in Christ '
          'Jesus, who walk not after the flesh, but after the Spirit.',
      'TB':
          'Demikianlah sekarang tidak ada penghukuman bagi mereka yang ada di '
          'dalam Kristus Yesus.',
      'ESV':
          'There is therefore now no condemnation for those who are in Christ '
          'Jesus.',
      'NIV':
          'Therefore, there is now no condemnation for those who are in '
          'Christ Jesus.',
    },
  ),
  ScriptureVerseModel(
    book: 'Romans',
    chapter: 8,
    verse: 28,
    textsByTranslation: {
      'KJV':
          'And we know that all things work together for good to them that '
          'love God, to them who are the called according to his purpose.',
      'TB':
          'Kita tahu sekarang, bahwa Allah turut bekerja dalam segala sesuatu '
          'untuk mendatangkan kebaikan bagi mereka yang mengasihi Dia, yaitu '
          'bagi mereka yang terpanggil sesuai dengan rencana Allah.',
      'ESV':
          'And we know that for those who love God all things work together '
          'for good, for those who are called according to his purpose.',
      'NIV':
          'And we know that in all things God works for the good of those who '
          'love him, who have been called according to his purpose.',
    },
  ),
  ScriptureVerseModel(
    book: 'Psalms',
    chapter: 23,
    verse: 1,
    textsByTranslation: {
      'KJV': 'The LORD is my shepherd; I shall not want.',
      'TB': 'TUHAN adalah gembalaku, takkan kekurangan aku.',
      'ESV': 'The LORD is my shepherd; I shall not want.',
      'NIV': 'The LORD is my shepherd, I lack nothing.',
    },
  ),
  ScriptureVerseModel(
    book: 'Ephesians',
    chapter: 2,
    verse: 8,
    textsByTranslation: {
      'KJV':
          'For by grace are ye saved through faith; and that not of '
          'yourselves: it is the gift of God:',
      'TB':
          'Sebab karena kasih karunia kamu diselamatkan oleh iman; itu bukan '
          'hasil usahamu, tetapi pemberian Allah,',
      'ESV':
          'For by grace you have been saved through faith. And this is not '
          'your own doing; it is the gift of God,',
      'NIV':
          'For it is by grace you have been saved, through faith—and this is '
          'not from yourselves, it is the gift of God—',
    },
  ),
];
