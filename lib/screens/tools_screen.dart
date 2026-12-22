import 'package:flutter/material.dart';
import '../core/app_theme.dart';

class ToolsScreen extends StatelessWidget {
  const ToolsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(AppTheme.pagePadding),
          children: [
            Container(
              decoration: BoxDecoration(
                gradient: AppTheme.heroGradient,
                borderRadius: BorderRadius.circular(AppTheme.cardRadius),
              ),
              padding: const EdgeInsets.all(20),
              child: const Row(
                children: [
                  Icon(Icons.handyman_rounded, color: AppTheme.onHero, size: 36),
                  SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'أدوات روزنامتي',
                          style: TextStyle(color: AppTheme.onHero, fontSize: 22, fontWeight: FontWeight.bold),
                        ),
                        SizedBox(height: 4),
                        Text(
                          'خدمات مساعدة متقدمة لحياتك اليومية',
                          style: TextStyle(color: Colors.white70, fontSize: 14),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'الأدوات النشطة والمجهزة',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              childAspectRatio: 1.25,
              children: [
                _buildToolCard(context, 'ماسح الباركود', Icons.qr_code_scanner_rounded, 'قراءة الرموز والروابط'),
                _buildToolCard(context, 'البحث الصوتي', Icons.mic_rounded, 'البحث بالصوت في الموسوعة'),
                _buildToolCard(context, 'حاسبة السعرات', Icons.local_fire_department_rounded, 'مؤشر اللياقة اليومي'),
                _buildToolCard(context, 'إعدادات الأمان', Icons.fingerprint_rounded, 'حماية القفل والبيانات'),
              ],
            ),
            const SizedBox(height: 24),
            const Text(
              'أقسام جاهزة للتفعيل في الخطوة القادمة',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.grey),
            ),
            const SizedBox(height: 12),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Row(
                      children: [
                        Icon(Icons.hourglass_top_rounded, color: AppTheme.secondary),
                        SizedBox(width: 8),
                        Text('خدمات السحابة والمزامنة المتطورة', style: TextStyle(fontWeight: FontWeight.bold)),
                      ],
                    ),
                    SizedBox(height: 8),
                    Text(
                      'هذا القسم مخصص للربط المباشر بخدمات السحابة والتنبيهات المتقدمة. جاهز بالكامل لربط الواجهة بقواعد البيانات السحابية في التحديث القادم.',
                      style: TextStyle(fontSize: 13, color: Colors.grey, height: 1.5),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 88),
          ],
        ),
      ),
    );
  }

  Widget _buildToolCard(BuildContext context, String title, IconData icon, String subtitle) {
    return InkWell(
      onTap: () {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('أداة نشطة: $title')),
        );
      },
      borderRadius: BorderRadius.circular(AppTheme.cardRadius),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Theme.of(context).cardColor,
          borderRadius: BorderRadius.circular(AppTheme.cardRadius),
          border: Border.all(color: AppTheme.primary.withValues(alpha: 0.15)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: AppTheme.primary, size: 30),
            const Spacer(),
            Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
            const SizedBox(height: 2),
            Text(subtitle, style: const TextStyle(fontSize: 11, color: Colors.grey)),
          ],
        ),
      ),
    );
  }
}
