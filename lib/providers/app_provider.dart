import 'package:flutter/foundation.dart';
import '../models/prayer_models.dart';

class AppProvider with ChangeNotifier {
  int _currentIndex = 0;
  int get currentIndex => _currentIndex;

  String _cityName = 'دبي، الإمارات';
  String get cityName => _cityName;

  int _tasbihCount = 0;
  int get tasbihCount => _tasbihCount;

  final Map<String, WorshipStatus> _worshipRecords = {
    'الفجر': WorshipStatus(prayerName: 'الفجر'),
    'الظهر': WorshipStatus(prayerName: 'الظهر'),
    'العصر': WorshipStatus(prayerName: 'العصر'),
    'المغرب': WorshipStatus(prayerName: 'المغرب'),
    'العشاء': WorshipStatus(prayerName: 'العشاء'),
  };

  Map<String, WorshipStatus> get worshipRecords => _worshipRecords;

  void setIndex(int index) {
    _currentIndex = index;
    notifyListeners();
  }

  void setCity(String city) {
    _cityName = city;
    notifyListeners();
  }

  void incrementTasbih() {
    _tasbihCount++;
    notifyListeners();
  }

  void resetTasbih() {
    _tasbihCount = 0;
    notifyListeners();
  }

  void updateWorship(
    String prayerName, {
    bool? onTime,
    bool? mosque,
    bool? group,
    bool? makeup,
  }) {
    final status = _worshipRecords[prayerName];
    if (status != null) {
      if (onTime != null) status.prayedOnTime = onTime;
      if (mosque != null) status.inMosque = mosque;
      if (group != null) status.inGroup = group;
      if (makeup != null) status.isMakeup = makeup;
      notifyListeners();
    }
  }
}
