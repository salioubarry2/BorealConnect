import 'package:flutter/material.dart';

class AccueilPage extends StatelessWidget {
  const AccueilPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            child: Column(
              children: [
                const SizedBox(height: 40),

                const Text(
                  'BORÉAL',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 25),

                const Text(
                  'Accueil',
                  style: TextStyle(fontSize: 20),
                ),

                const SizedBox(height: 25),

                const Text(
                  'Bienvenue, Saliou !',
                  style: TextStyle(fontSize: 17),
                ),

                const SizedBox(height: 60),

                boutonMenu(
                  'Tableau de bord',
                  Icons.bar_chart,
                  () {},
                ),

                const SizedBox(height: 35),

                boutonMenu(
                  'Mes cours',
                  Icons.menu_book,
                  () {},
                ),

                const SizedBox(height: 35),

                boutonMenu(
                  'Mes travaux',
                  Icons.folder,
                  () {},
                ),

                const SizedBox(height: 35),

                boutonMenu(
                  'Mon profil',
                  Icons.person,
                  () {},
                ),

                const SizedBox(height: 70),

                const Text(
                  'Votre espace étudiant',
                  style: TextStyle(fontSize: 16),
                ),

                const SizedBox(height: 15),

                const Text(
                  'pour suivre vos cours et vos travaux',
                  style: TextStyle(fontSize: 16),
                ),

                const SizedBox(height: 60),

                const Divider(),

                const Text(
                  'BorealConnect',
                  style: TextStyle(color: Colors.grey),
                ),

                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget boutonMenu(
    String titre,
    IconData icone,
    VoidCallback action,
  ) {
    return SizedBox(
      width: 270,
      height: 50,
      child: ElevatedButton.icon(
        onPressed: action,
        icon: Icon(icone),
        label: Text(titre),
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFFE0F2B6),
          foregroundColor: Colors.black87,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(4),
          ),
        ),
      ),
    );
  }
}