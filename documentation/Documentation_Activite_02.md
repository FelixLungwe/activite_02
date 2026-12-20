# Documentation – Activité n°2

## Objectif

Créer une application mobile simple qui permet d'ajouter des endroits favoris,
de prendre une photo, de récupérer la localisation GPS et de consulter les
informations enregistrées. Le projet utilise l'architecture MVC et Riverpod v3 (Notifier et NotifierProvider).

## Architecture MVC

| Couche | Fichier | Responsabilité |
|---|---|---|
| Modèle (M) | modele/endroit.dart | Identifiant UUID, nom, image, coordonnées et adresse |
| Contrôleur (C) | providers/endroits_provider.dart | État global, validation, ajout et suppression |
| Vue (V) | vue/ajout_endroit.dart | Formulaire et validation de saisie |
| Vue (V) | vue/endroits_interface.dart | Accueil et recherche |
| Vue (V) | vue/endroit_detail.dart | Photo, nom, adresse, carte |
| Vue (V) | widgets/image_prise.dart | Capture et aperçu de la photo |
| Vue (V) | widgets/localisation_prise.dart | GPS, géocodage, aperçu de la carte |
| Vue (V) | widgets/endroits_list.dart | Liste et navigation |
| Entrée | main.dart | ProviderScope, thème et page d'accueil |

Les widgets de capture transmettent leurs résultats par callbacks au formulaire.
La vue appelle les méthodes du contrôleur par ref.read(endroitsProvider.notifier).
La création et la suppression modifient la liste globale en réaffectant state.
La vue principale observe cette liste avec ref.watch(endroitsProvider).
La recherche filtre uniquement la présentation sans modifier les données.

## Exemple d'utilisation

Ajouter « Musée national de Gitega », prendre une photo et demander la position.
La position réelle du téléphone (ou la position définie dans l'émulateur)
est transformée en adresse lorsqu'elle est disponible. Après enregistrement,
le nouvel endroit apparaît en tête de liste. Un appui affiche les détails.
Le nom et la photo sont obligatoires ; la localisation est facultative.

## Améliorations

- Recherche par nom, insensible aux majuscules et minuscules.
- Suppression par identifiant avec confirmation.
- Messages de succès et validation du formulaire.
- Gestion du refus des permissions, du GPS désactivé et de l'annulation caméra.
- Aucune position fictive en cas d'erreur : les coordonnées sont conservées
  si seul le géocodage échoue.
- Interface Material 3, aperçus arrondis et liste sous forme de cartes.
- Clé Google Maps retirée du code versionné.

## Exécution et tests

Voir le README à la racine et le scénario de tests manuels.
Le projet fournit des tests unitaires et des tests de widgets. Voir le README
pour les commandes de vérification. SQLite n’est pas inclus.
