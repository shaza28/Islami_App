import 'package:islami/models/sura_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class PrefsManager {
  static Future<void> saveSuraIndex(String suraIndex) async {
    SharedPreferences prefes = await SharedPreferences.getInstance();
    List<String> mostRecentSuras =
        prefes.getStringList("most_recent_suras") ?? [];
    if (mostRecentSuras.contains(suraIndex)) {
      mostRecentSuras.remove(suraIndex);
    }
    mostRecentSuras.add(suraIndex);
    prefes.setStringList("most_recent_suras", mostRecentSuras);
  }

  static Future<List<SuraModel>> getMostRecentSuras() async {
    SharedPreferences prefes = await SharedPreferences.getInstance();
    List<String> mostRecentSurasIndex =
        prefes.getStringList("most_recent_suras") ?? [];
    List<SuraModel> mostRecentSuras = [];
    for (int i = 0; i < mostRecentSurasIndex.length; i++) {
      int index = int.parse(mostRecentSurasIndex[i]);
      SuraModel suraModel = SuraModel.suras[index - 1];
      mostRecentSuras.add(suraModel);
    }
    return mostRecentSuras.reversed.toList();
  }
}
