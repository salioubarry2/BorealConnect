import 'package:flutter/material.dart';
import '../models/travail.dart';
import 'formulaire_travail_page.dart';
import '../services/database_service.dart';

class DetailTravailPage extends StatelessWidget {
  final Travail travail;
  final String nomCours;

  const DetailTravailPage({
    super.key,
    required this.travail,
    required this.nomCours,
  });

  Color couleurStatut() {
    switch (travail.statut) {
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
    final couleur = couleurStatut();

    return Scaffold(
      backgroundColor: const Color(0xFFF3F6F9),

      appBar: AppBar(
        actions: [
  IconButton(
    tooltip: 'Modifier le travail',
    icon: const Icon(Icons.edit_outlined),

    onPressed: () async {
      final modification = await Navigator.push<bool>(
        context,
        MaterialPageRoute(
          builder: (context) => FormulaireTravailPage(
            travail: travail,
          ),
        ),
      );

      if (modification == true && context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Travail modifié avec succès'),
            backgroundColor: Color(0xFF00695C),
          ),
        );

        Navigator.pop(context);
      }
    },
  ),
  IconButton(
  tooltip: 'Supprimer le travail',
  icon: const Icon(Icons.delete_outline),

  onPressed: () async {
    final confirmation = await showDialog<bool>(
      context: context,

      builder: (dialogContext) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),

          icon: const Icon(
            Icons.delete_outline,
            color: Colors.red,
            size: 45,
          ),

          title: const Text(
            'Supprimer le travail',
          ),

          content: Text(
            'Voulez-vous vraiment supprimer '
            '« ${travail.titre} » ?\n\n'
            'Cette action est irréversible.',
          ),

          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext, false);
              },

              child: const Text('Annuler'),
            ),

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
              ),

              onPressed: () {
                Navigator.pop(dialogContext, true);
              },

              child: const Text('Supprimer'),
            ),
          ],
        );
      },
    );

    if (confirmation != true || !context.mounted) {
      return;
    }

    try {
      final id = travail.id;

      if (id == null) {
        throw Exception('Identifiant manquant');
      }

      final resultat =
          await DatabaseService.supprimerTravail(id);

      if (!context.mounted) return;

      if (resultat != 1) {
        throw Exception('Travail introuvable');
      }

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Travail supprimé avec succès'),
          backgroundColor: Color(0xFF00695C),
        ),
      );

      Navigator.pop(context);
    } catch (e) {
      if (!context.mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Impossible de supprimer le travail.',
          ),
          backgroundColor: Colors.red,
        ),
      );
    }
  },
),
],
        title: const Text('Détails du travail'),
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
                    padding: const EdgeInsets.all(25),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [
                          Color(0xFF004D40),
                          Color(0xFF009688),
                        ],
                      ),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Column(
                      children: [
                        const Icon(
                          Icons.assignment_rounded,
                          color: Colors.white,
                          size: 55,
                        ),

                        const SizedBox(height: 15),

                        Text(
                          travail.titre,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 26,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),

                        const SizedBox(height: 10),

                        Text(
                          nomCours,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 17,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 25),

                  const Text(
                    'Informations du travail',
                    style: TextStyle(
                      fontSize: 21,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 15),

                  Card(
                    color: Colors.white,
                    elevation: 2,
                    shadowColor: Colors.black12,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: ListTile(
                      contentPadding: const EdgeInsets.all(15),

                      leading: const CircleAvatar(
                        backgroundColor: Color(0xFFFFF3E0),
                        child: Icon(
                          Icons.calendar_month,
                          color: Colors.orange,
                        ),
                      ),

                      title: const Text('Date limite'),

                      subtitle: Text(
                        travail.dateLimite.isEmpty
                            ? 'Date à préciser'
                            : travail.dateLimite,
                        style: const TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 15),

                  Card(
                    color: Colors.white,
                    elevation: 2,
                    shadowColor: Colors.black12,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: ListTile(
                      contentPadding: const EdgeInsets.all(15),

                      leading: CircleAvatar(
                        backgroundColor: couleur.withAlpha(30),
                        child: Icon(
                          Icons.flag_outlined,
                          color: couleur,
                        ),
                      ),

                      title: const Text('Statut'),

                      subtitle: Text(
                        travail.statut,
                        style: TextStyle(
                          color: couleur,
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 25),

                  const Text(
                    'Consignes',
                    style: TextStyle(
                      fontSize: 21,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 15),

                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(
                        color: const Color(0xFFE0E0E0),
                      ),
                    ),
                    child: Text(
                      travail.consignes,
                      style: const TextStyle(
                        fontSize: 16,
                        height: 1.6,
                      ),
                    ),
                  ),

                  const SizedBox(height: 30),

                  SizedBox(
                    width: double.infinity,
                    height: 55,
                    child: ElevatedButton.icon(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      icon: const Icon(Icons.arrow_back),
                      label: const Text(
                        'Retour à mes travaux',
                        style: TextStyle(fontSize: 16),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor:
                            const Color(0xFF00796B),
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius:
                              BorderRadius.circular(15),
                        ),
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
}