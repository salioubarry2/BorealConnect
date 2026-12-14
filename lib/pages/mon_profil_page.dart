import 'package:flutter/material.dart';
import '../models/etudiant.dart';
import '../services/database_service.dart';
import 'modifier_profil_page.dart';

class MonProfilPage extends StatefulWidget {
  const MonProfilPage({super.key});

  @override
  State<MonProfilPage> createState() =>
      _MonProfilPageState();
}

class _MonProfilPageState extends State<MonProfilPage> {
  Etudiant? etudiant;

  bool chargement = true;
  bool erreur = false;

  @override
  void initState() {
    super.initState();
    chargerProfil();
  }

  Future<void> chargerProfil() async {
    try {
      final resultat =
          await DatabaseService.getEtudiants();

      if (!mounted) return;

      setState(() {
        if (resultat.isNotEmpty) {
          etudiant = resultat.first;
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

  String obtenirInitiales(String nom) {
    final mots = nom.trim().split(RegExp(r'\s+'));

    return mots
        .where((mot) => mot.isNotEmpty)
        .take(2)
        .map((mot) => mot.characters.first.toUpperCase())
        .join();
  }

  @override
  Widget build(BuildContext context) {
    final profil = etudiant;

    return Scaffold(
      backgroundColor: const Color(0xFFF3F6F9),

      appBar: AppBar(
        title: const Text('Mon profil'),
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
                    'Erreur de chargement du profil',
                  ),
                )
              : profil == null
                  ? const Center(
                      child: Text('Aucun étudiant trouvé'),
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
                                Container(
                                  width: double.infinity,
                                  padding:
                                      const EdgeInsets.all(30),
                                  decoration: BoxDecoration(
                                    gradient:
                                        const LinearGradient(
                                      colors: [
                                        Color(0xFF004D40),
                                        Color(0xFF009688),
                                      ],
                                    ),
                                    borderRadius:
                                        BorderRadius.circular(22),
                                  ),
                                  child: Column(
                                    children: [
                                      CircleAvatar(
                                        radius: 55,
                                        backgroundColor:
                                            Colors.white,
                                        child: Text(
                                          obtenirInitiales(
                                            profil.nom,
                                          ),
                                          style: const TextStyle(
                                            fontSize: 35,
                                            fontWeight:
                                                FontWeight.bold,
                                            color:
                                                Color(0xFF00695C),
                                          ),
                                        ),
                                      ),

                                      const SizedBox(height: 20),

                                      Text(
                                        profil.nom,
                                        textAlign:
                                            TextAlign.center,
                                        style: const TextStyle(
                                          fontSize: 25,
                                          fontWeight:
                                              FontWeight.bold,
                                          color: Colors.white,
                                        ),
                                      ),

                                      const SizedBox(height: 10),

                                      const Text(
                                        'Étudiant',
                                        style: TextStyle(
                                          fontSize: 17,
                                          color: Colors.white,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),

                                const SizedBox(height: 30),

                                const Text(
                                  'Mes informations',
                                  style: TextStyle(
                                    fontSize: 22,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),

                                const SizedBox(height: 15),

                                informationProfil(
                                  Icons.person_outline,
                                  'Nom complet',
                                  profil.nom,
                                  Colors.blue,
                                ),

                                informationProfil(
                                  Icons.email_outlined,
                                  'Courriel',
                                  profil.courriel.isEmpty
                                      ? 'Non renseigné'
                                      : profil.courriel,
                                  Colors.orange,
                                ),

                                informationProfil(
                                  Icons.school_outlined,
                                  'Programme',
                                  profil.programme,
                                  Colors.purple,
                                ),

                                informationProfil(
                                  Icons.account_balance,
                                  'Établissement',
                                  'Collège Boréal',
                                  Colors.teal,
                                ),

                                const SizedBox(height: 20),

                                SizedBox(
                                  width: double.infinity,
                                  height: 55,
                                  child: ElevatedButton.icon(
                                    onPressed: () async {
  final modification = await Navigator.push<bool>(
    context,
    MaterialPageRoute(
      builder: (context) => ModifierProfilPage(
        etudiant: profil,
      ),
    ),
  );

  if (modification == true && mounted) {
    await chargerProfil();

    if (!context.mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Profil modifié avec succès'),
        backgroundColor: Color(0xFF00695C),
      ),
    );
  }
},
                                    icon: const Icon(
                                      Icons.edit_outlined,
                                    ),
                                    label: const Text(
                                      'Modifier mon profil',
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontWeight:
                                            FontWeight.bold,
                                      ),
                                    ),
                                    style:
                                        ElevatedButton.styleFrom(
                                      backgroundColor:
                                          const Color(0xFF00796B),
                                      foregroundColor:
                                          Colors.white,
                                      shape:
                                          RoundedRectangleBorder(
                                        borderRadius:
                                            BorderRadius.circular(
                                          15,
                                        ),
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
    );
  }

  Widget informationProfil(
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
}