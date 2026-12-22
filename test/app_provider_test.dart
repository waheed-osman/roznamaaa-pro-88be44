import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:roznamaaa_pro/providers/app_provider.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  SharedPreferences.setMockInitialValues(<String, Object>{});
  TestWidgetsFlutterBinding.ensureInitialized();

  test('AppProvider initial values and tasbih increment', () {
    final provider = AppProvider();
    expect(provider.currentIndex, 0);
    expect(provider.tasbihCount, 0);

    provider.incrementTasbih();
    expect(provider.tasbihCount, 1);

    provider.resetTasbih();
    expect(provider.tasbihCount, 0);
  });

  test('AppProvider city and worship updates', () {
    final provider = AppProvider();
    provider.setCity('الإسكندرية');
    expect(provider.cityName, 'الإسكندرية');

    provider.updateWorship('الفجر', onTime: true, mosque: true);
    expect(provider.worshipRecords['الفجر']?.prayedOnTime, true);
    expect(provider.worshipRecords['الفجر']?.inMosque, true);
  });
}
