class Plant {
  String id;
  String name;
  String type;
  String location;
  int wateringInterval;
  DateTime lastWatered;

  Plant({
    required this.id,
    required this.name,
    required this.type,
    required this.location,
    required this.wateringInterval,
    required this.lastWatered,
  });

  DateTime get nextWatering {
    return lastWatered.add(Duration(days: wateringInterval));
  }

  bool get needsWater {
    return !DateTime.now().isBefore(nextWatering);
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'type': type,
      'location': location,
      'wateringInterval': wateringInterval,
      'lastWatered': lastWatered.toIso8601String(),
    };
  }

  factory Plant.fromJson(Map<String, dynamic> json) {
    return Plant(
      id: json['id'],
      name: json['name'],
      type: json['type'],
      location: json['location'],
      wateringInterval: json['wateringInterval'],
      lastWatered: DateTime.parse(json['lastWatered']),
    );
  }
}