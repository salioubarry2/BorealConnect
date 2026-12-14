import 'package:flutter/material.dart';
import '../models/cours.dart';
import '../services/database_service.dart';
import 'detail_cours_page.dart';

class MesCoursPage extends StatefulWidget {
  const MesCoursPage({super.key});

  @override
  State<MesCoursPage> createState() => _MesCoursPageState();
}

class _MesCoursPageState extends State<MesCoursPage> {
  List<Cours> cours = [];
  bool chargement = true;
  bool erreur = false;

  @override
  void initState() {
    super.initState();
    chargerCours();
  }

  Future<void> chargerCours() async {
    try {
      final resultat = await DatabaseService.getCours();

      if (!mounted) return;

      setState(() {
        cours = resultat;
        chargement = false;
      });
    } catch (e) {
      debugPrint(e.toString());

      if (!mounted) return;

      setState(() {
        erreur = true;
        chargement = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F6F9),

      appBar: AppBar(
        title: const Text('Mes cours'),
        centerTitle: true,
        backgroundColor: const Color(0xFF00695C),
        foregroundColor: Colors.white,
      ),

      body: chargement
          ? const Center(
              child: CircularProgressIndicator(),
            )
          : erreur
              ? const Center(
                  child: Text('Erreur de chargement des cours'),
                )
              : Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(
                      maxWidth: 700,
                    ),
                    child: ListView(
                      padding: const EdgeInsets.all(20),
                      children: [
                        const Text(
                          'Mes cours',
                          style: TextStyle(
                            fontSize: 25,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 8),

                        Text(
                          '${cours.length} cours dans votre programme',
                          style: const TextStyle(
                            fontSize: 16,
                            color: Colors.grey,
                          ),
                        ),

                        const SizedBox(height: 25),

                        for (final c in cours)
                          carteCours(c),
                      ],
                    ),
                  ),
                ),
    );
  }

  Widget carteCours(Cours cours) {
    Color couleur;
    IconData icone;

    switch (cours.nom) {
      case 'Réseautique':
        couleur = const Color(0xFF2563EB);
        icone = Icons.router;
        break;

      case 'Base de données':
        couleur = const Color(0xFF7C3AED);
        icone = Icons.storage;
        break;

      default:
        couleur = const Color(0xFF00796B);
        icone = Icons.code;
    }

    return Card(
      color: Colors.white,
      elevation: 3,
      shadowColor: Colors.black26,
      margin: const EdgeInsets.only(bottom: 20),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
      ),
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: ListTile(
          contentPadding: const EdgeInsets.all(10),

          leading: Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: couleur.withAlpha(30),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(
              icone,
              color: couleur,
              size: 28,
            ),
          ),

          title: Text(
            cours.nom,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 18,
            ),
          ),

          subtitle: Padding(
            padding: const EdgeInsets.only(top: 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Enseignant : ${cours.enseignant}'),
                const SizedBox(height: 5),
                Text('Horaire : ${cours.horaire}'),
              ],
            ),
          ),

          trailing: const Icon(
            Icons.arrow_forward_ios,
            size: 18,
          ),

          onTap: () {
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (context) => DetailCoursPage(
        cours: cours,
      ),
    ),
  );
},
        ),
      ),
    );
  }
}