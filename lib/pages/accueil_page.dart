import 'package:flutter/material.dart';

import 'tableau_bord_page.dart';
import 'mes_cours_page.dart';
import 'mes_travaux_page.dart';
import 'mon_profil_page.dart';
import '../services/database_service.dart';

class AccueilPage extends StatefulWidget {
  const AccueilPage({super.key});

  @override
  State<AccueilPage> createState() => _AccueilPageState();
}

class _AccueilPageState extends State<AccueilPage> {
  String prenom = '';
  String initiales = '';

  @override
  void initState() {
    super.initState();
    chargerEtudiant();
  }

  Future<void> chargerEtudiant() async {
    try {
      final etudiants = await DatabaseService.getEtudiants();

      if (!mounted) return;

      if (etudiants.isNotEmpty) {
        final nomComplet = etudiants.first.nom.trim();

        if (nomComplet.isEmpty) return;

        final parties = nomComplet.split(RegExp(r'\s+'));

        setState(() {
          prenom = parties.first;

          initiales = parties
              .take(2)
              .map((mot) => mot[0].toUpperCase())
              .join();
        });
      }
    } catch (e) {
      debugPrint('Erreur de chargement du profil : $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F6F9),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 700),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(25),
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        colors: [Color(0xFF004D40), Color(0xFF00796B)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(30),
                        bottomRight: Radius.circular(30),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(Icons.school, color: Colors.white, size: 32),
                            SizedBox(width: 10),
                            Expanded(
                              child: Text(
                                'BorealConnect',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 22,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            CircleAvatar(
                              radius: 23,
                              backgroundColor: Colors.white,
                              child: Text(
                                initiales,
                                style: TextStyle(
                                  color: Color(0xFF004D40),
                                  fontWeight: FontWeight.bold,
                                  fontSize: 18,
                                ),
                              ),
                            ),
                          ],
                        ),

                        SizedBox(height: 35),

                        Text(
                        prenom.isEmpty
    ? 'Bonjour !'
    : 'Bonjour, $prenom !',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        SizedBox(height: 8),

                        Text(
                          'Bienvenue dans votre espace étudiant',
                          style: TextStyle(color: Colors.white, fontSize: 15),
                        ),

                        SizedBox(height: 15),
                      ],
                    ),
                  ),

                  const Padding(
                    padding: EdgeInsets.fromLTRB(22, 30, 22, 15),
                    child: Text(
                      'Accès rapide',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF19332F),
                      ),
                    ),
                  ),

                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: LayoutBuilder(
                      builder: (context, constraints) {
                        return GridView.count(
                          crossAxisCount: constraints.maxWidth < 300 ? 1 : 2,
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          crossAxisSpacing: 16,
                          mainAxisSpacing: 16,
                          mainAxisExtent: 165,
                          children: [
                            carteMenu(
                              'Tableau de bord',
                              Icons.dashboard_rounded,
                              const Color(0xFF00796B),
                              () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) =>
                                        const TableauBordPage(),
                                  ),
                                );
                              },
                            ),

                            carteMenu(
                              'Mes cours',
                              Icons.menu_book_rounded,
                              const Color(0xFF2563EB),
                              () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => const MesCoursPage(),
                                  ),
                                );
                              },
                            ),

                            carteMenu(
                              'Mes travaux',
                              Icons.assignment_rounded,
                              const Color(0xFFE07816),
                              () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) =>
                                        const MesTravauxPage(),
                                  ),
                                );
                              },
                            ),

                            carteMenu(
                              'Mon profil',
                              Icons.person_rounded,
                              const Color(0xFF7C3AED),
                              () async {
  await Navigator.push(
    context,
    MaterialPageRoute(
      builder: (context) => const MonProfilPage(),
    ),
  );

  if (mounted) {
    await chargerEtudiant();
  }
},
                            ),
                          ],
                        );
                      },
                    ),
                  ),

                  const SizedBox(height: 30),

                  Container(
                    margin: const EdgeInsets.symmetric(horizontal: 20),
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: const Color(0xFFE0F2F1),
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: const Row(
                      children: [
                        Icon(
                          Icons.school_outlined,
                          color: Color(0xFF00695C),
                          size: 35,
                        ),

                        SizedBox(width: 15),

                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Collège Boréal',
                                style: TextStyle(
                                  fontSize: 17,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF004D40),
                                ),
                              ),

                              SizedBox(height: 5),

                              Text(
                                'Techniques des systèmes informatiques',
                                style: TextStyle(
                                  fontSize: 14,
                                  color: Color(0xFF00695C),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 35),

                  const Center(
                    child: Text(
                      'BorealConnect • 2026',
                      style: TextStyle(color: Colors.grey, fontSize: 13),
                    ),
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

  Widget carteMenu(
    String titre,
    IconData icone,
    Color couleur,
    VoidCallback action,
  ) {
    return Material(
      color: Colors.white,
      elevation: 3,
      shadowColor: Colors.black26,
      borderRadius: BorderRadius.circular(20),
      child: InkWell(
        onTap: action,
        borderRadius: BorderRadius.circular(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: couleur.withAlpha(30),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Icon(icone, color: couleur, size: 35),
            ),

            const SizedBox(height: 15),

            Text(
              titre,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Color(0xFF263238),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
