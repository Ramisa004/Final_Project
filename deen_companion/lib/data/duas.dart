import '../models/dua_model.dart';

final List<Dua> dailyDuas = [
  // 🌅 Morning Dhikr (Deep)
  Dua(
    title: 'Comprehensive Morning Dhikr',
    category: 'morning',
    arabic: '''
اَصْبَحْنَا وَاَصْبَحَ الْمُلْكُ لِلّٰهِ، وَالْحَمْدُ لِلّٰهِ،
لَا إِلٰهَ إِلَّا اللّٰهُ وَحْدَهُ لَا شَرِيْكَ لَهُ،
لَهُ الْمُلْكُ وَلَهُ الْحَمْدُ وَهُوَ عَلٰى كُلِّ شَيْءٍ قَدِيْرٌ
''',
    translation:
        'We have entered the morning and the whole kingdom belongs to Allah. All praise is for Allah. There is no deity except Allah alone, without partner. To Him belongs the dominion and praise, and He has power over all things.',
    transliteration:
        'Asbahna wa asbahal mulku lillah, walhamdu lillah...',
  ),

  // 🌆 Evening Dhikr (Deep)
  Dua(
    title: 'Comprehensive Evening Dhikr',
    category: 'evening',
    arabic: '''
اَمْسَيْنَا وَاَمْسَى الْمُلْكُ لِلّٰهِ، وَالْحَمْدُ لِلّٰهِ،
لَا إِلٰهَ إِلَّا اللّٰهُ وَحْدَهُ لَا شَرِيْكَ لَهُ
''',
    translation:
        'We have entered the evening and the whole kingdom belongs to Allah. All praise is for Allah. There is no deity except Allah alone, without partner.',
    transliteration:
        'Amsayna wa amsal mulku lillah...',
  ),

  // 🚶 Leaving Home (Protection Duʿā)
  Dua(
    title: 'Protection When Leaving Home',
    category: 'anytime',
    arabic: '''
اَللّٰهُمَّ إِنِّي أَعُوذُ بِكَ أَنْ أَضِلَّ أَوْ أُضَلَّ،
أَوْ أَزِلَّ أَوْ أُزَلَّ،
أَوْ أَظْلِمَ أَوْ أُظْلَمَ،
أَوْ أَجْهَلَ أَوْ يُجْهَلَ عَلَيَّ
''',
    translation:
        'O Allah, I seek refuge in You from going astray or leading others astray, from slipping or being made to slip, from wronging or being wronged, and from behaving ignorantly or being treated ignorantly.',
    transliteration:
        'Allahumma inni a‘udhu bika an adilla aw udalla...',
  ),

  // 😔 Anxiety, Depression & Overthinking
  Dua(
    title: 'Relief from Anxiety & Depression',
    category: 'anytime',
    arabic: '''
اَللّٰهُمَّ إِنِّي عَبْدُكَ،
ابْنُ عَبْدِكَ،
ابْنُ أَمَتِكَ،
نَاصِيَتِي بِيَدِكَ،
مَاضٍ فِيَّ حُكْمُكَ،
عَدْلٌ فِيَّ قَضَاؤُكَ
''',
    translation:
        'O Allah, I am Your servant, son of Your servant, son of Your maidservant. My forelock is in Your hand. Your command over me is forever executed and Your decree over me is just.',
    transliteration:
        'Allahumma inni abduka ibnu abdika ibnu amatika...',
  ),

  // 🕊️ Duʿā for Inner Peace
  Dua(
    title: 'Duʿā for Peace of the Heart',
    category: 'anytime',
    arabic: '''
اَللّٰهُمَّ اجْعَلِ الْقُرْآنَ رَبِيْعَ قَلْبِي،
وَنُوْرَ صَدْرِي،
وَجَلَاءَ حُزْنِي،
وَذَهَابَ هَمِّي
''',
    translation:
        'O Allah, make the Qur’an the spring of my heart, the light of my chest, the remover of my sadness and the reliever of my distress.',
    transliteration:
        'Allahumma-j‘alil Qur’ana rabi‘a qalbi...',
  ),

  // 🕌 After Adhan
  Dua(
    title: 'Duʿā After Adhan',
    category: 'anytime',
    arabic: '''
اَللّٰهُمَّ رَبَّ هٰذِهِ الدَّعْوَةِ التَّامَّةِ،
وَالصَّلَاةِ الْقَائِمَةِ،
آتِ مُحَمَّدًا الْوَسِيلَةَ وَالْفَضِيلَةَ،
وَابْعَثْهُ مَقَامًا مَحْمُودًا
''',
    translation:
        'O Allah, Lord of this perfect call and established prayer, grant Muhammad the station of intercession and excellence, and raise him to the praised station You have promised.',
    transliteration:
        'Allahumma rabba hadhihid-da‘watit-tammah...',
  ),

  // 🤲 Absolute Dependence
  Dua(
    title: 'Duʿā of Absolute Dependence',
    category: 'anytime',
    arabic: 'لَا حَوْلَ وَلَا قُوَّةَ إِلَّا بِاللّٰهِ',
    translation:
        'There is no power and no strength except with Allah.',
    transliteration:
        'La hawla wa la quwwata illa billah',
  ),

  // 🤲 Greatest Name of Allah
  Dua(
    title: 'Calling Allah by His Greatest Name',
    category: 'anytime',
    arabic: 'يَا ذَا الْجَلَالِ وَالْإِكْرَامِ',
    translation:
        'O Possessor of Majesty and Honor.',
    transliteration:
        'Ya Dhal-Jalali wal-Ikram',
  ),

  // 📚 Light of Knowledge
  Dua(
    title: 'Light of Knowledge',
    category: 'anytime',
    arabic: 'اللَّهُمَّ نَوِّرْ قَلْبِي بِالْعِلْمِ',
    translation:
        'O Allah, illuminate my heart with knowledge.',
    transliteration:
        'Allahumma nawwir qalbi bil-‘ilm',
  ),

  // 🧎 Forgiveness & Repentance
  Dua(
    title: 'Forgiveness & Mercy',
    category: 'anytime',
    arabic: 'رَبِّ اغْفِرْ وَارْحَمْ وَأَنْتَ خَيْرُ الرَّاحِمِينَ',
    translation:
        'My Lord, forgive and have mercy, and You are the best of the merciful.',
    transliteration:
        'Rabbi ighfir warham wa anta khayrur-raahimeen',
  ),

  // 💪 Patience & Strength
  Dua(
    title: 'Patience & Strength',
    category: 'anytime',
    arabic: 'رَبَّنَا أَفْرِغْ عَلَيْنَا صَبْرًا وَثَبِّتْ أَقْدَامَنَا',
    translation:
        'Our Lord, pour upon us patience and plant firmly our feet.',
    transliteration:
        'Rabbana afrigh ‘alayna sabran wa thabbit aqdamana',
  ),
];
