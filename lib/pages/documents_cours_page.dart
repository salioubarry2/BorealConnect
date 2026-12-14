import 'package:flutter/material.dart';
import '../models/cours.dart';

class DocumentsCoursPage extends StatelessWidget {
  final Cours cours;

  const DocumentsCoursPage({
    super.key,
    required this.cours,
  });

  List<Map<String, String>> obtenirDocuments() {
    switch (cours.nom.trim().toLowerCase()) {
      case 'réseautique':
        return [
          {
            'titre': 'Introduction aux VLAN',
            'description': 'Segmentation des réseaux locaux',
            'contenu':
                'Un VLAN est un réseau local virtuel qui permet '
                'de séparer logiquement des équipements sur un '
                'même réseau physique.\n\n'
                'Les VLAN permettent de mieux organiser les '
                'équipements et de limiter les domaines de diffusion.\n\n'
                'Exemple :\n'
                '• VLAN 10 : Administration\n'
                '• VLAN 20 : Étudiants\n'
                '• VLAN 30 : Enseignants\n\n'
                'La communication entre différents VLAN nécessite '
                'un équipement capable de réaliser du routage.',
          },
          {
            'titre': 'Adressage IPv4',
            'description': 'Adresses IP et masques de réseau',
            'contenu':
                'Une adresse IPv4 permet d’identifier une interface '
                'réseau. Elle est composée de 32 bits répartis '
                'en quatre octets.\n\n'
                'Exemple :\n'
                'Adresse IP : 192.168.1.10\n'
                'Masque : 255.255.255.0\n'
                'Passerelle : 192.168.1.1\n\n'
                'Le masque permet de distinguer la partie réseau '
                'de la partie hôte.\n\n'
                'Dans cet exemple, le réseau est 192.168.1.0/24.',
          },
        ];

      case 'base de données':
        return [
          {
            'titre': 'Introduction au SQL',
            'description': 'Manipulation des données relationnelles',
            'contenu':
                'SQL est un langage utilisé pour interagir avec '
                'les bases de données relationnelles.\n\n'
                'Les principales commandes sont :\n\n'
                '• SELECT : consulter les données\n'
                '• INSERT : ajouter des données\n'
                '• UPDATE : modifier des données\n'
                '• DELETE : supprimer des données\n\n'
                'Exemple de requête :\n\n'
                'SELECT nom, courriel\n'
                'FROM etudiants;\n\n'
                'Cette requête affiche le nom et le courriel '
                'des étudiants.',
          },
          {
            'titre': 'Clés primaires et étrangères',
            'description': 'Relations entre les tables',
            'contenu':
                'Une clé primaire permet d’identifier chaque '
                'enregistrement de manière unique.\n\n'
                'Une clé étrangère permet de référencer un '
                'enregistrement dans une autre table.\n\n'
                'Exemple dans BoréalConnect :\n\n'
                '• Table cours : id\n'
                '• Table travaux : coursId\n\n'
                'La colonne coursId référence la colonne id '
                'de la table cours.\n\n'
                'Cette relation permet d’associer plusieurs '
                'travaux à un même cours.',
          },
        ];

      case 'développement':
        return [
          {
            'titre': 'Introduction à Flutter',
            'description': 'Développement d’applications multiplateformes',
            'contenu':
                'Flutter est un framework de développement '
                'permettant de créer des applications mobiles, '
                'web et de bureau avec le langage Dart.\n\n'
                'Une application Flutter est composée de widgets.\n\n'
                'Principaux éléments :\n\n'
                '• MaterialApp : configuration de l’application\n'
                '• Scaffold : structure d’une page\n'
                '• AppBar : barre supérieure\n'
                '• Text : affichage du texte\n'
                '• Icon : affichage des icônes\n\n'
                'La fonction main() constitue le point d’entrée '
                'de l’application.',
          },
          {
            'titre': 'Les widgets Flutter',
            'description': 'StatelessWidget et StatefulWidget',
            'contenu':
                'Un widget représente une partie de '
                'l’interface utilisateur.\n\n'
                'StatelessWidget\n\n'
                'Ce widget ne possède pas d’état interne mutable. '
                'Il convient aux interfaces qui dépendent '
                'des informations reçues.\n\n'
                'StatefulWidget\n\n'
                'Ce widget possède un état qui peut évoluer '
                'pendant l’utilisation de l’application.\n\n'
                'La méthode setState() permet de demander '
                'la reconstruction de l’interface après une '
                'modification de cet état.\n\n'
                'Exemple : actualiser la liste des travaux '
                'après un ajout.',
          },
        ];

      default:
        return [];
    }
  }

