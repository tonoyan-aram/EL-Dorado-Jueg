import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../constants/app_constants.dart';

class CongratulationTemplatesScreen extends StatelessWidget {
  const CongratulationTemplatesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Шаблоны поздравлений'),
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.onPrimary,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildTemplateCategory(
            context,
            'День рождения',
            Icons.cake,
            [
              'С днем рождения! Желаю тебе здоровья, счастья и исполнения всех желаний! 🎂',
              'Поздравляю с днем рождения! Пусть этот год принесет тебе много радостных моментов! 🎉',
              'С днем рождения, дорогой! Желаю тебе всегда оставаться таким же замечательным человеком! 💝',
            ],
          ),
          const SizedBox(height: 16),
          _buildTemplateCategory(
            context,
            'Свадьба',
            Icons.favorite,
            [
              'Поздравляю с днем свадьбы! Желаю вам долгих лет счастливой семейной жизни! 💒',
              'С годовщиной свадьбы! Пусть ваша любовь крепнет с каждым годом! 💕',
              'Поздравляю молодоженов! Желаю вам радости, взаимопонимания и семейного счастья! 🥂',
            ],
          ),
          const SizedBox(height: 16),
          _buildTemplateCategory(
            context,
            'Достижения',
            Icons.emoji_events,
            [
              'Поздравляю с достижением! Ты проделал отличную работу! 🏆',
              'Молодец! Поздравляю с успехом! Продолжай в том же духе! ⭐',
              'Поздравляю с победой! Ты заслуживаешь этого успеха! 🎖️',
            ],
          ),
          const SizedBox(height: 16),
          _buildTemplateCategory(
            context,
            'Праздники',
            Icons.celebration,
            [
              'С Новым годом! Желаю здоровья, счастья и исполнения всех желаний! 🎊',
              'С Рождеством! Пусть этот праздник принесет вам радость и мир! 🎄',
              'С 8 марта! Желаю вам красоты, здоровья и весеннего настроения! 🌸',
            ],
          ),
          const SizedBox(height: 16),
          _buildTemplateCategory(
            context,
            'Выпускной',
            Icons.school,
            [
              'Поздравляю с выпускным! Желаю успехов в дальнейшей учебе и жизни! 🎓',
              'С окончанием школы! Пусть впереди тебя ждут только интересные открытия! 📚',
              'Поздравляю выпускника! Желаю найти свой путь и добиться успеха! 🚀',
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildTemplateCategory(
    BuildContext context,
    String title,
    IconData icon,
    List<String> templates,
  ) {
    return Card(
      elevation: AppConstants.cardElevation,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppConstants.borderRadius),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, color: AppColors.primary),
                const SizedBox(width: 8),
                Text(
                  title,
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: AppColors.primary,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            ...templates.map((template) => Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: InkWell(
                onTap: () {
                  Navigator.of(context).pop(template);
                },
                borderRadius: BorderRadius.circular(8),
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    border: Border.all(color: AppColors.border),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    template,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ),
              ),
            )).toList(),
          ],
        ),
      ),
    );
  }
}

