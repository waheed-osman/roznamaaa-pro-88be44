class PrayerTimeInfo {
  final String name;
  final String time;
  final bool isNext;

  PrayerTimeInfo({
    required this.name,
    required this.time,
    this.isNext = false,
  });
}

class WorshipStatus {
  final String prayerName;
  bool prayedOnTime;
  bool inMosque;
  bool inGroup;
  bool isMakeup;

  WorshipStatus({
    required this.prayerName,
    this.prayedOnTime = false,
    this.inMosque = false,
    this.inGroup = false,
    this.isMakeup = false,
  });

  Map<String, dynamic> toJson() => {
    'prayerName': prayerName,
    'prayedOnTime': prayedOnTime,
    'inMosque': inMosque,
    'inGroup': inGroup,
    'isMakeup': isMakeup,
  };

  factory WorshipStatus.fromJson(Map<String, dynamic> json) => WorshipStatus(
    prayerName: json['prayerName'] ?? '',
    prayedOnTime: json['prayedOnTime'] ?? false,
    inMosque: json['inMosque'] ?? false,
    inGroup: json['inGroup'] ?? false,
    isMakeup: json['isMakeup'] ?? false,
  );
}
