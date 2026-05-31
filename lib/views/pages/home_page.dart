import 'package:flutter/material.dart';

import '../../controllers/emission_controller.dart';
import '../../models/emission.dart';
import 'detail_page.dart';
import '../widgets/grille_emissions.dart';

class HomePage extends StatelessWidget {
  HomePage({super.key});

  final EmissionController controller = EmissionController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),

      appBar: AppBar(
        elevation: 0,
        backgroundColor: const Color(0xFF0F172A),
        title: const Text(
          "Streaming App",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(onPressed: () {}, icon: const Icon(Icons.search)),
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.notifications_none),
          ),
        ],
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            const Text(
              "Vos émissions",
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Color(0xFF0F172A),
              ),
            ),

            const SizedBox(height: 10),

            const Text(
              "Découvrez les meilleurs podcasts et radios",
              style: TextStyle(color: Colors.grey),
            ),

            const SizedBox(height: 20),

            Expanded(
              child: GrilleEmissions(
                emissions: controller.getEmissions(),

                onTap: (Emission emission) {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => DetailPage(emission: emission),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,
        selectedItemColor: const Color(0xFFF59E0B),

        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Accueil'),

          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Recherche'),

          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profil'),
        ],
      ),
    );
  }
}
