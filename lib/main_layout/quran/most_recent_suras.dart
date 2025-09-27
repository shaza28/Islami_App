import 'package:flutter/material.dart';
import '../../core/prefs_manager/prefs_manager.dart';
import '../../core/resources/theme/app-colors.dart';
import '../../models/sura_model.dart';
import 'most_recent_item.dart';

class MostRecentSuras extends StatefulWidget {
  MostRecentSuras({super.key});


  final GlobalKey<MostRecentSurasState> mostRecentKey = GlobalKey<MostRecentSurasState>();

  @override
  State<MostRecentSuras> createState() => MostRecentSurasState();
}

class MostRecentSurasState extends State<MostRecentSuras> {
  List<SuraModel> mostRecentSuras = [];

  void fetchMostRecent() async {
    mostRecentSuras = await PrefsManager.getMostRecentSuras();
    setState(() {});
  }

  @override
  void initState() {
    super.initState();
    fetchMostRecent();
  }

  @override
  Widget build(BuildContext context) {
    if (mostRecentSuras.isEmpty) return SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Most Recently",
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: AppColors.ofwhite,
          ),
        ),
        const SizedBox(height: 10),
        SizedBox(
          height: 150,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            separatorBuilder: (context, index) => const SizedBox(width: 8),
            itemCount: mostRecentSuras.length,
            itemBuilder: (context, index) => MostRecentItem(
              sura: mostRecentSuras[index],
              mostRecentKey: widget.mostRecentKey,
            ),
          ),
        ),
      ],
    );
  }
}
