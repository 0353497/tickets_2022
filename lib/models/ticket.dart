class Ticket {
  final String id;
  final String type;
  final bool isOpening;
  final String img;
  final String audianceName;
  final DateTime ticketTime;
  final String seat;

  Ticket({
    required this.type,
    required this.img,
    required this.audianceName,
    required this.ticketTime,
    required this.seat,
    required this.id,
    required this.isOpening,
  });

  factory Ticket.fromJson(Map<String, dynamic> json) {
    return Ticket(
      type: json["type"] as String,
      img: json["img"] as String,
      audianceName: json["audianceName"] as String,
      ticketTime: DateTime.parse(json["ticketTime"] as String),
      seat: json["seat"] as String,
      id: json["id"] as String,
      isOpening: json["isOpening"] as bool,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "type": type,
      "img": img,
      "audianceName": audianceName,
      "ticketTime": ticketTime.toIso8601String(),
      "seat": seat,
      "id": id,
      "isOpening": isOpening,
    };
  }

  Ticket copyWith({
    String? id,
    String? type,
    String? img,
    String? audianceName,
    DateTime? ticketTime,
    String? seat,
    bool? isOpening,
  }) {
    return Ticket(
      id: id ?? this.id,
      type: type ?? this.type,
      img: img ?? this.img,
      audianceName: audianceName ?? this.audianceName,
      ticketTime: ticketTime ?? this.ticketTime,
      seat: seat ?? this.seat,
      isOpening: isOpening ?? this.isOpening,
    );
  }
}
