// 1. Import nécessaire pour le material design
import 'package:flutter/material.dart';
import 'dart:developer' as dev;
import 'redacteurinterface.dart'; // ← Ajouté : lien vers ta page de gestion

// 2. Méthode main() qui appelle MonAppli
void main() {
  runApp(const MonAppli());
}

// Premier StatelessWidget: MonAppli
class MonAppli extends StatelessWidget {
  const MonAppli({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Magazine',
      debugShowCheckedModeBanner: false,
      home: const pageAccueil(), // ← const ajouté ici aussi pour la cohérence
    );
  }
}

// Deuxième StatelessWidget: pageAccueil
// ignore: camel_case_types
class pageAccueil extends StatelessWidget {
  const pageAccueil({super.key});

  @override
  Widget build(BuildContext context) {
    const Color appColor = Color(0xFFE91E63); // Rose/magenta

    return Scaffold(
      appBar: AppBar(
        title: const Text('Magazine Infos'),
        centerTitle: true,
        backgroundColor: appColor,
        leading: IconButton(icon: const Icon(Icons.menu), onPressed: () {}),
        actions: [IconButton(icon: const Icon(Icons.search), onPressed: () {})],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Image(image: AssetImage('assets/images/magazineInfo.jpg')),
            const PartieTitre(),
            const PartieTexte(),
            const PartieIcone(),
            const PartieRubrique(),
          ],
        ),
      ),
      // ✅ FAB mis à jour : navigation vers RedacteurInterface
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // 🔎 Log optionnel
          dev.log('Navigation vers la page des rédacteurs');

          // ✅ Navigation vers la page de gestion
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const RedacteurInterface()),
          );
        },
        backgroundColor: appColor,
        child: const Icon(
          Icons.edit,
          color: Colors.white,
        ), // Icône plus parlante
      ),
    );
  }
}

// --- Les parties restent inchangées (mais avec const ajouté là où c'est possible) ---

class PartieTitre extends StatelessWidget {
  const PartieTitre({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Bienvenue au Magazine Infos",
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ),
          SizedBox(height: 8),
          Text(
            "Votre magazine numérique, votre source d'inspiration",
            style: TextStyle(fontSize: 16, color: Colors.grey),
          ),
        ],
      ),
    );
  }
}

class PartieTexte extends StatelessWidget {
  const PartieTexte({super.key});

  static const String texteDescriptif =
      "Magazine Infos est bien plus qu'un simple magazine d'informations. "
      "C'est votre passerelle vers le monde, une source inestimable de "
      "connaissances et d'actualités soigneusement sélectionnées pour vous éclairer "
      "sur les enjeux mondiaux, la culture, la science, et voir même le divertissement (le jeux).";

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
      child: const Text(
        texteDescriptif,
        style: TextStyle(fontSize: 14, height: 1.5),
      ),
    );
  }
}

class PartieIcone extends StatelessWidget {
  const PartieIcone({super.key});

  Widget _buildIconColumn(IconData icon, String label) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(icon, color: Colors.pink, size: 28),
        const SizedBox(height: 5),
        Text(
          label,
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w400,
            color: Colors.pink,
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _buildIconColumn(Icons.call, 'TEL'),
          _buildIconColumn(Icons.mail, 'MAIL'),
          _buildIconColumn(Icons.share, 'PARTAGE'),
        ],
      ),
    );
  }
}

class PartieRubrique extends StatelessWidget {
  const PartieRubrique({super.key});

  Widget _buildRubriqueImage(String assetPath) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(8.0),
      child: Image.asset(assetPath, width: 150, height: 100, fit: BoxFit.cover),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _buildRubriqueImage('assets/images/rubrique2.jpg'),
          _buildRubriqueImage('assets/images/rubrique1.jpg'),
        ],
      ),
    );
  }
}
