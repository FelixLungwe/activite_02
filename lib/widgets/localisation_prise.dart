import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class LocalisationPrise extends StatefulWidget {
  const LocalisationPrise({
    super.key,
    required this.onLocalisationSelectionnee,
  });

  final void Function(double lat, double lng, String adresse)
  onLocalisationSelectionnee;

  @override
  State<LocalisationPrise> createState() => _LocalisationPriseState();
}

class _LocalisationPriseState extends State<LocalisationPrise> {
  double? _latitude;
  double? _longitude;
  String? _adresse;
  String? _erreur;
  bool _chargement = false;

  Future<void> _obtenirLocalisation() async {
    if (_chargement) return;
    setState(() {
      _chargement = true;
      _erreur = null;
    });
    try {
      if (!await Geolocator.isLocationServiceEnabled()) {
        if (mounted) {
          setState(() => _erreur = 'Activez le GPS dans les paramètres.');
        }
        return;
      }
      var permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }
      if (!mounted) return;
      if (permission == LocationPermission.deniedForever) {
        setState(
          () => _erreur =
              'Autorisez la localisation dans les paramètres de l’application.',
        );
        return;
      }
      if (permission == LocationPermission.denied) {
        setState(
          () => _erreur =
              'Permission refusée. Vous pouvez continuer sans localisation.',
        );
        return;
      }
      final position = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.high,
          timeLimit: Duration(seconds: 30),
        ),
      );
      if (!mounted) return;
      final lat = position.latitude;
      final lng = position.longitude;
      var adresse = '${lat.toStringAsFixed(4)}, ${lng.toStringAsFixed(4)}';

      try {
        final lieux = await Geocoding(locale: const Locale("fr"))
            .placemarkFromCoordinates(lat, lng)
            .timeout(const Duration(seconds: 10));
        if (lieux.isNotEmpty) {
          final lieu = lieux.first;
          final parties = [lieu.street, lieu.locality, lieu.country]
              .whereType<String>()
              .map((texte) => texte.trim())
              .where((texte) => texte.isNotEmpty)
              .toSet();
          if (parties.isNotEmpty) adresse = parties.join(', ');
        }
      } catch (_) {
        // En cas d’échec du géocodage, garder les coordonnées GPS.
      }
      if (!mounted) return;
      setState(() {
        _latitude = lat;
        _longitude = lng;
        _adresse = adresse;
      });
      widget.onLocalisationSelectionnee(lat, lng, adresse);
    } catch (_) {
      if (!mounted) return;
      setState(
        () => _erreur = 'Localisation indisponible. Réessayez ou continuez sans nouvelle position.',
      );
    } finally {
      if (mounted) setState(() => _chargement = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final aPosition = _latitude != null && _longitude != null;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (aPosition) ...[
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: SizedBox(
              height: 170,
              child: GoogleMap(
                key: ValueKey('$_latitude,$_longitude'),
                initialCameraPosition: CameraPosition(
                  target: LatLng(_latitude!, _longitude!),
                  zoom: 14,
                ),
                markers: {
                  Marker(
                    markerId: const MarkerId('endroit'),
                    position: LatLng(_latitude!, _longitude!),
                  ),
                },
                zoomControlsEnabled: false,
                myLocationButtonEnabled: false,
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(_adresse!, textAlign: TextAlign.center),
        ],
        if (_erreur != null)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Text(
              _erreur!,
              style: TextStyle(color: Theme.of(context).colorScheme.error),
            ),
          ),
        if (_chargement)
          const Center(child: CircularProgressIndicator())
        else
          OutlinedButton.icon(
            onPressed: _obtenirLocalisation,
            icon: const Icon(Icons.my_location),
            label: Text(
              aPosition
                  ? 'Actualiser la localisation'
                  : 'Obtenir ma localisation',
            ),
          ),
      ],
    );
  }
}
