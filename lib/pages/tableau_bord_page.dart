import 'package:flutter/material.dart';
import '../models/cours.dart';
import '../models/travail.dart';
import '../services/database_service.dart';

class TableauBordPage extends StatefulWidget {
  const TableauBordPage({super.key});

  @override
  State<TableauBordPage> createState() =>
      _TableauBordPageState();
}

class _TableauBordPageState extends State<TableauBordPage> {
  List<Cours> cours = [];
  List<Travail> travaux = [];

  bool chargement = true;
  bool erreur = false;

  @override
  void initState() {
    super.initState();
    chargerDonnees();
  }

  Future<void> chargerDonnees() async {
    try {
      final listeCours = await DatabaseService.getCours();
      final listeTravaux = await DatabaseService.getTravaux();

      if (!mounted) return;

      setState(() {
        cours = listeCours;
        travaux = listeTravaux;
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
    final termines = travaux
        .where((t) => t.statut == 'Terminé')
        .length;

    final aRemettre = travaux
        .where((t) => t.statut == 'À remettre')
        .toList();

    final double progression = travaux.isEmpty
        ? 0.0
        : termines / travaux.length;

    return Scaffold(
      backgroundColor: const Color(0xFFF3F6F9),

      appBar: AppBar(
        title: const Text('Tableau de bord'),
        backgroundColor: const Color(0xFF00695C),
        foregroundColor: Colors.white,
        centerTitle: true,
      ),

      body: chargement
          ? const Center(
              child: CircularProgressIndicator(),
            )
          : erreur
              ? const Center(
                  child: Text(
                    'Impossible de charger les données.',
                  ),
                )
              : SingleChildScrollView(
                  child: Center(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(
                        maxWidth: 700,
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(20),
                        child: Column(
                          crossAxisAlignment:
                              CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Vue d’ensemble',
                              style: TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            const SizedBox(height: 20),

                            Row(
                              children: [
                                Expanded(
                                  child: carteStatistique(
                                    'Cours',
                                    cours.length,
                                    Icons.menu_book,
                                    Colors.blue,
                                  ),
                                ),

                                const SizedBox(width: 12),

                                Expanded(
                                  child: carteStatistique(
                                    'Travaux',
                                    travaux.length,
                                    Icons.assignment,
                                    Colors.orange,
                                  ),
                                ),
                              ],
                            ),

                            const SizedBox(height: 25),

                            Container(
                              width: double.infinity,
                              padding: const EdgeInsets.all(20),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius:
                                    BorderRadius.circular(20),
                              ),
                              child: Column(
                                crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    'Ma progression',
                                    style: TextStyle(
                                      fontSize: 19,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),

                                  const SizedBox(height: 15),

                                  Text(
                                    '${(progression * 100).round()} %',
                                    style: const TextStyle(
                                      fontSize: 28,
                                      fontWeight: FontWeight.bold,
                                      color: Color(0xFF00796B),
                                    ),
                                  ),

                                  const SizedBox(height: 12),

                                  LinearProgressIndicator(
                                    value: progression,
                                    minHeight: 12,
                                    backgroundColor:
                                        Colors.grey.shade200,
                                    color:
                                        const Color(0xFF00796B),
                                    borderRadius:
                                        BorderRadius.circular(10),
                                  ),

                                  const SizedBox(height: 15),

                                  Text(
                                    '$termines sur ${travaux.length} travaux terminés',
                                  ),
                                ],
                              ),
                            ),

                            const SizedBox(height: 30),

                            const Text(
                              'Travaux à remettre',
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            const SizedBox(height: 15),

                            if (aRemettre.isEmpty)
                              const Text(
                                'Aucun travail à remettre.',
                              ),

                            for (final travail in aRemettre)
                              Card(
                                color: Colors.white,
                                margin: const EdgeInsets.only(
                                  bottom: 12,
                                ),
                                child: ListTile(
                                  leading: const CircleAvatar(
                                    backgroundColor:
                                        Color(0xFFFFF3E0),
                                    child: Icon(
                                      Icons.assignment_outlined,
                                      color: Colors.orange,
                                    ),
                                  ),

                                  title: Text(
                                    travail.titre,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),

                                  subtitle: Text(
                                    travail.dateLimite.isEmpty
                                        ? 'Date à préciser'
                                        : 'Date limite : ${travail.dateLimite}',
                                  ),

                                  trailing: const Icon(
                                    Icons.access_time,
                                    color: Colors.orange,
                                  ),
                                ),
                              ),

                            const SizedBox(height: 25),

                            const Text(
                              'Annonces',
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            const SizedBox(height: 15),

                            const Card(
                              color: Color(0xFFE0F2F1),
                              child: ListTile(
                                leading: Icon(
                                  Icons.campaign,
                                  color: Color(0xFF00695C),
                                ),
                                title: Text(
                                  'Documents de cours',
                                ),
                                subtitle: Text(
                                  'Consultez vos documents dans Mes cours.',
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
    );
  }

  Widget carteStatistique(
    String titre,
    int nombre,
    IconData icone,
    Color couleur,
  ) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 6,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        children: [
          Icon(
            icone,
            color: couleur,
            size: 35,
          ),

          const SizedBox(height: 10),

          Text(
            nombre.toString(),
            style: const TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 5),

          Text(
            titre,
            style: const TextStyle(fontSize: 16),
          ),
        ],
      ),
    );
  }
}