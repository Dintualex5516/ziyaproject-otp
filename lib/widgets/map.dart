import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

class DummyMapScreen extends StatelessWidget {
  final void Function(String selectedLocation)? onLocationPicked;

  const DummyMapScreen({super.key, this.onLocationPicked});

  @override
  Widget build(BuildContext context) {
    const kottayamLatLng = LatLng(9.5916, 76.5222);
    const kottayamAddress = "Kottayam, Kerala, India";

    return Scaffold(
      appBar: AppBar(
        title: Text("Select Location"),
      ),
      body: Column(
        children: [
          Expanded(
            child: FlutterMap(
              options: MapOptions(
                initialCenter: kottayamLatLng,
                initialZoom: 13.0,
              ),
              children: [
                TileLayer(
                  urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                  userAgentPackageName: 'com.example.ziyaproject',
                ),
                MarkerLayer(
                  markers: [
                    Marker(
                      point: kottayamLatLng,
                      width: 40,
                      height: 40,
                      child: Icon(Icons.location_on, color: Colors.red, size: 40),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blueAccent,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: Text("Continue with this location",style: TextStyle(color:Colors.white),),
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text("Location Selected: $kottayamAddress")),
                  );
                  if (onLocationPicked != null) {
                    onLocationPicked!(kottayamAddress);
                  }
                  Navigator.pop(context);
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
