import 'package:flutter/material.dart';
import 'stations.dart';
import 'route_calculator.dart';

class MetroHomePage extends StatefulWidget {
  const MetroHomePage({super.key});

  @override
  State<MetroHomePage> createState() => _MetroHomePageState();
}

class _MetroHomePageState extends State<MetroHomePage> {
  String? startStation;
  String? endStation;
  String routeDetails = '';

  void _showRoute() {
    if (startStation != null && endStation != null) {
      setState(() {
        routeDetails = RouteCalculator.calculateRouteDetailsText(
          startStation!,
          endStation!,
        );
      });
    }
  }

  String stationWithLine(String name) {
    final station = allStations.firstWhere((s) => s.name == name);
    return "${station.name} - ${station.line}";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Cairo Metro")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            DropdownButton<String>(
              hint: const Text("Choose starting station"),
              value: startStation,
              isExpanded: true,
              items: allStations
                  .where((s) => s.name != endStation)
                  .map(
                    (s) => DropdownMenuItem(
                      value: s.name,
                      child: Text(stationWithLine(s.name)),
                    ),
                  )
                  .toList(),
              onChanged: (value) => setState(() => startStation = value),
            ),
            const SizedBox(height: 16),
            DropdownButton<String>(
              hint: const Text("Choose the end station"),
              value: endStation,
              isExpanded: true,
              items: allStations
                  .where((s) => s.name != startStation)
                  .map(
                    (s) => DropdownMenuItem(
                      value: s.name,
                      child: Text(stationWithLine(s.name)),
                    ),
                  )
                  .toList(),
              onChanged: (value) => setState(() => endStation = value),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: (startStation != null && endStation != null)
                  ? _showRoute
                  : null,
              child: const Text("Show"),
            ),
            const SizedBox(height: 16),
            if (routeDetails.isNotEmpty)
              Expanded(
                child: SingleChildScrollView(
                  child: Text(
                    routeDetails,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
