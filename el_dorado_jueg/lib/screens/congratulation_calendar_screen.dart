import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/congratulation_provider.dart';
import '../constants/app_colors.dart';
import '../constants/app_constants.dart';
import '../models/congratulation.dart';

class CongratulationCalendarScreen extends StatefulWidget {
  const CongratulationCalendarScreen({super.key});

  @override
  State<CongratulationCalendarScreen> createState() => _CongratulationCalendarScreenState();
}

class _CongratulationCalendarScreenState extends State<CongratulationCalendarScreen> {
  DateTime _selectedDate = DateTime.now();
  DateTime _currentMonth = DateTime.now();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Календарь поздравлений'),
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.onPrimary,
        actions: [
          IconButton(
            icon: const Icon(Icons.today),
            onPressed: () {
              setState(() {
                _selectedDate = DateTime.now();
                _currentMonth = DateTime.now();
              });
            },
          ),
        ],
      ),
      body: Column(
        children: [
          // Month navigation
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                IconButton(
                  onPressed: () {
                    setState(() {
                      _currentMonth = DateTime(_currentMonth.year, _currentMonth.month - 1);
                    });
                  },
                  icon: const Icon(Icons.chevron_left),
                ),
                Text(
                  _getMonthYear(_currentMonth),
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                IconButton(
                  onPressed: () {
                    setState(() {
                      _currentMonth = DateTime(_currentMonth.year, _currentMonth.month + 1);
                    });
                  },
                  icon: const Icon(Icons.chevron_right),
                ),
              ],
            ),
          ),
          
          // Calendar grid
          Expanded(
            flex: 3,
            child: _buildCalendarGrid(),
          ),
          
          // Selected date details
          Expanded(
            flex: 2,
            child: _buildSelectedDateDetails(),
          ),
        ],
      ),
    );
  }

  Widget _buildCalendarGrid() {
    final firstDayOfMonth = DateTime(_currentMonth.year, _currentMonth.month, 1);
    final lastDayOfMonth = DateTime(_currentMonth.year, _currentMonth.month + 1, 0);
    final firstWeekday = firstDayOfMonth.weekday;
    final daysInMonth = lastDayOfMonth.day;

    return Container(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          // Weekday headers
          Row(
            children: ['Пн', 'Вт', 'Ср', 'Чт', 'Пт', 'Сб', 'Вс']
                .map((day) => Expanded(
                      child: Center(
                        child: Text(
                          day,
                          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            fontWeight: FontWeight.w600,
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ),
                    ))
                .toList(),
          ),
          const SizedBox(height: 8),
          
          // Calendar days
          Expanded(
            child: Consumer<CongratulationProvider>(
              builder: (context, provider, child) {
                final calendarDays = <Widget>[];
                
                // Empty cells for days before the first day of the month
                for (int i = 1; i < firstWeekday; i++) {
                  calendarDays.add(const SizedBox());
                }
                
                // Days of the month
                for (int day = 1; day <= daysInMonth; day++) {
                  final date = DateTime(_currentMonth.year, _currentMonth.month, day);
                  final hasCongratulation = provider.getTodayEntries()
                      .any((congratulation) => 
                          congratulation.createdAt.year == date.year &&
                          congratulation.createdAt.month == date.month &&
                          congratulation.createdAt.day == date.day);
                  
                  calendarDays.add(_buildCalendarDay(date, day, hasCongratulation));
                }
                
                return GridView.count(
                  crossAxisCount: 7,
                  children: calendarDays,
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCalendarDay(DateTime date, int day, bool hasCongratulation) {
    final isSelected = _selectedDate.year == date.year &&
        _selectedDate.month == date.month &&
        _selectedDate.day == date.day;
    final isToday = DateTime.now().year == date.year &&
        DateTime.now().month == date.month &&
        DateTime.now().day == date.day;

    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedDate = date;
        });
      },
      child: Container(
        margin: const EdgeInsets.all(2),
        decoration: BoxDecoration(
          color: isSelected
              ? AppColors.primary
              : isToday
                  ? AppColors.primary.withOpacity(0.1)
                  : Colors.transparent,
          borderRadius: BorderRadius.circular(8),
          border: isToday
              ? Border.all(color: AppColors.primary, width: 2)
              : null,
        ),
        child: Stack(
          children: [
            Center(
              child: Text(
                day.toString(),
                style: TextStyle(
                  color: isSelected
                      ? AppColors.onPrimary
                      : isToday
                          ? AppColors.primary
                          : AppColors.textPrimary,
                  fontWeight: isSelected || isToday ? FontWeight.w600 : FontWeight.normal,
                ),
              ),
            ),
            if (hasCongratulation)
              Positioned(
                top: 2,
                right: 2,
                child: Container(
                  width: 6,
                  height: 6,
                  decoration: BoxDecoration(
                    color: AppColors.secondary,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildSelectedDateDetails() {
    return Container(
      padding: const EdgeInsets.all(16),
      child: Consumer<CongratulationProvider>(
        builder: (context, provider, child) {
          final selectedDateCongratulations = provider.entries.where((congratulation) {
            return congratulation.createdAt.year == _selectedDate.year &&
                   congratulation.createdAt.month == _selectedDate.month &&
                   congratulation.createdAt.day == _selectedDate.day;
          }).toList();

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Поздравления на ${_getFormattedDate(_selectedDate)}',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 12),
              if (selectedDateCongratulations.isEmpty)
                Expanded(
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.celebration_outlined,
                          size: 64,
                          color: AppColors.textSecondary,
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'Нет поздравлений на эту дату',
                          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                )
              else
                Expanded(
                  child: ListView.builder(
                    itemCount: selectedDateCongratulations.length,
                    itemBuilder: (context, index) {
                      final congratulation = selectedDateCongratulations[index];
                      return Card(
                        margin: const EdgeInsets.only(bottom: 8),
                        child: Padding(
                          padding: const EdgeInsets.all(12),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                congratulation.text,
                                style: Theme.of(context).textTheme.bodyMedium,
                              ),
                              if (congratulation.tags.isNotEmpty) ...[
                                const SizedBox(height: 8),
                                Wrap(
                                  spacing: 4,
                                  runSpacing: 4,
                                  children: congratulation.tags.map((tag) {
                                    final tagColor = AppColors.tagColors[tag.name] ?? AppColors.primary;
                                    return Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 8,
                                        vertical: 2,
                                      ),
                                      decoration: BoxDecoration(
                                        color: tagColor.withOpacity(0.1),
                                        borderRadius: BorderRadius.circular(12),
                                        border: Border.all(
                                          color: tagColor.withOpacity(0.3),
                                        ),
                                      ),
                                      child: Text(
                                        tag.displayName,
                                        style: TextStyle(
                                          color: tagColor,
                                          fontSize: 10,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                    );
                                  }).toList(),
                                ),
                              ],
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
            ],
          );
        },
      ),
    );
  }

  String _getMonthYear(DateTime date) {
    const months = [
      'Январь', 'Февраль', 'Март', 'Апрель', 'Май', 'Июнь',
      'Июль', 'Август', 'Сентябрь', 'Октябрь', 'Ноябрь', 'Декабрь'
    ];
    return '${months[date.month - 1]} ${date.year}';
  }

  String _getFormattedDate(DateTime date) {
    const months = [
      'января', 'февраля', 'марта', 'апреля', 'мая', 'июня',
      'июля', 'августа', 'сентября', 'октября', 'ноября', 'декабря'
    ];
    return '${date.day} ${months[date.month - 1]} ${date.year}';
  }
}

