import 'package:flutter/material.dart';
import '../models/travail.dart';
import '../models/cours.dart';
import '../services/database_service.dart';
import 'detail_travail_page.dart';
import 'formulaire_travail_page.dart';

class MesTravauxPage extends StatefulWidget {
  final int? coursId;

  const MesTravauxPage({
    super.key,
    this.coursId,
  });

  @override
  State<MesTravauxPage> createState() =>
      _MesTravauxPageState();
}

class _MesTravauxPageState extends State<MesTravauxPage> {
  List<Travail> travaux = [];
  List<Cours> cours = [];

  bool chargement = true;
  bool erreur = false;

  @override
  void initState() {
    super.initState();
    chargerTravaux();
  }

  Future<void> chargerTravaux() async {
    try {
      final listeTravaux =
          await DatabaseService.getTravaux();

      final listeCours =
          await DatabaseService.getCours();

      if (!mounted) return;

      setState(() {
        cours = listeCours;

        if (widget.coursId != null) {
          travaux = listeTravaux
              .where((t) => t.coursId == widget.coursId)
              .toList();
        } else {
          travaux = listeTravaux;
        }

        chargement = false;
        erreur = false;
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

  String obtenirNomCours(int id) {
    for (final c in cours) {
      if (c.id == id) {
        return c.nom;
      }
    }

    return 'Cours inconnu';
  }

  Color couleurStatut(String statut) {
    switch (statut) {
      case 'Terminé':
        return const Color(0xFF00875A);

      case 'En cours':
        return const Color(0xFF2563EB);

      case 'À remettre':
        return const Color(0xFFB45309);

      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton.extended(
  backgroundColor: const Color(0xFF00695C),
  foregroundColor: Colors.white,

  icon: const Icon(Icons.add),

  label: const Text(
    'Ajouter un travail',
    style: TextStyle(
      fontWeight: FontWeight.bold,
    ),
  ),

  onPressed: () async {
    final ajout = await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (context) => FormulaireTravailPage(
          coursId: widget.coursId,
        ),
      ),
    );

    if (ajout == true && mounted) {
      await chargerTravaux();

      if (!context.mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Travail ajouté avec succès'),
          backgroundColor: Color(0xFF00695C),
        ),
      );
    }
  },
),
      backgroundColor: const Color(0xFFF3F6F9),

      appBar: AppBar(
        title: const Text('Mes travaux'),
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
                  child: Text(
                    'Erreur de chargement des travaux',
                  ),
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
                          'Suivi des travaux',
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 10),

                        Text(
                          widget.coursId == null
                              ? 'Tous mes cours'
                              : obtenirNomCours(widget.coursId!),
                          style: const TextStyle(
                            fontSize: 16,
                            color: Colors.black54,
                          ),
                        ),

                        const SizedBox(height: 20),

                        Container(
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            color: const Color(0xFF00695C),
                            borderRadius:
                                BorderRadius.circular(20),
                          ),
                          child: Row(
                            children: [
                              const Icon(
                                Icons.assignment_rounded,
                                color: Colors.white,
                                size: 40,
                              ),

                              const SizedBox(width: 20),

                              Expanded(
                                child: Text(
                                  'Nombre de travaux : ${travaux.length}',
                                  style: const TextStyle(
                                    fontSize: 19,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 25),

                        if (travaux.isEmpty)
                          const Center(
                            child: Text(
                              'Aucun travail disponible',
                            ),
                          ),

                        for (final travail in travaux)
                          carteTravail(travail),
                      ],
                    ),
                  ),
                ),
    );
  }

  Widget carteTravail(Travail travail) {
    final couleur = couleurStatut(travail.statut);

    return Card(
      color: Colors.white,
      elevation: 3,
      shadowColor: Colors.black26,
      margin: const EdgeInsets.only(bottom: 20),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(18),

        onTap: () async {
  await Navigator.push(
    context,
    MaterialPageRoute(
      builder: (context) => DetailTravailPage(
        travail: travail,
        nomCours: obtenirNomCours(travail.coursId),
      ),
    ),
  );

  if (mounted) {
    await chargerTravaux();
  }
},

        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  CircleAvatar(
                    backgroundColor: couleur.withAlpha(30),
                    child: Icon(
                      Icons.assignment_outlined,
                      color: couleur,
                    ),
                  ),

                  const SizedBox(width: 15),

                  Expanded(
                    child: Text(
                      travail.titre,
                      style: const TextStyle(
                        fontSize: 19,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

                  const Icon(
                    Icons.arrow_forward_ios,
                    size: 18,
                    color: Colors.grey,
                  ),
                ],
              ),

              const SizedBox(height: 15),

              Text(
                obtenirNomCours(travail.coursId),
                style: const TextStyle(
                  fontSize: 16,
                  color: Colors.black54,
                ),
              ),

              const SizedBox(height: 15),

              Row(
                children: [
                  const Icon(
                    Icons.calendar_today_outlined,
                    size: 18,
                    color: Colors.grey,
                  ),

                  const SizedBox(width: 8),

                  Expanded(
                    child: Text(
                      travail.dateLimite.isEmpty
                          ? 'Date à préciser'
                          : 'Échéance : ${travail.dateLimite}',
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 15),

              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 7,
                ),
                decoration: BoxDecoration(
                  color: couleur.withAlpha(25),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  travail.statut,
                  style: TextStyle(
                    color: couleur,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}