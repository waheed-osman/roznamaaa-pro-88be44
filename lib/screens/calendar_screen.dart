import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:hijri/hijri_calendar.dart';
import 'package:intl/intl.dart';
import '../core/app_theme.dart';
import '../providers/app_provider.dart';

class CalendarScreen extends StatelessWidget {
  const CalendarScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<AppProvider>();
    final now = DateTime.now();
    final hijri = HijriCalendar.now();
    final gregorianStr = DateFormat('EEEE، d MMMM yyyy', 'ar').format(now);

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppTheme.pagePadding),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header Row with City
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'الروزنامة والصلوات',
                        style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 2),
                      Row(
                        children: [
                          const Icon(Icons.location_on_rounded, size: 16, color: AppTheme.primary),
                          const SizedBox(width: 4),
                          Text(
                            provider.cityName,
                            style: const TextStyle(fontSize: 14, color: Colors.grey),
                          ),
                        ],
                      ),
                    ],
                  ),
                  IconButton(
                    onPressed: () {
                      _showCityPicker(context, provider);
                    },
                    icon: const Icon(Icons.edit_location_alt_rounded, color: AppTheme.primary),
                  ),
                ],
              ),
              const SizedBox(height: 16),

              // Date Banner Card
              Container(
                decoration: BoxDecoration(
                  gradient: AppTheme.heroGradient,
                  borderRadius: BorderRadius.circular(AppTheme.cardRadius),
                ),
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Icon(Icons.calendar_month_rounded, color: AppTheme.onHero, size: 32),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(
                              '${hijri.hDay} ${hijri.longMonthName} ${hijri.hYear} هـ',
                              style: const TextStyle(
                                color: AppTheme.onHero,
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              gregorianStr,
                              style: const TextStyle(color: Colors.white70, fontSize: 13),
                            ),
                          ],
                        ),
                      ],
                    ),
                    const Divider(color: Colors.white24, height: 24),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'باقي لأذان الفجر القادم:',
                          style: TextStyle(color: Colors.white, fontSize: 14),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.25),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Text(
                            '05:42 ساعة',
                            style: TextStyle(color: AppTheme.onHero, fontWeight: FontWeight.bold),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              // Prayer Times Horizontal Bar
              const Text(
                'مواقيت الصلاة اليوم',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              SizedBox(
                height: 90,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    _buildPrayerTimeTile('الفجر', '04:48 ص', false),
                    _buildPrayerTimeTile('الشروق', '06:15 ص', false),
                    _buildPrayerTimeTile('الظهر', '12:02 م', true),
                    _buildPrayerTimeTile('العصر', '03:14 م', false),
                    _buildPrayerTimeTile('المغرب', '05:50 م', false),
                    _buildPrayerTimeTile('العشاء', '07:10 م', false),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // Worship Tracker
              const Text(
                'مسجل العبادات اليومي',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 4),
              const Text(
                'سجّل صلواتك وواظب على أداء الفرائض في وقتها',
                style: TextStyle(fontSize: 13, color: Colors.grey),
              ),
              const SizedBox(height: 12),

              ...provider.worshipRecords.entries.map((entry) {
                final prayer = entry.key;
                final status = entry.value;
                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                Container(
                                  padding: const EdgeInsets.all(8),
                                  decoration: BoxDecoration(
                                    color: AppTheme.primary.withValues(alpha: 0.1),
                                    shape: BoxShape.circle,
                                  ),
                                  child: const Icon(Icons.star_rounded, color: AppTheme.primary, size: 18),
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  prayer,
                                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                                ),
                              ],
                            ),
                            Switch(
                              value: status.prayedOnTime,
                              activeColor: AppTheme.primary,
                              onChanged: (val) {
                                provider.updateWorship(prayer, onTime: val);
                              },
                            ),
                          ],
                        ),
                        const Divider(height: 16),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            _buildWorshipChip(
                              'في المسجد',
                              status.inMosque,
                              (val) => provider.updateWorship(prayer, mosque: val),
                            ),
                            _buildWorshipChip(
                              'جماعة',
                              status.inGroup,
                              (val) => provider.updateWorship(prayer, group: val),
                            ),
                            _buildWorshipChip(
                              'قضاء',
                              status.isMakeup,
                              (val) => provider.updateWorship(prayer, makeup: val),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              }),
              const SizedBox(height: 88),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPrayerTimeTile(String name, String time, bool isNext) {
    return Container(
      width: 85,
      margin: const EdgeInsets.only(left: 10),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: isNext ? AppTheme.primary : AppTheme.surfaceLight,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: isNext ? AppTheme.primary : Colors.grey.withValues(alpha: 0.3)),
        boxShadow: isNext ? [BoxShadow(color: AppTheme.primary.withValues(alpha: 0.4), blurRadius: 8)] : null,
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            name,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 14,
              color: isNext ? Colors.white : AppTheme.textDark,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            time,
            style: TextStyle(
              fontSize: 12,
              color: isNext ? Colors.white70 : Colors.grey,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildWorshipChip(String label, bool value, ValueChanged<bool> onChanged) {
    return FilterChip(
      label: Text(label, style: const TextStyle(fontSize: 12)),
      selected: value,
      selectedColor: AppTheme.secondary.withValues(alpha: 0.3),
      checkmarkColor: AppTheme.primary,
      onSelected: onChanged,
    );
  }

  void _showCityPicker(BuildContext context, AppProvider provider) {
    final controller = TextEditingController(text: provider.cityName);
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('تغيير المدينة الحالية'),
        content: TextField(
          controller: controller,
          decoration: const InputDecoration(hintText: 'أدخل اسم المدينة والمنطقة'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('إلغاء'),
          ),
          FilledButton(
            onPressed: () {
              if (controller.text.isNotEmpty) {
                provider.setCity(controller.text);
              }
              Navigator.pop(ctx);
            },
            child: const Text('حفظ'),
          ),
        ],
      ),
    );
  }
}
