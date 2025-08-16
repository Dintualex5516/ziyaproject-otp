import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:shimmer/shimmer.dart';

class LocationSelectorPage extends StatefulWidget {
  final String initial;
  const LocationSelectorPage({Key? key, this.initial = 'KOTTAYAM'}) : super(key: key);
  @override
  _LocationSelectorPageState createState() => _LocationSelectorPageState();
}

class _LocationSelectorPageState extends State<LocationSelectorPage> {
  String _selected = '';
  bool _loading = true;
  final Map<String, LatLng> _coords = {
    'KOTTAYAM': LatLng(9.5916, 76.5222),
    'ERNAKULAM': LatLng(9.9816, 76.2999),
    'THIRUVANANTHAPURAM': LatLng(8.5241, 76.9366),
  };

  @override
  void initState() {
    super.initState();
    _selected = widget.initial;
    _simulateLoad();
  }

  Future<void> _simulateLoad() async {
    await Future.delayed(Duration(milliseconds: 800));
    setState(() => _loading = false);
  }

  void _pickCity(String city) {
    setState(() {
      _selected = city;
      _loading = true;
    });
    _simulateLoad();
  }

  @override
  Widget build(BuildContext context) {
    final center = _coords[_selected]!;
    return Scaffold(
      appBar: AppBar(title: Text('Select Location')),
      body: Column(children: [
        Expanded(
          child: FlutterMap(
            options: MapOptions(center: center, zoom: 10),
            children: [
              TileLayer(
                urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                userAgentPackageName: 'com.example.ziyaproject',
              ),
              MarkerLayer(markers: [
                Marker(
                  width: 40,
                  height: 40,
                  point: center,
                  child: Icon(Icons.location_pin, color: Colors.red, size: 40),
                ),
              ]),
            ],
          ),
        ),
        SizedBox(height: 8),
        Text('Select location manually:'),
        Wrap(
          spacing: 8,
          children: _coords.keys.map((city) {
            return ChoiceChip(
  label: Text(city),
  selected: city == _selected,
  onSelected: (_) => _pickCity(city),
  selectedColor: Colors.blue, 
  backgroundColor: Colors.grey[200], 
  labelStyle: TextStyle(
    color: city == _selected ? Colors.white : Colors.black,
  ),
);
          }).toList(),
        ),
        SizedBox(height: 12),
        Container(
          height: 150,
          margin: EdgeInsets.symmetric(horizontal: 16),
          child: _loading
              ? Shimmer.fromColors(
                  baseColor: Colors.grey.shade300,
                  highlightColor: Colors.grey.shade100,
                  child: Container(color: Colors.white, width: double.infinity),
                )
              : ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.asset(
                    'assets/banners/${_selected.toLowerCase()}.jpg',
                    fit: BoxFit.cover,
                  ),
                ),
        ),
        SizedBox(height: 8),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: SizedBox(
            width: double.infinity,
            child:ElevatedButton(
  onPressed: () => Navigator.pop(context, _selected),
  style: ElevatedButton.styleFrom(
    backgroundColor: Colors.blue,      
    foregroundColor: Colors.white,    
  ),
  child: Text('Proceed', style: TextStyle(fontSize: 16)),
),
          ),
        ),
        SizedBox(height: 16),
      ]),
    );
  }
}
