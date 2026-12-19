import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../modele/endroit.dart';
import '../providers/endroits_provider.dart';
import '../widgets/endroits_list.dart';
import 'ajout_endroit.dart';

class EndroitsInterface extends ConsumerWidget {
  const EndroitsInterface({super.key});

  Future<void> _ajouter(BuildContext context) async {
    final ajoute = await Navigator.of(context).push<bool>(
      MaterialPageRoute(builder: (_) => const AjoutEndroit()),
    );
    if (ajoute == true && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Endroit enregistré.')),
      );
    }
  }

  Future<void> _supprimer(
    BuildContext context,
    WidgetRef ref,
    Endroit endroit,
  ) async {
    final confirmer = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Supprimer cet endroit ?'),
        content: Text('Voulez-vous supprimer « ${endroit.nom} » ?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('Annuler'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text('Supprimer'),
          ),
        ],
      ),
    );
    if (confirmer != true || !context.mounted) return;
    ref.read(endroitsProvider.notifier).supprimerEndroit(endroit.id);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Endroit supprimé.')),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final endroits = ref.watch(endroitsProvider);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mes endroits préférés'),
        actions: [
          IconButton(
            tooltip: 'Ajouter un endroit',
            icon: const Icon(Icons.add),
            onPressed: () => _ajouter(context),
          ),
        ],
      ),
      body: SafeArea(
        child: _RechercheEndroits(
          endroits: endroits,
          onSupprimer: (endroit) => _supprimer(context, ref, endroit),
        ),
      ),
    );
  }
}

class _RechercheEndroits extends StatefulWidget {
  const _RechercheEndroits({
    required this.endroits,
    required this.onSupprimer,
  });

  final List<Endroit> endroits;
  final ValueChanged<Endroit> onSupprimer;

  @override
  State<_RechercheEndroits> createState() => _RechercheEndroitsState();
}

class _RechercheEndroitsState extends State<_RechercheEndroits> {
  String _recherche = '';

  @override
  Widget build(BuildContext context) {
    final terme = _recherche.trim().toLowerCase();
    final resultats = widget.endroits
        .where((endroit) => endroit.nom.toLowerCase().contains(terme))
        .toList();

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
          child: TextField(
            onChanged: (texte) => setState(() => _recherche = texte),
            decoration: const InputDecoration(
              hintText: 'Rechercher un endroit',
              prefixIcon: Icon(Icons.search),
              border: OutlineInputBorder(),
            ),
          ),
        ),
        Expanded(
          child: EndroitsList(
            endroits: resultats,
            rechercheActive: terme.isNotEmpty,
            onSupprimer: widget.onSupprimer,
          ),
        ),
      ],
    );
  }
}
