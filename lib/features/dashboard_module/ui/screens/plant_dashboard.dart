import 'package:flutter/material.dart';

// ─────────────────────────────────────────────
// APP COLORS
// ─────────────────────────────────────────────
class AppColors {
  static const Color leafGreen = Color(0xFF2E7D32);
  static const Color mintGreen = Color(0xFFA5D6A7);
  static const Color leafGreenLight = Color(0xFF0d986a);
  static const Color leafGreenDark = Color(0xFF4CAF50);
  static const Color leafGreenDarkMuted = Color(0xFF388E3C);

  static Color primary(BuildContext context) =>
      Theme.of(context).brightness == Brightness.dark
      ? leafGreenDark
      : leafGreen;

  static Color primaryMuted(BuildContext context) =>
      Theme.of(context).brightness == Brightness.dark
      ? leafGreenDarkMuted
      : leafGreenLight;

  static Color surface(BuildContext context) =>
      Theme.of(context).brightness == Brightness.dark
      ? const Color(0xFF1E2A1E)
      : const Color(0xFFF1F8F1);

  static Color cardBg(BuildContext context) =>
      Theme.of(context).brightness == Brightness.dark
      ? const Color(0xFF243024)
      : Colors.white;

  static Color badgeHealthy(BuildContext context) =>
      Theme.of(context).brightness == Brightness.dark
      ? const Color(0xFF2E7D32)
      : const Color(0xFFE8F5E9);

  static Color badgeWater(BuildContext context) =>
      Theme.of(context).brightness == Brightness.dark
      ? const Color(0xFF1565C0)
      : const Color(0xFFE3F2FD);
}

// ─────────────────────────────────────────────
// PLANT MODEL
// ─────────────────────────────────────────────
enum PlantStatus { healthy, needsWater }

class Plant {
  final String id;
  final String name;
  final String image; // asset or emoji fallback
  final String lastWatered;
  final double health; // 0.0 – 1.0
  final PlantStatus status;

  const Plant({
    required this.id,
    required this.name,
    required this.image,
    required this.lastWatered,
    required this.health,
    required this.status,
  });
}

// ─────────────────────────────────────────────
// DUMMY DATA
// ─────────────────────────────────────────────
final List<Plant> dummyPlants = [
  const Plant(
    id: '1',
    name: 'Monstera',
    image: '🌿',
    lastWatered: '2 days ago',
    health: 0.92,
    status: PlantStatus.healthy,
  ),
  const Plant(
    id: '2',
    name: 'Peace Lily',
    image: '🌸',
    lastWatered: '5 days ago',
    health: 0.55,
    status: PlantStatus.needsWater,
  ),
  const Plant(
    id: '3',
    name: 'Snake Plant',
    image: '🌱',
    lastWatered: '1 day ago',
    health: 0.88,
    status: PlantStatus.healthy,
  ),
  const Plant(
    id: '4',
    name: 'Pothos',
    image: '🍃',
    lastWatered: '4 days ago',
    health: 0.62,
    status: PlantStatus.needsWater,
  ),
  const Plant(
    id: '5',
    name: 'Fern',
    image: '🌾',
    lastWatered: '1 day ago',
    health: 0.97,
    status: PlantStatus.healthy,
  ),
];

final List<Map<String, dynamic>> todaysTasks = [
  {
    'icon': Icons.water_drop_rounded,
    'title': 'Water Peace Lily',
    'subtitle': 'Last watered 5 days ago',
    'color': const Color(0xFF1565C0),
    'done': false,
  },
  {
    'icon': Icons.water_drop_rounded,
    'title': 'Water Pothos',
    'subtitle': 'Last watered 4 days ago',
    'color': const Color(0xFF1565C0),
    'done': false,
  },
  {
    'icon': Icons.wb_sunny_rounded,
    'title': 'Sunlight for Monstera',
    'subtitle': 'Move near window for 2 hrs',
    'color': const Color(0xFFE65100),
    'done': true,
  },
  {
    'icon': Icons.wb_sunny_rounded,
    'title': 'Rotate Snake Plant',
    'subtitle': 'Even sun exposure needed',
    'color': const Color(0xFFE65100),
    'done': false,
  },
];

final List<Map<String, dynamic>> upcomingSchedule = [
  {
    'day': 'Tomorrow',
    'action': 'Fertilise Monstera',
    'icon': Icons.science_rounded,
    'color': Color(0xFF6A1B9A),
  },
  {
    'day': 'Wed, Apr 2',
    'action': 'Repot Peace Lily',
    'icon': Icons.yard_rounded,
    'color': Color(0xFF2E7D32),
  },
  {
    'day': 'Fri, Apr 4',
    'action': 'Mist all plants',
    'icon': Icons.water_rounded,
    'color': Color(0xFF0277BD),
  },
  {
    'day': 'Sun, Apr 6',
    'action': 'Prune Pothos',
    'icon': Icons.content_cut_rounded,
    'color': Color(0xFF558B2F),
  },
];

