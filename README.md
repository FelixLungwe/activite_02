# Activité n°2 — Mes endroits préférés

DCLIC Advanced – Développement mobile approfondi. Application Android de
gestion d'endroits favoris : ajout avec nom et photo prise par la caméra,
localisation GPS facultative, géocodage inverse, carte Google Maps, liste,
recherche, consultation et suppression avec confirmation. Architecture MVC
et gestion d'état Riverpod (Notifier/NotifierProvider).

## Environnement de référence

| Composant | Version |
|---|---|
| Flutter stable | 3.47.5 |
| Dart | 3.13.4 |
| JDK utilisé par Gradle | 21 (Temurin compatible) |
| Cible JVM Java/Kotlin | 17 |
| Android Gradle Plugin | 9.1.0 |
| Gradle Wrapper | 9.3.1 |
| Kotlin Gradle Plugin | 2.4.0 |
| Android compile/target SDK | 36 (valeurs du SDK Flutter 3.47.5) |
| Android minimum SDK | 24 |
| Android NDK | 28.2.13676358 (valeur Flutter) |

Ces versions Android suivent le modèle officiel de Flutter 3.47.5. Les
options de compatibilité Gradle sont conservées pour les plugins. Le projet
ne force plus d'ancienne version de kotlin-stdlib. Riverpod passe de 2 à 3
en conservant le même modèle Notifier.

## Démarrer sous Windows

Décompresser l'archive dans un dossier local puis ouvrir un terminal à la
racine du projet (là où se trouve pubspec.yaml). Utiliser Flutter 3.47.5,
un SDK Android complet et un JDK 21. Si nécessaire, dans Android Studio >
SDK Manager, installer Android SDK Platform 36, Android SDK Build-Tools
36.0.0 et NDK (Side by side) 28.2.13676358.

```bat
flutter --version
flutter doctor -v
flutter clean
flutter pub get
flutter analyze
flutter test
flutter devices
flutter run -d emulator-5554
```

Remplacer emulator-5554 par l'identifiant affiché par flutter devices si
nécessaire. Visual Studio n'est requis que pour compiler les applications
Windows desktop, pas pour Android.

Pour générer un APK de test :

```bat
flutter build apk --debug
```

Le fichier produit sera build/app/outputs/flutter-apk/app-debug.apk.
Le téléchargement initial des packages, de Gradle et des artefacts Android
peut prendre plusieurs minutes. Le Gradle Wrapper est inclus. Ne pas
exécuter flutter create --overwrite sur ce projet.

## Configurer Google Maps

Une clé API personnelle est indispensable pour afficher les cartes.

1. Dans Google Cloud Console, activer **Maps SDK for Android**, configurer
   la facturation si requise et créer une clé API.
2. Restreindre la clé à l'application Android com.example.activite2 et au
   SHA-1 de la signature utilisée, ainsi qu'à Maps SDK for Android.
3. Après flutter pub get, ajouter la ligne suivante dans
   android/local.properties sans supprimer les propriétés existantes :

```properties
MAPS_API_KEY=VOTRE_CLE_API_ICI
```

Ou bien, depuis CMD (session courante) :

```bat
set "MAPS_API_KEY=VOTRE_CLE_API_ICI"
flutter run -d emulator-5554
```

Alternative PowerShell :

```powershell
$env:MAPS_API_KEY = "VOTRE_CLE_API_ICI"
flutter run -d emulator-5554
```

Remplacer la valeur d'exemple par sa propre clé. Ne pas publier la clé.
Elle est injectée dans le manifeste à la compilation ; une clé Android est
présente dans l'APK : les restrictions Google Cloud sont indispensables.
Sans clé valide, l'application peut démarrer et utiliser les fonctions
hors carte, mais Google Maps ne pourra pas afficher les tuiles.

Pour afficher le SHA-1 de la signature debug depuis CMD, après flutter pub get :

```bat
cd android
gradlew.bat signingReport
cd ..
```

## Utilisation

1. Appuyer sur + et saisir le nom de l'endroit.
2. Prendre une photo avec la caméra.
3. Si souhaité, obtenir la localisation GPS et l'adresse.
4. Enregistrer, puis ouvrir l'endroit depuis la liste pour ses détails.
5. Rechercher par nom et supprimer un endroit avec confirmation.

Sur émulateur : Extended Controls > Location > définir une position
simulée. Utiliser de préférence une image Android avec Google APIs.
Autoriser la localisation et la caméra au moment de leur utilisation.
En cas d'échec de géocodage, les coordonnées sont conservées.

## Architecture

- lib/modele/ : modèle des données (M).
- lib/providers/ : contrôleur de liste et gestion d'état Riverpod (C).
- lib/vue/ et lib/widgets/ : interfaces et composants (V).
- test/ : tests unitaires et de widgets.
- documentation/ : guide MVC, scénario de test et schéma.

## Périmètre

Comme dans l'activité d'origine, les endroits sont conservés en mémoire
durant la session. SQLite et la copie durable des photos ne sont pas
implémentées : fermer totalement l'application réinitialise la liste.
Android est la plateforme cible ; les autres dossiers ont été conservés
sans prétendre à une prise en charge des fonctionnalités natives sur ces
plateformes.
