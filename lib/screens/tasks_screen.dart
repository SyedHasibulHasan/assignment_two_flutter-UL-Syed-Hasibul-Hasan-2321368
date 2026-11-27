import 'package:flutter/material.dart';

class TasksScreen extends StatefulWidget {
  const TasksScreen({super.key});

  @override
  State<TasksScreen> createState() => _TasksScreenState();
}

class _TasksScreenState extends State<TasksScreen> {
  final TextEditingController _searchController = TextEditingController();

  final List<_TaskItem> _todayTasks = [
    _TaskItem(
      title: 'Lab 6: Navigation and routing',
      meta: 'CSE 464 · 11:59 PM',
      priority: 'High',
      isToday: true,
      completed: false,
    ),
    _TaskItem(
      title: 'Read chapter 7: Normalization',
      meta: 'CSE 303 · 6:00 PM',
      priority: 'Medium',
      isToday: true,
      completed: false,
    ),
    _TaskItem(
      title: 'Submit quiz 3 reflection',
      meta: 'MAT 212 · 2:00 PM',
      priority: 'Low',
      isToday: true,
      completed: true,
    ),
    _TaskItem(
      title: 'ER diagram for library system',
      meta: 'CSE 303 · 5:00 PM',
      priority: 'Medium',
      isToday: false,
      completed: false,
    ),
    _TaskItem(
      title: 'Watch lecture 9',
      meta: 'CSE 464 · 8:00 PM',
      priority: 'Low',
      isToday: false,
      completed: false,
    ),
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final query = _searchController.text.trim().toLowerCase();
    final filtered = _todayTasks.where((t) {
      if (query.isEmpty) return true;
      return t.title.toLowerCase().contains(query) ||
          t.meta.toLowerCase().contains(query);
    }).toList();

    final todayList = filtered.where((t) => t.isToday).toList();
    final tomorrowList = filtered.where((t) => !t.isToday).toList();

    return SafeArea(
      child: Scaffold(
        backgroundColor: const Color(0xFFF8F9FC),
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Add task action ready')),
            );
          },
          backgroundColor: const Color(0xFF2563EB),
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
          child: const Icon(Icons.add, size: 26),
        ),
        body: ListView(
          padding: const EdgeInsets.fromLTRB(18, 14, 18, 90),
          children: [
            // Top bar
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Tasks',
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

            // Search box
            TextField(
              controller: _searchController,
              onChanged: (_) => setState(() {}),
              decoration: InputDecoration(
                hintText: 'Search tasks, courses...',
                hintStyle: const TextStyle(
                  fontSize: 13.5,
                  color: Color(0xFF9CA3AF),
                ),
                prefixIcon: const Icon(
                  Icons.search,
                  color: Color(0xFF9CA3AF),
                ),
                filled: true,
                fillColor: Colors.white,
                contentPadding: const EdgeInsets.symmetric(vertical: 12),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: const BorderSide(color: Color(0xFFE5E7EB)),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: const BorderSide(color: Color(0xFF2563EB)),
                ),
              ),
            ),

            const SizedBox(height: 20),

            // Today header
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'TODAY · FRI, 13 NOV',
                  style: TextStyle(
                    fontSize: 11.5,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.6,
                    color: Color(0xFF6B7280),
                  ),
                ),
                Text(
                  '${todayList.length} TASKS',
                  style: const TextStyle(
                    fontSize: 11.5,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.6,
                    color: Color(0xFF2563EB),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 10),

            ...todayList.map(
              (task) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: _TaskCard(
                  task: task,
                  onToggle: () => setState(() => task.completed = !task.completed),
                ),
              ),
            ),

            const SizedBox(height: 12),

            // Tomorrow header
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'TOMORROW · SAT, 14 NOV',
                  style: TextStyle(
                    fontSize: 11.5,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.6,
                    color: Color(0xFF6B7280),
                  ),
                ),
                Text(
                  '${tomorrowList.length} TASKS',
                  style: const TextStyle(
                    fontSize: 11.5,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.6,
                    color: Color(0xFF2563EB),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 10),

            ...tomorrowList.map(
              (task) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: _TaskCard(
                  task: task,
                  onToggle: () => setState(() => task.completed = !task.completed),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TaskItem {
  final String title;
  final String meta;
  final String priority;
  final bool isToday;
  bool completed;

  _TaskItem({
    required this.title,
    required this.meta,
    required this.priority,
    required this.isToday,
    required this.completed,
  });
}

class _TaskCard extends StatelessWidget {
  final _TaskItem task;
  final VoidCallback onToggle;

  const _TaskCard({required this.task, required this.onToggle});

  @override
  Widget build(BuildContext context) {
    Color badgeBg;
    Color badgeFg;
    switch (task.priority) {
      case 'High':
        badgeBg = const Color(0xFFFFE4E6);
        badgeFg = const Color(0xFFBE123C);
        break;
      case 'Medium':
        badgeBg = const Color(0xFFFEF3C7);
        badgeFg = const Color(0xFFB45309);
        break;
      default:
        badgeBg = const Color(0xFFDCFCE7);
        badgeFg = const Color(0xFF15803D);
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE5E7EB)),
      ),
      child: Row(
        children: [
          GestureDetector(
            onTap: onToggle,
            child: Container(
              width: 22,
              height: 22,
              decoration: BoxDecoration(
                color: task.completed
                    ? const Color(0xFF2563EB)
                    : Colors.transparent,
                borderRadius: BorderRadius.circular(6),
                border: Border.all(
                  color: task.completed
                      ? const Color(0xFF2563EB)
                      : const Color(0xFFD1D5DB),
                  width: 1.6,
                ),
              ),
              child: task.completed
                  ? const Icon(Icons.check, size: 15, color: Colors.white)
                  : null,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  task.title,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    decoration:
                        task.completed ? TextDecoration.lineThrough : null,
                    color: task.completed
                        ? const Color(0xFF9CA3AF)
                        : const Color(0xFF111827),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  task.meta,
                  style: TextStyle(
                    fontSize: 12,
                    color: task.priority == 'High'
                        ? const Color(0xFFE11D48)
                        : const Color(0xFF6B7280),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: badgeBg,
              borderRadius: BorderRadius.circular(999),
            ),
            child: Text(
              task.priority,
              style: TextStyle(
                fontSize: 11.5,
                fontWeight: FontWeight.w700,
                color: badgeFg,
              ),
            ),
          ),
        ],
      ),
    );
  }
}