// ─────────────────────────────────────────────
// MAIN ENTRY (demo wrapper)
// ─────────────────────────────────────────────
void main() {
  runApp(
    MaterialApp(
      title: 'Plant Care',
      theme: ThemeData(
        brightness: Brightness.light,
        colorSchemeSeed: AppColors.leafGreen,
        useMaterial3: true,
      ),
      darkTheme: ThemeData(
        brightness: Brightness.dark,
        colorSchemeSeed: AppColors.leafGreenDark,
        useMaterial3: true,
      ),
      home: const PlantCareDashboard(),
      debugShowCheckedModeBanner: false,
    ),
  );
}

// ─────────────────────────────────────────────
// DASHBOARD SCREEN
// ─────────────────────────────────────────────
class PlantCareDashboard extends StatelessWidget {
  const PlantCareDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    final Color bg = AppColors.surface(context);
    return Scaffold(
      backgroundColor: bg,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.symmetric(vertical: 16),
          children: [
            // 1. Header
            const _HeaderSection(),
            const SizedBox(height: 20),

            // 2. My Plants horizontal list
            _SectionLabel(label: 'My Plants 🪴'),
            const SizedBox(height: 12),
            const _HorizontalPlantList(),
            const SizedBox(height: 20),

            // 3. Today's Tasks
            _SectionLabel(label: "Today's Tasks"),
            const SizedBox(height: 12),
            const _TodaysTasksCard(),
            const SizedBox(height: 20),

            // 4. Plant Health
            _SectionLabel(label: 'Plant Health'),
            const SizedBox(height: 12),
            const _PlantHealthSection(),
            const SizedBox(height: 20),

            // 5. Upcoming Schedule
            _SectionLabel(label: 'Upcoming Schedule 📅'),
            const SizedBox(height: 12),
            const _UpcomingScheduleSection(),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────
// SECTION LABEL
// ─────────────────────────────────────────────
class _SectionLabel extends StatelessWidget {
  final String label;
  const _SectionLabel({required this.label});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Text(
        label,
        style: Theme.of(context).textTheme.titleMedium?.copyWith(
          fontWeight: FontWeight.w700,
          color: AppColors.primary(context),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────
// 1. HEADER SECTION
// ─────────────────────────────────────────────
class _HeaderSection extends StatelessWidget {
  const _HeaderSection();

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Good Morning, Alex ☀️',
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w800,
                    color: isDark ? Colors.white : const Color(0xFF1B3A1F),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Take care of your plants 🌿',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: isDark ? Colors.white60 : const Color(0xFF5A7A5E),
                  ),
                ),
              ],
            ),
          ),
          // Avatar / icon
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: AppColors.primary(context).withOpacity(0.12),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              Icons.eco_rounded,
              color: AppColors.primary(context),
              size: 26,
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────
// 2. HORIZONTAL PLANT LIST
// ─────────────────────────────────────────────
class _HorizontalPlantList extends StatelessWidget {
  const _HorizontalPlantList();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 160,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        itemCount: dummyPlants.length,
        separatorBuilder: (_, __) => const SizedBox(width: 12),
        itemBuilder: (context, index) => PlantCard(plant: dummyPlants[index]),
      ),
    );
  }
}

// ─────────────────────────────────────────────
// REUSABLE: PlantCard
// ─────────────────────────────────────────────
class PlantCard extends StatelessWidget {
  final Plant plant;
  const PlantCard({super.key, required this.plant});

  @override
  Widget build(BuildContext context) {
    final bool isHealthy = plant.status == PlantStatus.healthy;
    final Color cardBg = AppColors.cardBg(context);
    final bool isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      width: 110,
      decoration: BoxDecoration(
        color: cardBg,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(isDark ? 0.3 : 0.06),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Emoji plant illustration
            Container(
              width: double.infinity,
              height: 56,
              decoration: BoxDecoration(
                color: AppColors.primary(context).withOpacity(0.08),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Center(
                child: Text(plant.image, style: const TextStyle(fontSize: 30)),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              plant.name,
              style: Theme.of(context).textTheme.labelLarge?.copyWith(
                fontWeight: FontWeight.w700,
                color: isDark ? Colors.white : const Color(0xFF1B3A1F),
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 6),
            // Status badge
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
              decoration: BoxDecoration(
                color: isHealthy
                    ? AppColors.badgeHealthy(context)
                    : AppColors.badgeWater(context),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                isHealthy ? '✅ Healthy' : '💧 Water',
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: isHealthy
                      ? (isDark ? AppColors.mintGreen : AppColors.leafGreen)
                      : (isDark
                            ? const Color(0xFF90CAF9)
                            : const Color(0xFF1565C0)),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────
// 3. TODAY'S TASKS CARD
// ─────────────────────────────────────────────
class _TodaysTasksCard extends StatelessWidget {
  const _TodaysTasksCard();

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.cardBg(context),
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(isDark ? 0.3 : 0.06),
              blurRadius: 10,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          children: List.generate(todaysTasks.length, (index) {
            final task = todaysTasks[index];
            return TaskTile(
              icon: task['icon'] as IconData,
              title: task['title'] as String,
              subtitle: task['subtitle'] as String,
              iconColor: task['color'] as Color,
              isDone: task['done'] as bool,
              showDivider: index < todaysTasks.length - 1,
            );
          }),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────
// REUSABLE: TaskTile
// ─────────────────────────────────────────────
class TaskTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final Color iconColor;
  final bool isDone;
  final bool showDivider;

  const TaskTile({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.iconColor,
    this.isDone = false,
    this.showDivider = true,
  });

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Row(
            children: [
              // Icon circle
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: iconColor.withOpacity(isDark ? 0.2 : 0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: iconColor, size: 20),
              ),
              const SizedBox(width: 12),
              // Text
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                        decoration: isDone ? TextDecoration.lineThrough : null,
                        color: isDone
                            ? (isDark ? Colors.white38 : Colors.black38)
                            : null,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      subtitle,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: isDark ? Colors.white38 : Colors.black45,
                      ),
                    ),
                  ],
                ),
              ),
              // Done check
              Icon(
                isDone
                    ? Icons.check_circle_rounded
                    : Icons.radio_button_unchecked_rounded,
                color: isDone
                    ? AppColors.primary(context)
                    : (isDark ? Colors.white24 : Colors.black26),
                size: 22,
              ),
            ],
          ),
        ),
        if (showDivider)
          Divider(
            height: 1,
            indent: 16,
            endIndent: 16,
            color: isDark ? Colors.white10 : Colors.black.withOpacity(0.06),
          ),
      ],
    );
  }
}

