import 'package:flutter/material.dart';
import '../models/cours.dart';
import 'mes_travaux_page.dart';
import 'documents_cours_page.dart';

class DetailCoursPage extends StatelessWidget {
  final Cours cours;

  const DetailCoursPage({
    super.key,
    required this.cours,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F6F9),

      appBar: AppBar(
        title: Text(cours.nom),
        centerTitle: true,
        backgroundColor: const Color(0xFF00695C),
        foregroundColor: Colors.white,
      ),

      body: SingleChildScrollView(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: 700,
            ),
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(30),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [
                          Color(0xFF004D40),
                          Color(0xFF009688),
                        ],
                      ),
                      borderRadius: BorderRadius.circular(22),
                    ),
                    child: Column(
                      children: [
                        const Icon(
                          Icons.school_rounded,
                          color: Colors.white,
                          size: 55,
                        ),

                        const SizedBox(height: 15),

                        Text(
                          cours.nom,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 26,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),

                        const SizedBox(height: 8),

                        Text(
                          cours.sujet,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 16,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 30),

                  const Text(
                    'Informations du cours',
                    style: TextStyle(
                      fontSize: 21,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 15),

                  informationCours(
                    Icons.person_outline,
                    'Enseignant',
                    cours.enseignant,
                    Colors.blue,
                  ),

                  informationCours(
                    Icons.access_time,
                    'Horaire',
                    cours.horaire,
                    Colors.orange,
                  ),

                  informationCours(
                    Icons.menu_book,
                    'Sujet',
                    cours.sujet,
                    Colors.purple,
                  ),

                  const SizedBox(height: 25),

                  const Text(
                    'Ressources du cours',
                    style: TextStyle(
                      fontSize: 21,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 15),

                  boutonRessource(
                    'Voir les documents',
                    Icons.folder_open,
                    const Color(0xFF2563EB),
                    () {
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (context) => DocumentsCoursPage(
        cours: cours,
      ),
    ),
  );
},
                  ),

                  const SizedBox(height: 15),

                  boutonRessource(
  'Voir les travaux',
  Icons.assignment,
  const Color(0xFF00796B),
  () {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => MesTravauxPage(
          coursId: cours.id,
        ),
      ),
    );
  },
),

                  const SizedBox(height: 25),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget informationCours(
    IconData icone,
    String titre,
    String valeur,
    Color couleur,
  ) {
    return Card(
      color: Colors.white,
      elevation: 2,
      shadowColor: Colors.black12,
      margin: const EdgeInsets.only(bottom: 15),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.all(15),

        leading: CircleAvatar(
          backgroundColor: couleur.withAlpha(30),
          child: Icon(
            icone,
            color: couleur,
          ),
        ),

        title: Text(
          titre,
          style: const TextStyle(
            fontSize: 14,
            color: Colors.black54,
          ),
        ),

        subtitle: Text(
          valeur,
          style: const TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.bold,
            color: Color(0xFF263238),
          ),
        ),
      ),
    );
  }

  Widget boutonRessource(
    String titre,
    IconData icone,
    Color couleur,
    VoidCallback action,
  ) {
    return SizedBox(
      width: double.infinity,
      height: 55,
      child: ElevatedButton.icon(
        onPressed: action,
        icon: Icon(icone),
        label: Text(
          titre,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor: couleur,
          foregroundColor: Colors.white,
          elevation: 2,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
        ),
      ),
    );
  }
}