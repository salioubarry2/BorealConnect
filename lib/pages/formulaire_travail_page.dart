import 'package:flutter/material.dart';
import '../models/travail.dart';
import '../models/cours.dart';
import '../services/database_service.dart';

class FormulaireTravailPage extends StatefulWidget {
  final Travail? travail;
  final int? coursId;

  const FormulaireTravailPage({
    super.key,
    this.travail,
    this.coursId,
  });

  @override
  State<FormulaireTravailPage> createState() =>
      _FormulaireTravailPageState();
}

class _FormulaireTravailPageState
    extends State<FormulaireTravailPage> {
  final formulaire = GlobalKey<FormState>();

  final titreController = TextEditingController();
  final consignesController = TextEditingController();
  final dateController = TextEditingController();

  List<Cours> listeCours = [];

  int? coursSelectionne;

  String statut = 'À remettre';

  bool chargement = true;
  bool enregistrement = false;
  bool erreur = false;

  final List<String> statuts = [
    'À remettre',
    'En cours',
    'Terminé',
  ];

  @override
  void initState() {
    super.initState();

    final travail = widget.travail;

    if (travail != null) {
      titreController.text = travail.titre;
      consignesController.text = travail.consignes;
      dateController.text = travail.dateLimite;
      coursSelectionne = travail.coursId;
      statut = travail.statut;
    } else {
      coursSelectionne = widget.coursId;
    }

    chargerCours();
  }

  Future<void> chargerCours() async {
    try {
      final resultat = await DatabaseService.getCours();

      if (!mounted) return;

      setState(() {
        listeCours = resultat
            .where((cours) => cours.id != null)
            .toList();

        if (!listeCours.any(
          (cours) => cours.id == coursSelectionne,
        )) {
          coursSelectionne = null;
        }

        chargement = false;
        erreur = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        chargement = false;
        erreur = true;
      });
    }
  }

  Future<void> choisirDate() async {
    DateTime dateInitiale = DateTime.now();

    final parties = dateController.text.split('/');

    if (parties.length == 3) {
      final jour = int.tryParse(parties[0]);
      final mois = int.tryParse(parties[1]);
      final annee = int.tryParse(parties[2]);

      if (jour != null &&
          mois != null &&
          annee != null) {
        final date = DateTime(annee, mois, jour);

        if (date.year >= 2000 && date.year <= 2100) {
          dateInitiale = date;
        }
      }
    }

    final dateChoisie = await showDatePicker(
      context: context,
      initialDate: dateInitiale,
      firstDate: DateTime(2000),
      lastDate: DateTime(2100, 12, 31),
      helpText: 'Choisir une échéance',
      cancelText: 'Annuler',
      confirmText: 'Confirmer',
    );

    if (dateChoisie != null && mounted) {
      final jour = dateChoisie.day.toString().padLeft(2, '0');

      final mois = dateChoisie.month.toString().padLeft(2, '0');

      final annee = dateChoisie.year;

      dateController.text = '$jour/$mois/$annee';
    }
  }

  Future<void> enregistrerTravail() async {
    if (enregistrement) return;

    if (!formulaire.currentState!.validate()) {
      return;
    }

    setState(() {
      enregistrement = true;
    });

    try {
      final travail = Travail(
        id: widget.travail?.id,
        titre: titreController.text.trim(),
        consignes: consignesController.text.trim(),
        dateLimite: dateController.text.trim(),
        statut: statut,
        coursId: coursSelectionne!,
      );

      if (widget.travail == null) {
        await DatabaseService.ajouterTravail(travail);
      } else {
        final resultat =
            await DatabaseService.modifierTravail(travail);

        if (resultat != 1) {
          throw Exception('Travail introuvable');
        }
      }

      if (!mounted) return;

      Navigator.pop(context, true);
    } catch (e) {
      if (!mounted) return;

      setState(() {
        enregistrement = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Impossible d’enregistrer le travail.',
          ),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  @override
  void dispose() {
    titreController.dispose();
    consignesController.dispose();
    dateController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final modification = widget.travail != null;

    return Scaffold(
      backgroundColor: const Color(0xFFF3F6F9),

      appBar: AppBar(
        title: Text(
          modification
              ? 'Modifier le travail'
              : 'Ajouter un travail',
        ),
        centerTitle: true,
        backgroundColor: const Color(0xFF00695C),
        foregroundColor: Colors.white,
      ),

      body: chargement
          ? const Center(
              child: CircularProgressIndicator(),
            )
          : erreur
              ? Center(
                  child: ElevatedButton(
                    onPressed: chargerCours,
                    child: const Text(
                      'Réessayer de charger les cours',
                    ),
                  ),
                )
              : listeCours.isEmpty
                  ? const Center(
                      child: Text('Aucun cours disponible.'),
                    )
                  : SingleChildScrollView(
                      child: Center(
                        child: ConstrainedBox(
                          constraints: const BoxConstraints(
                            maxWidth: 700,
                          ),

                          child: Padding(
                            padding: const EdgeInsets.all(22),

                            child: Form(
                              key: formulaire,

                              child: Column(
                                crossAxisAlignment:
                                    CrossAxisAlignment.stretch,

                                children: [
                                  const SizedBox(height: 12),

                                  CircleAvatar(
                                    radius: 42,
                                    backgroundColor:
                                        const Color(0xFFE0F2F1),

                                    child: Icon(
                                      modification
                                          ? Icons.edit_note
                                          : Icons.assignment_add,
                                      size: 45,
                                      color: const Color(0xFF00695C),
                                    ),
                                  ),

                                  const SizedBox(height: 18),

                                  Text(
                                    modification
                                        ? 'Modification du travail'
                                        : 'Nouveau travail',
                                    textAlign: TextAlign.center,

                                    style: const TextStyle(
                                      fontSize: 24,
                                      fontWeight: FontWeight.bold,
                                      color: Color(0xFF19332F),
                                    ),
                                  ),

                                  const SizedBox(height: 8),

                                  const Text(
                                    'Renseignez les informations du travail.',
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      color: Colors.black54,
                                      fontSize: 15,
                                    ),
                                  ),

                                  const SizedBox(height: 28),

                                  TextFormField(
                                    controller: titreController,
                                    enabled: !enregistrement,

                                    decoration: decorationChamp(
                                      'Titre du travail',
                                      Icons.assignment_outlined,
                                    ),

                                    validator: (valeur) {
                                      if (valeur == null ||
                                          valeur.trim().isEmpty) {
                                        return 'Veuillez saisir un titre';
                                      }

                                      return null;
                                    },
                                  ),

                                  const SizedBox(height: 20),

                                  DropdownButtonFormField<int>(
                                    initialValue: coursSelectionne,
                                    isExpanded: true,

                                    decoration: decorationChamp(
                                      'Cours',
                                      Icons.menu_book_rounded,
                                    ),

                                    items: listeCours.map((cours) {
                                      return DropdownMenuItem<int>(
                                        value: cours.id,
                                        child: Text(
                                          cours.nom,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      );
                                    }).toList(),

                                    onChanged: enregistrement
                                        ? null
                                        : (valeur) {
                                            setState(() {
                                              coursSelectionne = valeur;
                                            });
                                          },

                                    validator: (valeur) {
                                      if (valeur == null) {
                                        return 'Veuillez choisir un cours';
                                      }

                                      return null;
                                    },
                                  ),

                                  const SizedBox(height: 20),

                                  TextFormField(
                                    controller: consignesController,
                                    enabled: !enregistrement,
                                    minLines: 4,
                                    maxLines: 7,

                                    decoration: decorationChamp(
                                      'Consignes',
                                      Icons.description_outlined,
                                    ),

                                    validator: (valeur) {
                                      if (valeur == null ||
                                          valeur.trim().isEmpty) {
                                        return 'Veuillez saisir les consignes';
                                      }

                                      return null;
                                    },
                                  ),

                                  const SizedBox(height: 20),

                                  TextFormField(
                                    controller: dateController,
                                    enabled: !enregistrement,
                                    readOnly: true,
                                    onTap: choisirDate,

                                    decoration: decorationChamp(
                                      'Date limite',
                                      Icons.calendar_month_outlined,
                                    ).copyWith(
                                      hintText: 'JJ/MM/AAAA',
                                      suffixIcon: const Icon(
                                        Icons.arrow_drop_down,
                                      ),
                                    ),

                                    validator: (valeur) {
                                      if (valeur == null ||
                                          valeur.trim().isEmpty) {
                                        return 'Veuillez choisir une date';
                                      }

                                      return null;
                                    },
                                  ),

                                  const SizedBox(height: 20),

                                  DropdownButtonFormField<String>(
                                    initialValue: statut,
                                    isExpanded: true,

                                    decoration: decorationChamp(
                                      'Statut',
                                      Icons.flag_outlined,
                                    ),

                                    items: statuts.map((element) {
                                      return DropdownMenuItem<String>(
                                        value: element,
                                        child: Text(element),
                                      );
                                    }).toList(),

                                    onChanged: enregistrement
                                        ? null
                                        : (valeur) {
                                            if (valeur != null) {
                                              setState(() {
                                                statut = valeur;
                                              });
                                            }
                                          },
                                  ),

                                  const SizedBox(height: 30),

                                  SizedBox(
                                    height: 55,

                                    child: ElevatedButton.icon(
                                      onPressed: enregistrement
                                          ? null
                                          : enregistrerTravail,

                                      icon: const Icon(
                                        Icons.save_outlined,
                                      ),

                                      label: Text(
                                        enregistrement
                                            ? 'Enregistrement...'
                                            : modification
                                                ? 'Enregistrer les modifications'
                                                : 'Ajouter le travail',
                                      ),

                                      style: ElevatedButton.styleFrom(
                                        backgroundColor:
                                            const Color(0xFF00695C),
                                        foregroundColor: Colors.white,

                                        shape: RoundedRectangleBorder(
                                          borderRadius:
                                              BorderRadius.circular(15),
                                        ),
                                      ),
                                    ),
                                  ),

                                  const SizedBox(height: 15),

                                  SizedBox(
                                    height: 55,

                                    child: OutlinedButton.icon(
                                      onPressed: enregistrement
                                          ? null
                                          : () {
                                              Navigator.pop(context);
                                            },

                                      icon: const Icon(Icons.close),
                                      label: const Text('Annuler'),

                                      style: OutlinedButton.styleFrom(
                                        foregroundColor:
                                            const Color(0xFF00695C),

                                        side: const BorderSide(
                                          color: Color(0xFF00695C),
                                        ),

                                        shape: RoundedRectangleBorder(
                                          borderRadius:
                                              BorderRadius.circular(15),
                                        ),
                                      ),
                                    ),
                                  ),

                                  const SizedBox(height: 25),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
    );
  }

  InputDecoration decorationChamp(
    String titre,
    IconData icone,
  ) {
    return InputDecoration(
      labelText: titre,

      prefixIcon: Icon(
        icone,
        color: const Color(0xFF00695C),
      ),

      filled: true,
      fillColor: Colors.white,

      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15),
      ),

      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15),
        borderSide: const BorderSide(
          color: Color(0xFFDCE4E8),
        ),
      ),

      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15),
        borderSide: const BorderSide(
          color: Color(0xFF00695C),
          width: 2,
        ),
      ),
    );
  }
}