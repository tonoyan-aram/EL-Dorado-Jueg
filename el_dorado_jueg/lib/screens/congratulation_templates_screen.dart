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
        title: const Text('Congratulation Templates'),
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.onPrimary,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildTemplateCategory(
            context,
            'Birthday',
            Icons.cake,
            [
              'Happy Birthday! Wishing you health, happiness and fulfillment of all your wishes! 🎂',
              'Congratulations on your birthday! May this year bring you many joyful moments! 🎉',
              'Happy Birthday, dear! I wish you to always remain such a wonderful person! 💝',
            ],
          ),
          const SizedBox(height: 16),
          _buildTemplateCategory(
            context,
            'Wedding',
            Icons.favorite,
            [
              'Congratulations on your wedding day! Wishing you many years of happy family life! 💒',
              'Happy wedding anniversary! May your love grow stronger with each year! 💕',
              'Congratulations to the newlyweds! Wishing you joy, understanding and family happiness! 🥂',
            ],
          ),
          const SizedBox(height: 16),
          _buildTemplateCategory(
            context,
            'Achievements',
            Icons.emoji_events,
            [
              'Congratulations on your achievement! You did an excellent job! 🏆',
              'Well done! Congratulations on your success! Keep up the good work! ⭐',
              'Congratulations on your victory! You deserve this success! 🎖️',
            ],
          ),
          const SizedBox(height: 16),
          _buildTemplateCategory(
            context,
            'Holidays',
            Icons.celebration,
            [
              'Happy New Year! Wishing you health, happiness and fulfillment of all your wishes! 🎊',
              'Merry Christmas! May this holiday bring you joy and peace! 🎄',
              'Happy International Women\'s Day! Wishing you beauty, health and spring mood! 🌸',
            ],
          ),
          const SizedBox(height: 16),
          _buildTemplateCategory(
            context,
            'Graduation',
            Icons.school,
            [
              'Congratulations on your graduation! Wishing you success in further studies and life! 🎓',
              'Congratulations on finishing school! May only interesting discoveries await you ahead! 📚',
              'Congratulations graduate! I wish you to find your path and achieve success! 🚀',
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


