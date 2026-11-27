import 'package:flutter/material.dart';

class ProgressScreen extends StatelessWidget {
  const ProgressScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(18, 14, 18, 24),
        children: [
          // Header
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Progress',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF111827),
                ),
              ),
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: const Color(0xFFE5E7EB)),
                ),
                child: const Icon(
                  Icons.calendar_today_outlined,
                  size: 19,
                  color: Color(0xFF111827),
                ),
              ),
            ],
          ),

          const SizedBox(height: 14),

          // Week selector bar
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: const Color(0xFFE5E7EB)),
            ),
            child: const Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Icon(Icons.chevron_left, size: 20, color: Color(0xFF6B7280)),
                Text(
                  'This week · 9 to 15 Nov',
                  style: TextStyle(
                    fontSize: 13.5,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF111827),
                  ),
                ),
                Icon(Icons.chevron_right, size: 20, color: Color(0xFF6B7280)),
              ],
            ),
          ),

          const SizedBox(height: 14),

          // 3 KPI cards
          const Row(
            children: [
              Expanded(
                child: _StatBox(
                  icon: Icons.schedule,
                  iconBg: Color(0xFFEFF6FF),
                  iconFg: Color(0xFF2563EB),
                  value: '9h 21m',
                  label: 'Studied',
                ),
              ),
              SizedBox(width: 10),
              Expanded(
                child: _StatBox(
                  icon: Icons.check_box_outlined,
                  iconBg: Color(0xFFECFDF5),
                  iconFg: Color(0xFF059669),
                  value: '14',
                  label: 'Tasks done',
                ),
              ),
              SizedBox(width: 10),
              Expanded(
                child: _StatBox(
                  icon: Icons.local_fire_department_outlined,
                  iconBg: Color(0xFFFEF3C7),
                  iconFg: Color(0xFFD97706),
                  value: '6 days',
                  label: 'Streak',
                ),
              ),
            ],
          ),

          const SizedBox(height: 14),

          // This week summary card
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: const Color(0xFFE5E7EB)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'This week',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF111827),
                      ),
                    ),
                    Text(
                      '78%',
                      style: TextStyle(
                        fontSize: 14.5,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF2563EB),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                const Text(
                  '9h 21m of 12h goal',
                  style: TextStyle(fontSize: 12.5, color: Color(0xFF6B7280)),
                ),
                const SizedBox(height: 12),
                ClipRRect(
                  borderRadius: BorderRadius.circular(999),
                  child: const LinearProgressIndicator(
                    value: 0.78,
                    minHeight: 7,
                    backgroundColor: Color(0xFFE5E7EB),
                    valueColor:
                        AlwaysStoppedAnimation<Color>(Color(0xFF2563EB)),
                  ),
                ),
                const SizedBox(height: 12),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(
                    color: const Color(0xFFDCFCE7),
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.trending_up,
                          size: 14, color: Color(0xFF15803D)),
                      SizedBox(width: 4),
                      Text(
                        '+18% vs last week',
                        style: TextStyle(
                          fontSize: 11.5,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF15803D),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),

          // Courses header
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              Text(
                'Courses',
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF111827),
                ),
              ),
              Text(
                'Manage',
                style: TextStyle(
                  fontSize: 13.5,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF2563EB),
                ),
              ),
            ],
          ),

          const SizedBox(height: 10),

          const _CourseProgressCard(
            codeBoxText: '464',
            codeBoxBg: Color(0xFFEFF6FF),
            codeBoxFg: Color(0xFF2563EB),
            title: 'CSE 464 · Mobile Dev',
            nextText: 'Next: Lab 6, today',
            percentText: '72%',
            percentColor: Color(0xFF2563EB),
            progress: 0.72,
          ),
          const SizedBox(height: 10),
          const _CourseProgressCard(
            codeBoxText: '303',
            codeBoxBg: Color(0xFFFEF3C7),
            codeBoxFg: Color(0xFFD97706),
            title: 'CSE 303 · Databases',
            nextText: 'Next: ER diagram, Sat',
            percentText: '58%',
            percentColor: Color(0xFFD97706),
            progress: 0.58,
          ),
          const SizedBox(height: 10),
          const _CourseProgressCard(
            codeBoxText: '212',
            codeBoxBg: Color(0xFFDCFCE7),
            codeBoxFg: Color(0xFF059669),
            title: 'MAT 212 · Linear Algebra',
            nextText: 'Next: Problem set 4, Mon',
            percentText: '84%',
            percentColor: Color(0xFF059669),
            progress: 0.84,
          ),
        ],
      ),
    );
  }
}

class _StatBox extends StatelessWidget {
  final IconData icon;
  final Color iconBg;
  final Color iconFg;
  final String value;
  final String label;

  const _StatBox({
    required this.icon,
    required this.iconBg,
    required this.iconFg,
    required this.value,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(13),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE5E7EB)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 30,
            height: 30,
            decoration: BoxDecoration(
              color: iconBg,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, size: 16, color: iconFg),
          ),
          const SizedBox(height: 10),
          Text(
            value,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w800,
              color: Color(0xFF111827),
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: const TextStyle(fontSize: 11.5, color: Color(0xFF6B7280)),
          ),
        ],
      ),
    );
  }
}

class _CourseProgressCard extends StatelessWidget {
  final String codeBoxText;
  final Color codeBoxBg;
  final Color codeBoxFg;
  final String title;
  final String nextText;
  final String percentText;
  final Color percentColor;
  final double progress;

  const _CourseProgressCard({
    required this.codeBoxText,
    required this.codeBoxBg,
    required this.codeBoxFg,
    required this.title,
    required this.nextText,
    required this.percentText,
    required this.percentColor,
    required this.progress,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE5E7EB)),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: 40,
                height: 40,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: codeBoxBg,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  codeBoxText,
                  style: TextStyle(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w800,
                    color: codeBoxFg,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF111827),
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      nextText,
                      style: const TextStyle(
                        fontSize: 12,
                        color: Color(0xFF6B7280),
                      ),
                    ),
                  ],
                ),
              ),
              Text(
                percentText,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w800,
                  color: percentColor,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          ClipRRect(
            borderRadius: BorderRadius.circular(999),
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 5,
              backgroundColor: const Color(0xFFE5E7EB),
              valueColor: AlwaysStoppedAnimation<Color>(percentColor),
            ),
          ),
        ],
      ),
    );
  }
}