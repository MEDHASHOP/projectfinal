import 'package:flutter/material.dart';
import '../modele/redacteur.dart';
import '../service/databasemanager.dart';

class RedacteurInterface extends StatefulWidget {
  const RedacteurInterface({super.key});

  @override
  State<RedacteurInterface> createState() => _RedacteurInterfaceState();
}

class _RedacteurInterfaceState extends State<RedacteurInterface> {
  final _nomController = TextEditingController();
  final _prenomController = TextEditingController();
  final _emailController = TextEditingController();

  late Future<List<Redacteur>> _redacteursFuture;

  @override
  void initState() {
    super.initState();
    // Charger les rédacteurs dès l’initialisation
    _refreshRedacteursList();
  }

  void _refreshRedacteursList() {
    setState(() {
      _redacteursFuture = DatabaseManager.instance.getAllRedacteurs();
    });
  }

  void _ajouterRedacteur() async {
    if (_nomController.text.isEmpty ||
        _prenomController.text.isEmpty ||
        _emailController.text.isEmpty) {
      _showMessage('Veuillez remplir tous les champs.');
      return;
    }

    Redacteur nouveau = Redacteur.sansId(
      nom: _nomController.text.trim(),
      prenom: _prenomController.text.trim(),
      email: _emailController.text.trim(),
    );

    await DatabaseManager.instance.insertRedacteur(nouveau);

    // Réinitialiser les champs
    _nomController.clear();
    _prenomController.clear();
    _emailController.clear();

    // Rafraîchir la liste
    _refreshRedacteursList();
  }

  void _modifierRedacteur(Redacteur redacteur) async {
    // Pré-remplir les contrôleurs avec les données du rédacteur
    _nomController.text = redacteur.nom;
    _prenomController.text = redacteur.prenom;
    _emailController.text = redacteur.email;

    await showDialog(
      context: context,
      builder: (ctx) {
        return AlertDialog(
          title: const Text('Modifier le rédacteur'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: _nomController,
                decoration: const InputDecoration(labelText: 'Nom'),
              ),
              TextField(
                controller: _prenomController,
                decoration: const InputDecoration(labelText: 'Prénom'),
              ),
              TextField(
                controller: _emailController,
                decoration: const InputDecoration(labelText: 'Email'),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(),
              child: const Text('Annuler'),
            ),
            ElevatedButton(
              onPressed: () async {
                if (_nomController.text.isEmpty ||
                    _prenomController.text.isEmpty ||
                    _emailController.text.isEmpty) {
                  _showMessage('Tous les champs sont requis.');
                  return;
                }

                redacteur.nom = _nomController.text.trim();
                redacteur.prenom = _prenomController.text.trim();
                redacteur.email = _emailController.text.trim();

                await DatabaseManager.instance.updateRedacteur(redacteur);
                _refreshRedacteursList();
                Navigator.of(ctx).pop();
                // Réinitialiser les champs après modification
                _nomController.clear();
                _prenomController.clear();
                _emailController.clear();
              },
              child: const Text('Enregistrer'),
            ),
          ],
        );
      },
    );
  }

  void _confirmerSuppression(Redacteur redacteur) async {
    await showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Confirmation'),
        content: Text(
          'Voulez-vous vraiment supprimer ${redacteur.nom} ${redacteur.prenom} ?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('Annuler'),
          ),
          ElevatedButton(
            onPressed: () async {
              await DatabaseManager.instance.deleteRedacteur(redacteur.id!);
              _refreshRedacteursList();
              Navigator.of(ctx).pop();
            },
            child: const Text('Supprimer'),
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
          ),
        ],
      ),
    );
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Gestion des Rédacteurs')),
      body: Column(
        children: [
          // Formulaire d'ajout
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                TextField(
                  controller: _nomController,
                  decoration: const InputDecoration(labelText: 'Nom'),
                ),
                TextField(
                  controller: _prenomController,
                  decoration: const InputDecoration(labelText: 'Prénom'),
                ),
                TextField(
                  controller: _emailController,
                  decoration: const InputDecoration(labelText: 'Email'),
                ),
                const SizedBox(height: 16),
                ElevatedButton.icon(
                  onPressed: _ajouterRedacteur,
                  icon: const Icon(Icons.add),
                  label: const Text('Ajouter un Rédacteur'),
                ),
              ],
            ),
          ),
          const Divider(),
          // Liste des rédacteurs
          Expanded(
            child: FutureBuilder<List<Redacteur>>(
              future: _redacteursFuture,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (snapshot.hasError) {
                  return Center(child: Text('Erreur : ${snapshot.error}'));
                }
                final redacteurs = snapshot.data ?? [];

                if (redacteurs.isEmpty) {
                  return const Center(
                    child: Text('Aucun rédacteur enregistré.'),
                  );
                }

                return ListView.builder(
                  itemCount: redacteurs.length,
                  itemBuilder: (context, index) {
                    final redacteur = redacteurs[index];
                    return Card(
                      margin: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      child: ListTile(
                        title: Text('${redacteur.nom} ${redacteur.prenom}'),
                        subtitle: Text(redacteur.email),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              icon: const Icon(Icons.edit, color: Colors.blue),
                              onPressed: () => _modifierRedacteur(redacteur),
                            ),
                            IconButton(
                              icon: const Icon(Icons.delete, color: Colors.red),
                              onPressed: () => _confirmerSuppression(redacteur),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
