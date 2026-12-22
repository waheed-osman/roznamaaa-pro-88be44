import 'package:flutter/material.dart';
import '../core/app_theme.dart';
import '../models/cultural_item.dart';

class CultureScreen extends StatelessWidget {
  CultureScreen({super.key});

  final List<CulturalItem> items = [
    CulturalItem(
      id: '1',
      category: 'حدث في مثل هذا اليوم',
      title: 'تأسيس دار الحكمة',
      subtitle: 'أبرز الأحداث التاريخية في هذا اليوم المبارك',
      content: 'في مثل هذا اليوم أُسست دار الحكمة في بغداد لتكون منارة للعلم والفكر والفلسفة والعلوم التجريبية في العصر العباسي.',
    ),
    CulturalItem(
      id: '2',
      category: 'موسوعة الشعر',
      title: 'قصيدة عن مكارم الأخلاق',
      subtitle: 'للشاعر الكبير أحمد شوقي',
      content: 'إنما الأمم الأخلاق ما بقيت.. فإن هم ذهبت أخلاقهم ذهبوا.\nصلاح أمرك للأخلاق مرجعه.. فقوّم النفس بالأخلاق تستقيم.',
    ),
    CulturalItem(
      id: '3',
      category: 'الموسوعة الثقافية',
      title: 'عجائب اللغات والحضارات',
      subtitle: 'معلومات ثقافية عالمية منتقاة',
      content: 'تضم اللغة العربية أكثر من 12 مليون مفردة، مما يجعلها من أغنى لغات العالم من حيث الجذر الصوتي والمرادفات البلاغية.',
    ),
    CulturalItem(
      id: '4',
      category: 'تفسير الأحلام',
      title: 'رؤية المطر في المنام',
      subtitle: 'دلالات الخير والرزق الواسع',
      content: 'المطر في المنام غالباً ما يرمز إلى الرحمة الإلهية، والرزق الوفير، وانفراج الكروب، خاصة إن كان المطر نافعاً دون أضرار.',
    ),
    CulturalItem(
      id: '5',
      category: 'معاني الأسماء',
      title: 'معنى اسم "محمد" و"أحمد"',
      subtitle: 'أصل التسمية والصفات المشتقة',
      content: 'محمد وأحمد هما اسمان مأخوذان من الحَمْد، ويعني الشخص الكثير الخصال المحمودة والمرضي عنها بين الناس.',
    ),
    CulturalItem(
      id: '6',
      category: 'موسوعة الطبخ',
      title: 'أشهى الأطباق التراثية',
      subtitle: 'خطوات إعداد وجبة شرقية أصيلة',
      content: 'تعتمد الأطباق الشرقية على البهارات العطرية الطازجة مثل الهيل والزنجبيل والزعفران لإضفاء نكهة فريدة ومميزة.',
    ),
    CulturalItem(
      id: '7',
      category: 'الأمثال الشعبية',
      title: 'من أمثال التراث العربي',
      subtitle: 'حكم وأقوال ورثناها عن الأجداد',
      content: '«اسأل مجرب ولا تسأل طبيب».. مثل يضرب في أهمية الخبرة العملية والتجربة الميدانية في حل المشكلات الحياتية.',
    ),
  ];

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
                  Icon(Icons.menu_book_rounded, color: AppTheme.onHero, size: 36),
                  SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'الموسوعة الثقافية',
                          style: TextStyle(color: AppTheme.onHero, fontSize: 22, fontWeight: FontWeight.bold),
                        ),
                        SizedBox(height: 4),
                        Text(
                          'معرفة ثرية تنير عقلك وتثري يومك',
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
              'أقسام المعرفة والموسوعات',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            ...items.map((item) => Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                              decoration: BoxDecoration(
                                color: AppTheme.secondary.withValues(alpha: 0.2),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text(
                                item.category,
                                style: const TextStyle(color: AppTheme.secondary, fontSize: 12, fontWeight: FontWeight.bold),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Text(
                          item.title,
                          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          item.subtitle,
                          style: const TextStyle(fontSize: 13, color: Colors.grey),
                        ),
                        const SizedBox(height: 12),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            TextButton.icon(
                              onPressed: () {
                                _showDetailModal(context, item);
                              },
                              icon: const Icon(Icons.arrow_forward_rounded, size: 16),
                              label: const Text('اقرأ الاستعراض'),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                )),
            const SizedBox(height: 88),
          ],
        ),
      ),
    );
  }

  void _showDetailModal(BuildContext context, CulturalItem item) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) => Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  item.category,
                  style: const TextStyle(color: AppTheme.secondary, fontWeight: FontWeight.bold),
                ),
                IconButton(
                  onPressed: () => Navigator.pop(ctx),
                  icon: const Icon(Icons.close_rounded),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              item.title,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            Text(
              item.subtitle,
              style: const TextStyle(fontSize: 14, color: Colors.grey),
            ),
            const Divider(height: 24),
            Text(
              item.content,
              style: const TextStyle(fontSize: 16, height: 1.6),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}
