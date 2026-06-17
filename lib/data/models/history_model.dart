class History {
  int? id;
  int medicineId;
  String scheduledTime;
  String status;

  History({
    this.id,
    required this.medicineId,
    required this.scheduledTime,
    required this.status,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'medicineId': medicineId,
      'scheduledTime': scheduledTime,
      'status': status,
    };
  }

  factory History.fromMap(Map<String, dynamic> map) {
    return History(
      id: map['id'],
      medicineId: map['medicineId'],
      scheduledTime: map['scheduledTime'],
      status: map['status'],
    );
  }
}