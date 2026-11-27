import 'package:flutter/material.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool _notificationsEnabled = true;
  bool _darkModeEnabled = false;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(18, 14, 18, 24),
        children: [
          // Top bar
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Profile',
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
                  Icons.settings_outlined,
                  size: 19,
                  color: Color(0xFF111827),
                ),
              ),
            ],
          ),

          const SizedBox(height: 18),

          // Centered Avatar + Name + ID
          Column(
            children: const [
              CircleAvatar(
                radius: 42,
                backgroundColor: Color(0xFF2563EB),
                child: Text(
                  'SHH',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w800,
                    color: Colors.white,
                  ),
                ),
              ),
              SizedBox(height: 12),
              Text(
                'Syed Hasibul Hasan',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF1D4ED8),
                ),
              ),
              SizedBox(height: 4),
              Text(
                '2321368',
                style: TextStyle(
                  fontSize: 13.5,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF2563EB),
                ),
              ),
            ],
          ),

          const SizedBox(height: 22),

          const Text(
            'Personal details',
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w700,
              color: Color(0xFF111827),
            ),
          ),

          const SizedBox(height: 10),

          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: const Color(0xFFE5E7EB)),
            ),
            child: const Column(
              children: [
                _InfoRow(
                  icon: Icons.badge_outlined,
                  label: 'Student ID',
                  value: '2321368',
                ),
                Divider(height: 1, indent: 56, color: Color(0xFFF3F4F6)),
                _InfoRow(
                  icon: Icons.email_outlined,
                  label: 'Email',
                  value: '2321368@iub.edu.bd',
                ),
                Divider(height: 1, indent: 56, color: Color(0xFFF3F4F6)),
                _InfoRow(
                  icon: Icons.phone_outlined,
                  label: 'Phone',
                  value: '+8801553806448',
                ),
                Divider(height: 1, indent: 56, color: Color(0xFFF3F4F6)),
                _InfoRow(
                  icon: Icons.menu_book_outlined,
                  label: 'Department',
                  value: 'CSE',
                ),
                Divider(height: 1, indent: 56, color: Color(0xFFF3F4F6)),
                _InfoRow(
                  icon: Icons.calendar_month_outlined,
                  label: 'Semester',
                  value: 'Last Semester (Give ME "A" SIR)',
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),

          const Text(
            'Preferences',
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w700,
              color: Color(0xFF111827),
            ),
          ),

          const SizedBox(height: 10),

          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: const Color(0xFFE5E7EB)),
            ),
            child: Column(
              children: [
                SwitchListTile(
                  secondary: const _LeadingIconBox(
                    icon: Icons.notifications_none_rounded,
                  ),
                  title: const Text(
                    'Notifications',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF111827),
                    ),
                  ),
                  value: _notificationsEnabled,
                  activeTrackColor: const Color(0xFF2563EB),
                  onChanged: (v) => setState(() => _notificationsEnabled = v),
                ),
                const Divider(height: 1, indent: 56, color: Color(0xFFF3F4F6)),
                const ListTile(
                  leading: _LeadingIconBox(icon: Icons.schedule_rounded),
                  title: Text(
                    'Study reminder',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF111827),
                    ),
                  ),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        '8:00 PM',
                        style: TextStyle(
                          fontSize: 13,
                          color: Color(0xFF6B7280),
                        ),
                      ),
                      SizedBox(width: 4),
                      Icon(Icons.chevron_right, color: Color(0xFF9CA3AF)),
                    ],
                  ),
                ),
                const Divider(height: 1, indent: 56, color: Color(0xFFF3F4F6)),
                SwitchListTile(
                  secondary: const _LeadingIconBox(
                    icon: Icons.nightlight_round,
                  ),
                  title: const Text(
                    'Dark mode',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF111827),
                    ),
                  ),
                  value: _darkModeEnabled,
                  activeTrackColor: const Color(0xFF2563EB),
                  onChanged: (v) => setState(() => _darkModeEnabled = v),
                ),
              ],
            ),
          ),

          const SizedBox(height: 16),

          OutlinedButton(
            onPressed: () {},
            style: OutlinedButton.styleFrom(
              backgroundColor: Colors.white,
              foregroundColor: const Color(0xFFDC2626),
              side: const BorderSide(color: Color(0xFFE5E7EB)),
              padding: const EdgeInsets.symmetric(vertical: 14),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
            child: const Text(
              'Log out',
              style: TextStyle(fontSize: 14.5, fontWeight: FontWeight.w700),
            ),
          ),
        ],
      ),
    );
  }
}

class _LeadingIconBox extends StatelessWidget {
  final IconData icon;
  const _LeadingIconBox({required this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 34,
      height: 34,
      decoration: BoxDecoration(
        color: const Color(0xFFEFF6FF),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Icon(icon, size: 18, color: const Color(0xFF2563EB)),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _InfoRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
      child: Row(
        children: [
          _LeadingIconBox(icon: icon),
          const SizedBox(width: 12),
          Text(
            label,
            style: const TextStyle(
              fontSize: 13.5,
              fontWeight: FontWeight.w600,
              color: Color(0xFF111827),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              value,
              textAlign: TextAlign.right,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: Color(0xFF2563EB),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
