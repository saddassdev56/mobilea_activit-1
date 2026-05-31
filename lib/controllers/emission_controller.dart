import '../models/emission.dart';

class EmissionController {
  final List<Emission> _emissions = [
    Emission(
      id: '1',
      nom: 'Tech Podcast',
      chaine: 'Radio Tech',
      image: 'assets/images/podcast.png',
    ),

    Emission(
      id: '2',
      nom: 'Gaming Live',
      chaine: 'Gaming FM',
      image: 'assets/images/gaming.png',
    ),

    Emission(
      id: '3',
      nom: 'Music Show',
      chaine: 'Music Radio',
      image: 'assets/images/music.png',
    ),

    Emission(
      id: '4',
      nom: 'News Streaming',
      chaine: 'News TV',
      image: 'assets/images/news.png',
    ),
  ];

  List<Emission> getEmissions() {
    return _emissions;
  }

  Emission onEmissionSelected(Emission emission) {
    return emission;
  }
}
