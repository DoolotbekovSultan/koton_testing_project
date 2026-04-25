import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:koton/core/theme/app_colors.dart';
import 'package:koton/core/theme/app_radius.dart';
import 'package:koton/core/theme/app_shadows.dart';
import 'package:koton/core/theme/text_styles/app_text_themes.dart';

import '../../../../core/theme/gap.dart';
import '../../../../core/theme/text_styles/text_style_color_extension.dart';

class CustomCalendar extends StatefulWidget {
  final DateTime? selectedDate;
  final ValueChanged<DateTime> onDateSelected;

  const CustomCalendar({
    super.key,
    this.selectedDate,
    required this.onDateSelected,
  });

  @override
  State<CustomCalendar> createState() => _CustomCalendarState();
}

class _CustomCalendarState extends State<CustomCalendar> {
  late DateTime visibleMonth;

  final List<String> months = const [
    'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
    'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
  ];

  @override
  void initState() {
    super.initState();

    final initialDate = widget.selectedDate ?? DateTime.now();
    visibleMonth = DateTime(initialDate.year, initialDate.month);
  }

  bool _isSameDate(DateTime a, DateTime b) {
    return a.year == b.year && a.month == b.month && a.day == b.day;
  }

  void _previousMonth() {
    setState(() {
      visibleMonth = DateTime(visibleMonth.year, visibleMonth.month - 1);
    });
  }

  void _nextMonth() {
    setState(() {
      visibleMonth = DateTime(visibleMonth.year, visibleMonth.month + 1);
    });
  }

  @override
  Widget build(BuildContext context) {
    final firstDayOfMonth = DateTime(
      visibleMonth.year,
      visibleMonth.month,
      1,
    );

    final daysInCurrentMonth = DateTime(
      visibleMonth.year,
      visibleMonth.month + 1,
      0,
    ).day;

    final startOffset = firstDayOfMonth.weekday % 7;

    return Container(
      width: 250.w,
      // height: 293.h,
      padding: EdgeInsets.symmetric(vertical: 12.h, horizontal: 12.w),
      decoration: BoxDecoration(
        color: AppColors.background1,
        borderRadius: BorderRadius.circular(10.r),
        border: Border.all(
          color: AppColors.border,
        ),
        boxShadow: AppShadows.sm,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _buildHeader(),
          Gap.h16,
          _buildWeekDays(),
          Gap.h8,
          _buildDaysGrid(
            startOffset: startOffset,
            daysInCurrentMonth: daysInCurrentMonth,
          ),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        IconButton(
          onPressed: _previousMonth,
          icon: const Icon(Icons.chevron_left),
          iconSize: 16.w,
          color: AppColors.foreground,
        ),
        const Spacer(),
        _HeaderBox(
          text: months[visibleMonth.month - 1],
          onTap: () {},
        ),
        Gap.w(6),
        _HeaderBox(
          text: '${visibleMonth.year}',
          onTap: () {},
        ),
        const Spacer(),
        IconButton(
          onPressed: _nextMonth,
          icon: const Icon(Icons.chevron_right),
          iconSize:  16.w,
          color: AppColors.foreground,
        ),
      ],
    );
  }

  Widget _buildWeekDays() {
    const weekDays = ['Su', 'Mo', 'Tu', 'We', 'Th', 'Fr', 'Sa'];

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: weekDays
          .map(
            (day) => Expanded(
          child: Center(
            child: Text(
              day,
              style: AppTextThemes.notoSans.labelSmall?.withColor(AppColors.mutedForeground)
            ),
          ),
        ),
      )
          .toList(),
    );
  }

  Widget _buildDaysGrid({
    required int startOffset,
    required int daysInCurrentMonth,
  }) {
    const totalCells = 35;

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: totalCells,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 7,
      ),
      itemBuilder: (context, index) {
        final dayNumber = index - startOffset + 1;

        late DateTime date;
        bool isCurrentMonth = true;

        if (dayNumber < 1) {
          final previousMonthLastDay = DateTime(
            visibleMonth.year,
            visibleMonth.month,
            0,
          ).day;

          date = DateTime(
            visibleMonth.year,
            visibleMonth.month - 1,
            previousMonthLastDay + dayNumber,
          );

          isCurrentMonth = false;
        } else if (dayNumber > daysInCurrentMonth) {
          date = DateTime(
            visibleMonth.year,
            visibleMonth.month + 1,
            dayNumber - daysInCurrentMonth,
          );

          isCurrentMonth = false;
        } else {
          date = DateTime(
            visibleMonth.year,
            visibleMonth.month,
            dayNumber,
          );
        }

        final isSelected = widget.selectedDate != null &&
            _isSameDate(widget.selectedDate!, date);

        return GestureDetector(
          onTap: () {
            widget.onDateSelected(date);
          },
          child: Container(
            width: 32.w,
            height: 32.h,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: isSelected ? AppColors.foreground : Colors.transparent,
              borderRadius: BorderRadius.circular(10.r),
            ),
            child: Text(
              '${date.day}',
              style: AppTextThemes.notoSans.bodyMedium?.withColor(isSelected
                  ? AppColors.background1
                  : isCurrentMonth
                  ? AppColors.foreground
                  : Colors.grey,
              )
            ),
          ),
        );
      },
    );
  }
}

class _HeaderBox extends StatelessWidget {
  final String text;
  final VoidCallback onTap;

  const _HeaderBox({
    required this.text,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(AppRadius.md),
      onTap: onTap,
      child: Container(
        height: 32.h,
        padding: EdgeInsets.only(left: 8.w, right: 4.w),
        decoration: BoxDecoration(
          color: AppColors.background1,
          borderRadius: BorderRadius.circular(6.r),
          border: Border.all(
            color: AppColors.border,
          ),
          boxShadow: AppShadows.sm,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              text,
              style: AppTextThemes.notoSans.titleSmall?.withColor(AppColors.foreground)
            ),
            Gap.w4,
            Icon(
              Icons.keyboard_arrow_down,
              size: 12.w,
              color: AppColors.foreground,
            ),
          ],
        ),
      ),
    );
  }
}