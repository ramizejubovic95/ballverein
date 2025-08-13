import 'package:flutter/material.dart';
import 'package:pauliverein/locations_page.dart';

class LocationDetailsPage extends StatelessWidget {
  final Location location;
  const LocationDetailsPage({super.key, required this.location});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(location.name)),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Adresse: ${location.address}"),
              SizedBox(height: 10),
              Text("Personen:"),
              ...location.persons.map(
                (p) => Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(child: Text(p.name)),
                    Checkbox(value: p.isChecked, onChanged: null),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
