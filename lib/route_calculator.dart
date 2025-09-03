import 'stations.dart';
import 'dart:collection';

class RouteStep {
  final String station;
  final String line;
  RouteStep({required this.station, required this.line});
}

class RouteCalculator {
  static final Map<String, List<String>> lineStations = {
    "Line 1": allStations
        .where((s) => s.line == "Line 1")
        .map((s) => s.name)
        .toList(),
    "Line 2": allStations
        .where((s) => s.line == "Line 2")
        .map((s) => s.name)
        .toList(),
    "Line 3": allStations
        .where((s) => s.line == "Line 3")
        .map((s) => s.name)
        .toList(),
  };
  static List<RouteStep> findRoute(String start, String end) {
    final queue = Queue<List<RouteStep>>();
    final visited = <String>{};

    queue.add([
      RouteStep(
        station: start,
        line: allStations.firstWhere((s) => s.name == start).line,
      ),
    ]);

    while (queue.isNotEmpty) {
      final path = queue.removeFirst();
      final current = path.last;

      if (current.station == end) return path;
      if (visited.contains("${current.station}-${current.line}")) continue;
      visited.add("${current.station}-${current.line}");

      final neighbors = allStations.where(
        (s) =>
            s.name == current.station || s.neighbors.contains(current.station),
      );

      for (var n in neighbors) {
        if (!visited.contains("${n.name}-${n.line}")) {
          queue.add([...path, RouteStep(station: n.name, line: n.line)]);
        }
      }
    }

    return [];
  }

  static String getMainDirection(String line, String from, String to) {
    final stations = lineStations[line];
    if (stations == null) return "";

    int fromIndex = stations.indexOf(from);
    int toIndex = stations.indexOf(to);

    if (fromIndex == -1 || toIndex == -1) return "";

    if (toIndex > fromIndex) {
      return "Towards ${stations.last}";
    } else {
      return "Towards ${stations.first}";
    }
  }

  static List<String> buildFullRoute(List<RouteStep> path) {
    return path.map((e) => e.station).toList();
  }

  static Map<String, dynamic> calculateRouteSummary(String start, String end) {
    final path = findRoute(start, end);
    if (path.isEmpty) {
      return {
        'No.of Stations': 0,
        'Time': '0 min',
        'Price': 0,
        'Direction': '',
        'Route': '',
      };
    }

    final numStations = path.length - 1;
    final timeInMinutes = numStations * 2;
    final fare = numStations <= 9 ? 5 : (numStations <= 15 ? 7 : 10);

    String formatTime(int minutes) {
      if (minutes < 60) return "$minutes min";
      final hours = minutes ~/ 60;
      final mins = minutes % 60;
      return mins == 0 ? "$hours h" : "$hours h $mins min";
    }

    List<String> generateMainDirections(List<RouteStep> path) {
      List<String> directions = [];
      if (path.isEmpty) return directions;

      String segmentStart = path.first.station;
      String currentLine = path.first.line;

      for (int i = 1; i < path.length; i++) {
        final step = path[i];

        if (step.line != currentLine) {
          String transferStation = path[i - 1].station;
          String finalDir = getMainDirection(
            step.line,
            transferStation,
            path.last.station,
          );

          directions.add(
            "Transfer at: $transferStation ${finalDir.replaceAll('Towards \n', '')}",
          );

          currentLine = step.line;
          segmentStart = transferStation;
        }
      }

      return directions;
    }

    final directions = generateMainDirections(path);
    final routePath = buildFullRoute(path).join(" → ");

    return {
      'No.of Stations': numStations,
      'Time': formatTime(timeInMinutes),
      'Price': fare,
      'Direction': directions.join("\n"),
      'Route': routePath,
    };
  }

  static String calculateRouteDetailsText(String start, String end) {
    final summary = calculateRouteSummary(start, end);
    return """
No.of Stations: ${summary['No.of Stations']}
Time: ${summary['Time']}
Price of Ticket: ${summary['Price']} EGP
Direction: ${summary['Direction']}

Route: ${summary['Route']}
""";
  }
}
