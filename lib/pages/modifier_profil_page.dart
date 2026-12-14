import 'package:flutter/material.dart';
import '../models/etudiant.dart';
import '../services/database_service.dart';

class ModifierProfilPage extends StatefulWidget {
  final Etudiant etudiant;

  const ModifierProfilPage({
    super.key,
    required this.etudiant,
  });

  @override
  State<ModifierProfilPage> createState() =>
      _ModifierProfilPageState();
}

class _ModifierProfilPageState
    extends State<ModifierProfilPage> {
  final formulaire = GlobalKey<FormState>();

  late TextEditingController nomController;
  late TextEditingController courrielController;
  late TextEditingController programmeController;

  bool enregistrement = false;

  @override
  void initState() {
    super.initState();

    nomController = TextEditingController(
      text: widget.etudiant.nom,
    );

    courrielController = TextEditingController(
      text: widget.etudiant.courriel,
    );

    programmeController = TextEditingController(
      text: widget.etudiant.programme,
    );
  }

  @override
  void dispose() {
    nomController.dispose();
    courrielController.dispose();
    programmeController.dispose();
    super.dispose();
  }

  Future<void> enregistrerProfil() async {
    if (enregistrement) return;

    if (!formulaire.currentState!.validate()) {
      return;
    }

    setState(() {
      enregistrement = true;
    });

    try {
      final etudiantModifie = Etudiant(
        id: widget.etudiant.id,
        nom: nomController.text.trim(),
        courriel: courrielController.text.trim(),
        programme: programmeController.text.trim(),
      );

      final resultat = await DatabaseService
          .modifierEtudiant(etudiantModifie);

      if (!mounted) return;

      if (resultat == 1) {
        Navigator.pop(context, true);
      } else {
        throw Exception('Étudiant introuvable');
      }
    } catch (e) {
      if (!mounted) return;

      setState(() {
        enregistrement = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Impossible de modifier le profil.',
          ),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F6F9),

      appBar: AppBar(
        title: const Text('Modifier mon profil'),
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
              padding: const EdgeInsets.all(22),

              child: Form(
                key: formulaire,

                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.stretch,

                  children: [
                    const SizedBox(height: 15),

                    const CircleAvatar(
                      radius: 45,
                      backgroundColor: Color(0xFFE0F2F1),
                      child: Icon(
                        Icons.manage_accounts_rounded,
                        size: 48,
                        color: Color(0xFF00695C),
                      ),
                    ),

                    const SizedBox(height: 18),

                    const Text(
                      'Mes informations personnelles',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 23,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF19332F),
                      ),
                    ),

                    const SizedBox(height: 8),

                    const Text(
                      'Modifiez vos informations puis enregistrez.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.black54,
                        fontSize: 15,
                      ),
                    ),

                    const SizedBox(height: 30),

                    champTexte(
                      'Nom complet',
                      Icons.person_outline,
                      nomController,
                    ),

                    const SizedBox(height: 20),

                    champTexte(
                      'Courriel',
                      Icons.email_outlined,
                      courrielController,
                      courriel: true,
                    ),

                    const SizedBox(height: 20),

                    champTexte(
                      'Programme',
                      Icons.school_outlined,
                      programmeController,
                    ),

                    const SizedBox(height: 35),

                    SizedBox(
                      height: 55,

                      child: ElevatedButton.icon(
                        onPressed: enregistrement
                            ? null
                            : enregistrerProfil,

                        icon: enregistrement
                            ? const SizedBox(
                                width: 20,
                                height: 20,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                ),
                              )
                            : const Icon(Icons.save_outlined),

                        label: Text(
                          enregistrement
                              ? 'Enregistrement...'
                              : 'Enregistrer les modifications',
                        ),

                        style: ElevatedButton.styleFrom(
                          backgroundColor:
                              const Color(0xFF00695C),
                          foregroundColor: Colors.white,
                          elevation: 2,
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

  Widget champTexte(
    String titre,
    IconData icone,
    TextEditingController controller, {
    bool courriel = false,
  }) {
    return TextFormField(
      controller: controller,
      enabled: !enregistrement,

      keyboardType: courriel
          ? TextInputType.emailAddress
          : TextInputType.text,

      decoration: InputDecoration(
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
      ),

      validator: (valeur) {
        if (valeur == null || valeur.trim().isEmpty) {
          return 'Ce champ est obligatoire';
        }

        if (courriel) {
          final format = RegExp(
            r'^[^@\s]+@[^@\s]+\.[^@\s]+$',
          );

          if (!format.hasMatch(valeur.trim())) {
            return 'Adresse courriel invalide';
          }
        }

        return null;
      },
    );
  }
}