// ─────────────────────────────────────────────
// 4. PLANT HEALTH SECTION
// ─────────────────────────────────────────────
class _PlantHealthSection extends StatelessWidget {
  const _PlantHealthSection();

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    // Show top 3 plants by health relevance
    final plants = dummyPlants.take(3).toList();
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.cardBg(context),
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(isDark ? 0.3 : 0.06),
              blurRadius: 10,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          children: plants
              .asMap()
              .entries
              .map(
                (e) => Padding(
                  padding: EdgeInsets.only(
                    bottom: e.key < plants.length - 1 ? 16 : 0,
                  ),
                  child: HealthProgressWidget(plant: e.value),
                ),
              )
              .toList(),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────
// REUSABLE: HealthProgressWidget
// ─────────────────────────────────────────────
class HealthProgressWidget extends StatelessWidget {
  final Plant plant;
  const HealthProgressWidget({super.key, required this.plant});

  Color _healthColor(double health, bool isDark) {
    if (health >= 0.75) {
      return isDark ? AppColors.leafGreenDark : AppColors.leafGreen;
    } else if (health >= 0.5) {
      return isDark ? const Color(0xFFF9A825) : const Color(0xFFF57F17);
    } else {
      return isDark ? const Color(0xFFEF5350) : const Color(0xFFC62828);
    }
  }

  String _healthLabel(double health) {
    if (health >= 0.75) return 'Great';
    if (health >= 0.5) return 'Fair';
    return 'Poor';
  }

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    final Color barColor = _healthColor(plant.health, isDark);
    final int percent = (plant.health * 100).round();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(plant.image, style: const TextStyle(fontSize: 18)),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                plant.name,
                style: Theme.of(
                  context,
                ).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600),
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
              decoration: BoxDecoration(
                color: barColor.withOpacity(isDark ? 0.2 : 0.1),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                '${_healthLabel(plant.health)} · $percent%',
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: barColor,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: LinearProgressIndicator(
            value: plant.health,
            minHeight: 8,
            backgroundColor: barColor.withOpacity(isDark ? 0.15 : 0.12),
            valueColor: AlwaysStoppedAnimation<Color>(barColor),
          ),
        ),
      ],
    );
  }
}

// ─────────────────────────────────────────────
// 5. UPCOMING SCHEDULE SECTION
// ─────────────────────────────────────────────
class _UpcomingScheduleSection extends StatelessWidget {
  const _UpcomingScheduleSection();

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.cardBg(context),
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(isDark ? 0.3 : 0.06),
              blurRadius: 10,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          children: List.generate(upcomingSchedule.length, (index) {
            final item = upcomingSchedule[index];
            return _ScheduleTile(
              day: item['day'] as String,
              action: item['action'] as String,
              icon: item['icon'] as IconData,
              color: item['color'] as Color,
              showDivider: index < upcomingSchedule.length - 1,
            );
          }),
        ),
      ),
    );
  }
}

class _ScheduleTile extends StatelessWidget {
  final String day;
  final String action;
  final IconData icon;
  final Color color;
  final bool showDivider;

  const _ScheduleTile({
    required this.day,
    required this.action,
    required this.icon,
    required this.color,
    this.showDivider = true,
  });

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: color.withOpacity(isDark ? 0.2 : 0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: color, size: 20),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  action,
                  style: Theme.of(
                    context,
                  ).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: AppColors.primary(context).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  day,
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    color: AppColors.primary(context),
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
        ),
        if (showDivider)
          Divider(
            height: 1,
            indent: 16,
            endIndent: 16,
            color: isDark ? Colors.white10 : Colors.black.withOpacity(0.06),
          ),
      ],
    );
  }
}