  Color couleurCours() {
    switch (cours.nom.trim().toLowerCase()) {
      case 'réseautique':
        return const Color(0xFF2563EB);

      case 'base de données':
        return const Color(0xFF7C3AED);

      case 'développement':
        return const Color(0xFF00796B);

      default:
        return const Color(0xFF00695C);
    }
  }

  @override
  Widget build(BuildContext context) {
    final documents = obtenirDocuments();
    final couleur = couleurCours();

    return Scaffold(
      backgroundColor: const Color(0xFFF3F6F9),

      appBar: AppBar(
        title: const Text('Documents du cours'),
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
                crossAxisAlignment: CrossAxisAlignment.stretch,

                children: [
                  Container(
                    padding: const EdgeInsets.all(25),

                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [
                          Color(0xFF00695C),
                          Color(0xFF00897B),
                        ],
                      ),

                      borderRadius: BorderRadius.circular(22),
                    ),

                    child: Column(
                      children: [
                        const Icon(
                          Icons.folder_open_rounded,
                          size: 55,
                          color: Colors.white,
                        ),

                        const SizedBox(height: 15),

                        Text(
                          cours.nom,
                          textAlign: TextAlign.center,

                          style: const TextStyle(
                            fontSize: 25,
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

                        const SizedBox(height: 18),

                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 8,
                          ),

                          decoration: BoxDecoration(
                            color: const Color(0x33FFFFFF),
                            borderRadius: BorderRadius.circular(20),
                          ),

                          child: Text(
                            '${documents.length} documents disponibles',

                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 28),

                  const Text(
                    'Ressources pédagogiques',

                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF19332F),
                    ),
                  ),

                  const SizedBox(height: 8),

                  const Text(
                    'Sélectionnez un document pour le consulter.',

                    style: TextStyle(
                      fontSize: 15,
                      color: Colors.black54,
                    ),
                  ),

                  const SizedBox(height: 20),

                  if (documents.isEmpty)
                    const Card(
                      child: Padding(
                        padding: EdgeInsets.all(25),

                        child: Text(
                          'Aucun document disponible.',
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),

                  for (int i = 0; i < documents.length; i++)
                    carteDocument(
                      documents[i],
                      couleur,
                      i + 1,
                    ),

                  const SizedBox(height: 20),

                  Container(
                    padding: const EdgeInsets.all(16),

                    decoration: BoxDecoration(
                      color: const Color(0xFFE0F2F1),
                      borderRadius: BorderRadius.circular(15),
                    ),

                    child: const Row(
                      children: [
                        Icon(
                          Icons.info_outline,
                          color: Color(0xFF00695C),
                        ),

                        SizedBox(width: 12),

                        Expanded(
                          child: Text(
                            'Ces fiches de révision sont intégrées '
                            'dans BoréalConnect.',

                            style: TextStyle(
                              color: Color(0xFF00695C),
                              fontSize: 14,
                            ),
                          ),
                        ),
                      ],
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

  Widget carteDocument(
    Map<String, String> document,
    Color couleur,
    int numero,
  ) {
    return Card(
      color: Colors.white,
      elevation: 1,

      margin: const EdgeInsets.only(bottom: 16),

      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
      ),

      clipBehavior: Clip.antiAlias,

      child: ExpansionTile(
        tilePadding: const EdgeInsets.all(16),

        childrenPadding: const EdgeInsets.fromLTRB(
          20,
          0,
          20,
          22,
        ),

        leading: Container(
          padding: const EdgeInsets.all(12),

          decoration: BoxDecoration(
            color: couleur.withAlpha(25),
            borderRadius: BorderRadius.circular(13),
          ),

          child: Icon(
            Icons.description_outlined,
            color: couleur,
            size: 28,
          ),
        ),

        title: Text(
          document['titre']!,

          style: const TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.bold,
            color: Color(0xFF19332F),
          ),
        ),

        subtitle: Padding(
          padding: const EdgeInsets.only(top: 6),

          child: Text(
            document['description']!,

            style: const TextStyle(
              fontSize: 14,
              color: Colors.black54,
            ),
          ),
        ),

        iconColor: couleur,

        children: [
          const Divider(),

          const SizedBox(height: 12),

          Align(
            alignment: Alignment.centerLeft,

            child: Text(
              'Fiche de révision $numero',

              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: couleur,
                fontSize: 17,
              ),
            ),
          ),

          const SizedBox(height: 15),

          Align(
            alignment: Alignment.centerLeft,

            child: SelectableText(
              document['contenu']!,

              style: const TextStyle(
                fontSize: 16,
                height: 1.6,
                color: Color(0xFF263238),
              ),
            ),
          ),
        ],
      ),
    );
  }
}