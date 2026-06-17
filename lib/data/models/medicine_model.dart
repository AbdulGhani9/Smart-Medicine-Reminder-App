class Medicine {
  int? id;
  String userId; 
  String patientName;
  String medicineName;
  int cnic;
  String age;
  String time;

  Medicine({
    this.id,
    required this.userId,
    required this.patientName,
    required this.medicineName,
    required this.cnic,
    required this.age,
    required this.time,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'userId': userId,
      'patientName': patientName,
      'medicineName': medicineName,
      'cnic': cnic,
      'age': age,
      'time': time,
    };
  }

  factory Medicine.fromMap(Map<String, dynamic> map) {
    return Medicine(
      id: map['id'],
      userId: map['userId'] ?? '',
      patientName: map['patientName'] ?? '',
      medicineName: map['medicineName'] ?? '',
      cnic: map['cnic'] ?? 0,
      age: map['age'] ?? '',
      time: map['time'],
    );
  }
}