# Activité n°2 — Mes endroits préférés

DCLIC Advanced – Développement mobile approfondi. Application Flutter Android
de gestion d'endroits favoris : ajout par nom et photo prise avec la caméra,
localisation GPS facultative, carte Google Maps, liste et détails.

## Prérequis

- Flutter stable compatible avec Dart 3.9.2 ou ultérieur (Flutter 3.35+).
- Android Studio, Android SDK, Java 17, VS Code (facultatif).
- Téléphone Android ou émulateur avec Google APIs, caméra et GPS.
- Connexion Internet et clé personnelle Google Maps (Maps SDK for Android activé
  dans Google Cloud, avec configuration de facturation si requise).

## Installation sous Windows (PowerShell)

Décompresser le ZIP, ouvrir le dossier `Activite_02` dans VS Code puis :

```powershell
flutter doctor
flutter pub get
flutter devices
```

Riverpod est volontairement limité à la version 2.x, conformément au sujet.
Le fichier pubspec.lock sera généré par `flutter pub get`.
Si les scripts du wrapper Gradle, absents de l'archive de départ, ne sont pas
générés automatiquement lors du lancement, exécuter
`flutter create --platforms=android .` (sans --overwrite), puis vérifier
que la configuration Maps personnalisée ci-dessous est toujours présente.

## Configurer Google Maps

1. Dans Google Cloud Console, créer ou sélectionner un projet.
2. Activer **Maps SDK for Android** et créer une clé API.
3. Restreindre la clé à Android (application `com.example.activite2` et SHA-1 de
   la signature utilisée), et à Maps SDK for Android.
4. Ajouter la ligne suivante au fichier `android/local.properties` (ne pas
   effacer flutter.sdk ou sdk.dir), ou utiliser une variable d'environnement.
   Le fichier est ignoré par Git.

```properties
MAPS_API_KEY=VOTRE_CLE_API_ICI
```

Alternative PowerShell, valable pour la session en cours :

```powershell
$env:MAPS_API_KEY = "VOTRE_CLE_API_ICI"
flutter run
```

Remplacer le texte d'exemple par sa propre clé. Ne pas publier la clé.
Le manifeste Android utilise un placeholder injecté par Gradle. Une clé Android
est incorporée à l'APK : les restrictions Google Cloud restent nécessaires.
Sans clé valide, la carte peut ne pas s'afficher correctement.

## Lancer et vérifier

```powershell
flutter clean
flutter pub get
dart format lib test
flutter analyze
flutter test
flutter run
```

Sur émulateur : Extended Controls > Location > définir une position simulée.
Sur appareil réel : activer la localisation et autoriser l'accès à la position.
L'autorisation est demandée au moment de l'utilisation du widget GPS.
En cas d'échec GPS, aucune coordonnée fictive n'est enregistrée.

## Utilisation

1. Appuyer sur **+**.
2. Saisir un nom et prendre une photo avec la caméra.
3. Si souhaité, obtenir la localisation : GPS, adresse et mini-carte.
4. Enregistrer, puis ouvrir l'endroit depuis la liste pour ses détails.
5. Rechercher par nom et supprimer un endroit avec confirmation.

## Architecture et documentation

- `lib/modele/` : données (M).
- `lib/providers/` : contrôleur de la liste et gestion d'état Riverpod (C).
- `lib/vue/` et `lib/widgets/` : interfaces et composants (V).
- `test/` : tests unitaires et de widgets.
- `documentation/` : guide MVC, scénario de test et schéma.

## Limites assumées

Conformément au périmètre de base du cours, les endroits sont en mémoire pendant
la session. SQLite et la copie durable des photos sont une extension facultative
non implémentée : fermer totalement l'application réinitialise la liste.
La cible évaluée est Android ; les autres dossiers de plateforme proviennent
du projet initial et ne sont pas configurés ni validés pour cette activité.
Le SDK Flutter n'est pas disponible dans l'environnement de préparation :
les commandes d'analyse, les tests et la capture réelle doivent être exécutés
sur la machine de développement avant le dépôt final.
