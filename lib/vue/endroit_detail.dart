import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

import '../modele/endroit.dart';

class EndroitDetail extends StatelessWidget {
  const EndroitDetail({super.key, required this.endroit});

  final Endroit endroit;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(endroit.nom)),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            if (constraints.maxHeight < 520) {
              return ListView(
                children: [
                  _informations(context),
                  if (endroit.aLocalisation)
                    SizedBox(height: 240, child: _carte()),
                ],
              );
            }
            return Column(
              children: [
                _informations(context),
                if (endroit.aLocalisation) Expanded(child: _carte()),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _informations(BuildContext context) {
    return Column(
      children: [
        Image.file(
          endroit.image,
          width: double.infinity,
          height: 250,
          fit: BoxFit.cover,
          errorBuilder: (_, _, _) => const SizedBox(
            height: 250,
            child: Center(
              child: Icon(Icons.image_not_supported_outlined, size: 48),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Text(
                endroit.nom,
                style: Theme.of(context).textTheme.headlineSmall,
                textAlign: TextAlign.center,
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 8),
              Text(
                endroit.adresse ?? 'Localisation non renseignée',
                textAlign: TextAlign.center,
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _carte() {
    final position = LatLng(endroit.latitude!, endroit.longitude!);
    return GoogleMap(
      initialCameraPosition: CameraPosition(target: position, zoom: 14),
      markers: {
        Marker(
          markerId: MarkerId(endroit.id),
          position: position,
          infoWindow: InfoWindow(title: endroit.nom),
        ),
      },
      zoomControlsEnabled: true,
      myLocationButtonEnabled: false,
    );
  }
}
