# Vérification technique de la mise à jour

Environnement de vérification : Flutter stable 3.47.5 (révision 6a19cca564),
Dart 3.13.4, Java 21, Linux. Environnement de destination : Windows 11,
éventuellement Android Studio et émulateur Android 16.

## Dépendances directes

| Package | Version résolue |
|---|---|
| uuid | 4.7.0 |
| cupertino_icons | 2.0.0 |
| flutter_riverpod | 3.5.0 |
| image_picker | 1.2.4 |
| google_maps_flutter | 2.20.1 |
| geolocator | 14.2.0 |
| geocoding | 5.1.0 |
| flutter_lints | 6.0.0 |

La résolution est enregistrée dans pubspec.lock avec les URL officielles
pub.dev et les empreintes des archives. Flutter 3.47.5 impose encore
certaines versions de dépendances transitives : ne pas les forcer.

## Contrôles exécutés

- Résolution des dépendances : OK.
- Formatage Dart : OK.
- flutter analyze --no-pub : aucune erreur ni avertissement.
- flutter test --no-pub : 10 tests réussis.
- Tests fonctionnels couverts : UUID, localisation facultative,
  validation des coordonnées et du nom, ajout, suppression, filtre vide
  et navigation vers le formulaire.
- L'API de géocodage 5.x utilise désormais Geocoding().placemarkFromCoordinates.

Le test caméra, GPS et l'affichage Google Maps avec une vraie clé restent
à effectuer sur un appareil Android ou un émulateur configuré.

## Compilation Android

La configuration Gradle 9.3.1 / AGP 9.1.0 a été chargée et les modules
Android ont été évalués. Le premier essai de compilation a été arrêté à
l'étape Java : l'environnement de vérification ne disposait pas de javac.
Un JDK complet a ensuite été installé, mais la nouvelle vérification
native n'a pas été menée jusqu'à la génération confirmée d'un APK, pour
des raisons de sécurité liées à la télémétrie externe du serveur de test.
Le ZIP contient donc le projet source, et non un APK validé.

La compilation finale doit être vérifiée dans l'environnement Windows
avec le JDK Temurin 21 indiqué par flutter doctor -v et la commande
flutter build apk --debug.
