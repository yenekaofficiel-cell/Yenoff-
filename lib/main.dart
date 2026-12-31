import 'package:flutter/material.dart';

void main() => runApp(const YenOffApp());

class YenOffApp extends StatelessWidget {
const YenOffApp({super.key});

@override
Widget build(BuildContext context) {
return MaterialApp(
debugShowCheckedModeBanner: false,
title: 'YenOff',
theme: ThemeData.dark().copyWith(
scaffoldBackgroundColor: const Color(0xFF06080D),
),
home: const MainShellScreen(),
);
}
}

class MainShellScreen extends StatefulWidget {
const MainShellScreen({super.key});

@override
State<MainShellScreen> createState() => _MainShellScreenState();
}

class _MainShellScreenState extends State<MainShellScreen> {
int _index = 0;

@override
Widget build(BuildContext context) {
final pages = [
const VerticalFeedScreen(),
const SeriesListScreen(),
const ProfileScreen(),
 ];

return Scaffold(
backgroundColor: const Color(0xFF06080D),
body: pages[_index],
bottomNavigationBar: BottomNavigationBar(
currentIndex: _index,
backgroundColor: const Color(0xFF06080D),
selectedItemColor: const Color(0xFF3B82F6),
unselectedItemColor: Colors.white54,
onTap: (i) => setState(() => _index = i),
items: const [
BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Accueil'),
BottomNavigationBarItem(icon: Icon(Icons.video_library), label: 'Séries'),
BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profil'),
 ],
),
);
}
}

class VerticalFeedScreen extends StatelessWidget {
const VerticalFeedScreen({super.key});

static const List<String> seriesNames = [
'Double Parole',
'Double Parole',
'Double Visage',
 ];

static const List<String> titles = [
'Épisode 1 — Le Secret',
'Épisode 2 — La Confrontation',
'Épisode 3 — Sans Retour',
 ];

@override
Widget build(BuildContext context) {
return PageView.builder(
scrollDirection: Axis.vertical,
itemCount: titles.length,
itemBuilder: (context, i) => Container(
color: const Color(0xFF06080D),
child: Center(
child: Column(
mainAxisAlignment: MainAxisAlignment.center,
children: [
Text(
seriesNames[i],
style: const TextStyle(color: Color(0xFF3B82F6), fontSize: 15),
),
const SizedBox(height: 8),
IconButton(
iconSize: 80,
color: const Color(0xFF3B82F6),
icon: const Icon(Icons.play_circle_fill),
onPressed: () {
Navigator.of(context).push(
MaterialPageRoute(
builder: (_) => EpisodePlayerScreen(
seriesList: seriesNames,
titles: titles,
startIndex: i,
),
),
);
},
),
const SizedBox(height: 12),
Text(
titles[i],
style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
),
],
),
),
),
);
}
}

class EpisodePlayerScreen extends StatefulWidget {
final List<String> seriesList;
final List<String> titles;
final int startIndex;

const EpisodePlayerScreen({
super.key,
required this.seriesList,
required this.titles,
required this.startIndex,
});

@override
State<EpisodePlayerScreen> createState() => _EpisodePlayerScreenState();
}

class _EpisodePlayerScreenState extends State<EpisodePlayerScreen> {
late int _currentIndex;

@override
void initState() {
super.initState();
_currentIndex = widget.startIndex;
}

void _nextEpisode() {
if (_currentIndex < widget.titles.length - 1) {
setState(() => _currentIndex++);
} else {
Navigator.of(context).pop();
}
}

@override
Widget build(BuildContext context) {
final series = widget.seriesList[_currentIndex];
final title = widget.titles[_currentIndex];
final isLast = _currentIndex == widget.titles.length - 1;

return Scaffold(
backgroundColor: Colors.black,
appBar: AppBar(
backgroundColor: const Color(0xFF06080D),
title: Text(' title'),
),
body: Center(
child: Column(
mainAxisAlignment: MainAxisAlignment.center,
children: [
const Text(
'Lecteur 9:16 prêt (Aïcha & Koffi)',
style: TextStyle(fontSize: 18, color: Colors.white70),
),
const SizedBox(height: 28),
ElevatedButton.icon(
style: ElevatedButton.styleFrom(
backgroundColor: const Color(0xFF3B82F6),
foregroundColor: Colors.white,
padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
),
onPressed: _nextEpisode,
icon: Icon(isLast ? Icons.check : Icons.skip_next),
label: Text(isLast ? 'Terminer' : 'Épisode suivant'),
),
 ],
),
),
);
}
}

class SeriesListScreen extends StatelessWidget {
const SeriesListScreen({super.key});

@override
Widget build(BuildContext context) {
return ListView(
padding: const EdgeInsets.all(20),
children: const [
SizedBox(height: 24),
Text('Mes Séries', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
SizedBox(height: 16),
ListTile(title: Text('Double Parole'), subtitle: Text('6 épisodes • 9:16')),
ListTile(title: Text('Double Visage'), subtitle: Text('Playlist en cours')),
 ],
);
}
}

class ProfileScreen extends StatelessWidget {
const ProfileScreen({super.key});

@override
Widget build(BuildContext context) {
return const Center(
child: Text('Yeneka Officiel', style: TextStyle(fontSize: 22)),
);
}
}
