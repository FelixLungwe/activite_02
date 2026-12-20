import 'package:flutter/material.dart';

import '../modele/endroit.dart';
import '../vue/endroit_detail.dart';

class EndroitsList extends StatelessWidget {
  const EndroitsList({
    super.key,
    required this.endroits,
    this.rechercheActive = false,
    this.onSupprimer,
  });

  final List<Endroit> endroits;
  final bool rechercheActive;
  final ValueChanged<Endroit>? onSupprimer;

  @override
  Widget build(BuildContext context) {
    if (endroits.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.place_outlined,
                size: 64,
                color: Theme.of(context).colorScheme.primary,
              ),
              const SizedBox(height: 16),
              Text(
                rechercheActive
                    ? 'Aucun résultat.'
                    : 'Aucun endroit favori pour le moment.',
                textAlign: TextAlign.center,
              ),
              if (!rechercheActive) ...[
                const SizedBox(height: 8),
                const Text(
                  'Appuyez sur + pour en ajouter un.',
                  textAlign: TextAlign.center,
                ),
              ],
            ],
          ),
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(12, 0, 12, 16),
      itemCount: endroits.length,
      itemBuilder: (context, index) {
        final endroit = endroits[index];
        return Card(
          key: ValueKey(endroit.id),
          margin: const EdgeInsets.only(bottom: 8),
          child: ListTile(
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 6,
            ),
            leading: CircleAvatar(
              radius: 26,
              child: ClipOval(
                child: Image.file(
                  endroit.image,
                  width: 52,
                  height: 52,
                  fit: BoxFit.cover,
                  errorBuilder: (_, _, _) =>
                      const Icon(Icons.image_not_supported_outlined),
                ),
              ),
            ),
            title: Text(
              endroit.nom,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            subtitle: Text(
              endroit.adresse ?? 'Localisation non renseignée',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            trailing: onSupprimer == null
                ? const Icon(Icons.chevron_right)
                : IconButton(
                    tooltip: 'Supprimer ${endroit.nom}',
                    icon: const Icon(Icons.delete_outline),
                    onPressed: () => onSupprimer!(endroit),
                  ),
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) => EndroitDetail(endroit: endroit),
              ),
            ),
          ),
        );
      },
    );
  }
}
