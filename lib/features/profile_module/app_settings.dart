// import 'package:bharat_bhumi/core/helpers/extensions/lang_extension.dart';
// import 'package:bharat_bhumi/core/providers/locale_provider.dart';
// import 'package:bharat_bhumi/core/services/local_storage/shared_pref_impl.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:flutter_riverpod/legacy.dart';
// import 'package:ionicons/ionicons.dart';
// import 'package:package_info_plus/package_info_plus.dart';

// import 'package:bharat_bhumi/core/constants/app_colors.dart';

// // ── Providers ────────────────────────────────────────────────────────────────

// final darkModeProvider = StateNotifierProvider<DarkModeNotifier, bool>((ref) {
//   return DarkModeNotifier();
// });

// class DarkModeNotifier extends StateNotifier<bool> {
//   DarkModeNotifier() : super(false) {
//     _loadDarkMode();
//   }

//   Future<void> _loadDarkMode() async {
//     final prefs = SharedPrefImpl();
//     final isDark = await prefs.getDarkMode();
//     if (mounted) state = isDark;
//   }

//   Future<void> setDarkMode(bool value) async {
//     final prefs = SharedPrefImpl();
//     await prefs.setDarkMode(value);
//     if (mounted) state = value;
//   }
// }

// final languageProvider = StateProvider<String>((ref) => 'English');

// final distanceUnitProvider = StateProvider<DistanceUnit>(
//   (ref) => DistanceUnit.km,
// );

// enum DistanceUnit { km, miles }

// // ── Screen ───────────────────────────────────────────────────────────────────

// class SettingsScreen extends ConsumerStatefulWidget {
//   final bool isHome;
//   const SettingsScreen({super.key, this.isHome = false});

//   @override
//   ConsumerState<SettingsScreen> createState() => _SettingsScreenState();
// }

// class _SettingsScreenState extends ConsumerState<SettingsScreen> {
//   String _appVersion = '';
//   String _buildNumber = '';

//   @override
//   void initState() {
//     super.initState();
//     _loadAppVersion();
//   }

//   Future<void> _loadAppVersion() async {
//     final info = await PackageInfo.fromPlatform();
//     if (mounted) {
//       setState(() {
//         _appVersion = info.version;
//         _buildNumber = info.buildNumber;
//       });
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: AppColors.white,
//       body: SafeArea(
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             _buildHeader(),
//             const SizedBox(height: 8),
//             _buildSectionLabel('Appearance'),
//             _buildAppearanceSection(),
//             const SizedBox(height: 24),
//             _buildSectionLabel('Preferences'),
//             _buildPreferencesSection(),
//             const SizedBox(height: 24),
//             Spacer(),
//             _buildVersionFooter(_appVersion, _buildNumber),
//             const SizedBox(height: 24),
//           ],
//         ),
//       ),
//     );
//   }

//   // ── Header ──────────────────────────────────────────────────────────────

//   Widget _buildHeader() {
//     return Container(
//       padding: const EdgeInsets.all(16),
//       child: Row(
//         children: [
//           if (!widget.isHome)
//             IconButton(
//               onPressed: () => Navigator.pop(context),
//               icon: const Icon(
//                 Icons.arrow_back_ios_new,
//                 size: 22,
//                 color: Color(0xff435B71),
//               ),
//             ),
//           const Text(
//             'Settings',
//             style: TextStyle(
//               fontSize: 24,
//               fontWeight: FontWeight.bold,
//               color: Color(0xff002140),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   // ── Section label ────────────────────────────────────────────────────────

//   Widget _buildSectionLabel(String label) {
//     return Padding(
//       padding: const EdgeInsets.only(left: 20, bottom: 8),
//       child: Text(
//         label.toUpperCase(),
//         style: TextStyle(
//           fontSize: 11,
//           fontWeight: FontWeight.w700,
//           letterSpacing: 1.4,
//           color: AppColors.leafGreen.withOpacity(0.8),
//         ),
//       ),
//     );
//   }

//   // ── Card wrapper ─────────────────────────────────────────────────────────

//   Widget _buildCard(List<Widget> children) {
//     return Container(
//       margin: const EdgeInsets.symmetric(horizontal: 16),
//       decoration: BoxDecoration(
//         color: AppColors.cardBackgroundLight,
//         borderRadius: BorderRadius.circular(20),
//         border: Border.all(
//           color: AppColors.leafGreen.withOpacity(0.15),
//           width: 1.5,
//         ),
//       ),
//       child: Column(children: children),
//     );
//   }

//   Widget _buildCardDivider() {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 16),
//       child: Container(height: 1, color: AppColors.leafGreen.withOpacity(0.1)),
//     );
//   }

//   // ── Appearance ───────────────────────────────────────────────────────────

//   Widget _buildAppearanceSection() {
//     final isDark = ref.watch(darkModeProvider);

//     return _buildCard([
//       _buildToggleTile(
//         icon: isDark ? Ionicons.moon : Ionicons.sunny_outline,
//         title: context.t.darkMode,
//         subtitle: isDark
//             ? context.t.darkThemeEnabled
//             : context.t.lightThemeEnabled,
//         value: isDark,
//         onChanged: (val) =>
//             ref.read(darkModeProvider.notifier).setDarkMode(val),
//       ),
//     ]);
//   }

//   // ── Preferences ──────────────────────────────────────────────────────────

//   Widget _buildPreferencesSection() {
//     final language = ref.watch(languageProvider);
//     final unit = ref.watch(distanceUnitProvider);

//     return _buildCard([
//       _buildTappableTile(
//         icon: Ionicons.language_outline,
//         title: context.t.language,
//         subtitle: language,
//         onTap: () => _showLanguagePicker(),
//       ),
//       _buildCardDivider(),
//       _buildSegmentTile(
//         icon: Ionicons.map_outline,
//         title: context.t.distanceUnit,
//         subtitle: context.t.usedForDeliveryEstimates,
//         value: unit,
//         onChanged: (val) => ref.read(distanceUnitProvider.notifier).state = val,
//       ),
//     ]);
//   }

//   // ── About ────────────────────────────────────────────────────────────────

//   // ── Version footer ───────────────────────────────────────────────────────

//   Widget _buildVersionFooter(String version, String buildNumber) {
//     final versionText = version.isEmpty
//         ? 'Loading…'
//         : 'v$version (build $buildNumber)';

//     return Center(
//       child: Column(
//         children: [
//           // Leaf logo mark
//           Container(
//             width: 48,
//             height: 48,
//             decoration: BoxDecoration(
//               color: AppColors.leafGreen.withValues(alpha: 0.1),
//               shape: BoxShape.circle,
//             ),
//             child: Icon(Ionicons.leaf, color: AppColors.leafGreen, size: 22),
//           ),
//           const SizedBox(height: 10),
//           const Text(
//             'Bharat Bhumi',
//             style: TextStyle(
//               fontSize: 15,
//               fontWeight: FontWeight.w700,
//               color: Color(0xff002140),
//               letterSpacing: 0.3,
//             ),
//           ),
//           const SizedBox(height: 4),
//           Text(
//             versionText,
//             style: const TextStyle(
//               fontSize: 12,
//               color: Color(0xff435B71),
//               letterSpacing: 0.2,
//             ),
//           ),
//           const SizedBox(height: 12),
//           Text(
//             '© ${DateTime.now().year} Bharat Bhumi. ${context.t.allRightsReserved}',
//             style: TextStyle(
//               fontSize: 11,
//               color: const Color(0xff435B71).withValues(alpha: 0.6),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   // ── Tile widgets ─────────────────────────────────────────────────────────

//   Widget _buildToggleTile({
//     required IconData icon,
//     required String title,
//     required String subtitle,
//     required bool value,
//     required ValueChanged<bool> onChanged,
//   }) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
//       child: Row(
//         children: [
//           _buildIconBox(icon),
//           const SizedBox(width: 16),
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   title,
//                   style: const TextStyle(
//                     fontSize: 16,
//                     fontWeight: FontWeight.w600,
//                     color: Color(0xff002140),
//                   ),
//                 ),
//                 const SizedBox(height: 2),
//                 Text(
//                   subtitle,
//                   style: const TextStyle(
//                     fontSize: 13,
//                     color: Color(0xff435B71),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           Switch.adaptive(
//             value: value,
//             onChanged: onChanged,
//             activeColor: AppColors.leafGreen,
//             activeTrackColor: AppColors.leafGreen.withOpacity(0.3),
//             inactiveThumbColor: const Color(0xff435B71),
//             inactiveTrackColor: const Color(0xff435B71).withOpacity(0.15),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildTappableTile({
//     required IconData icon,
//     required String title,
//     required String subtitle,
//     required VoidCallback onTap,
//   }) {
//     return InkWell(
//       onTap: onTap,
//       borderRadius: BorderRadius.circular(20),
//       child: Padding(
//         padding: const EdgeInsets.all(16),
//         child: Row(
//           children: [
//             _buildIconBox(icon),
//             const SizedBox(width: 16),
//             Expanded(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     title,
//                     style: const TextStyle(
//                       fontSize: 16,
//                       fontWeight: FontWeight.w600,
//                       color: Color(0xff002140),
//                     ),
//                   ),
//                   const SizedBox(height: 2),
//                   Text(
//                     subtitle,
//                     style: const TextStyle(
//                       fontSize: 13,
//                       color: Color(0xff435B71),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//             Icon(
//               Icons.arrow_forward_ios,
//               size: 16,
//               color: Colors.grey.shade400,
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   /// Segmented control tile for km / miles
//   Widget _buildSegmentTile({
//     required IconData icon,
//     required String title,
//     required String subtitle,
//     required DistanceUnit value,
//     required ValueChanged<DistanceUnit> onChanged,
//   }) {
//     return Padding(
//       padding: const EdgeInsets.all(16),
//       child: Row(
//         children: [
//           _buildIconBox(icon),
//           const SizedBox(width: 16),
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   title,
//                   style: const TextStyle(
//                     fontSize: 16,
//                     fontWeight: FontWeight.w600,
//                     color: Color(0xff002140),
//                   ),
//                 ),
//                 const SizedBox(height: 2),
//                 Text(
//                   subtitle,
//                   style: const TextStyle(
//                     fontSize: 13,
//                     color: Color(0xff435B71),
//                   ),
//                 ),
//                 const SizedBox(height: 10),
//                 _SegmentedToggle(selected: value, onChanged: onChanged),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildIconBox(IconData icon) {
//     return Container(
//       padding: const EdgeInsets.all(10),
//       decoration: BoxDecoration(
//         color: AppColors.leafGreen.withOpacity(0.1),
//         borderRadius: BorderRadius.circular(12),
//       ),
//       child: Icon(icon, color: AppColors.leafGreen, size: 22),
//     );
//   }

//   // ── Language picker ───────────────────────────────────────────────────────

//   void _showLanguagePicker() {
//     const languages = [
//       ('English', 'en'),
//       ('हिन्दी (Hindi)', 'hi'),
//       ('বাংলা (Bengali)', 'bn'),
//       // 'తెలుగు (Telugu)',
//       // 'मराठी (Marathi)',
//       // 'தமிழ் (Tamil)',
//       // 'ગુજરાતી (Gujarati)',
//       // 'ಕನ್ನಡ (Kannada)',
//       // 'മലയാളം (Malayalam)',
//       // 'ਪੰਜਾਬੀ (Punjabi)',
//     ];

//     showModalBottomSheet(
//       context: context,
//       isScrollControlled: true,
//       backgroundColor: Colors.transparent,
//       builder: (_) {
//         return Container(
//           constraints: BoxConstraints(
//             maxHeight: MediaQuery.of(context).size.height * 0.6,
//           ),
//           decoration: const BoxDecoration(
//             color: Colors.white,
//             borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
//           ),
//           child: Column(
//             mainAxisSize: MainAxisSize.min,
//             children: [
//               // Handle
//               Container(
//                 margin: const EdgeInsets.only(top: 12),
//                 width: 40,
//                 height: 4,
//                 decoration: BoxDecoration(
//                   color: Colors.grey.shade300,
//                   borderRadius: BorderRadius.circular(2),
//                 ),
//               ),
//               Padding(
//                 padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
//                 child: Row(
//                   children: [
//                     Icon(
//                       Ionicons.language_outline,
//                       color: AppColors.leafGreen,
//                       size: 22,
//                     ),
//                     const SizedBox(width: 12),
//                     const Text(
//                       'Select Language',
//                       style: TextStyle(
//                         fontSize: 18,
//                         fontWeight: FontWeight.bold,
//                         color: Color(0xff002140),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//               const Divider(height: 1),
//               Flexible(
//                 child: ListView.separated(
//                   padding: const EdgeInsets.symmetric(vertical: 8),
//                   shrinkWrap: true,
//                   itemCount: languages.length,
//                   separatorBuilder: (_, __) => Padding(
//                     padding: const EdgeInsets.symmetric(horizontal: 16),
//                     child: Divider(
//                       height: 1,
//                       color: AppColors.leafGreen.withOpacity(0.1),
//                     ),
//                   ),
//                   itemBuilder: (_, i) {
//                     final lang = languages[i];
//                     final isSelected = ref.read(languageProvider) == lang;

//                     return ListTile(
//                       title: Text(
//                         lang.$1,
//                         style: TextStyle(
//                           fontSize: 15,
//                           fontWeight: isSelected
//                               ? FontWeight.w700
//                               : FontWeight.w500,
//                           color: isSelected
//                               ? AppColors.leafGreen
//                               : const Color(0xff002140),
//                         ),
//                       ),
//                       trailing: isSelected
//                           ? Icon(
//                               Icons.check_circle_rounded,
//                               color: AppColors.leafGreen,
//                               size: 20,
//                             )
//                           : null,
//                       onTap: () {
//                         ref.read(languageProvider.notifier).state = lang.$1;

//                         ref
//                             .read(localeProvider.notifier)
//                             .setLocale(Locale(lang.$2));

//                         Navigator.pop(context);
//                       },
//                     );
//                   },
//                 ),
//               ),
//             ],
//           ),
//         );
//       },
//     );
//   }
// }

// // ── Segmented toggle widget ───────────────────────────────────────────────────

// class _SegmentedToggle extends StatelessWidget {
//   final DistanceUnit selected;
//   final ValueChanged<DistanceUnit> onChanged;

//   const _SegmentedToggle({required this.selected, required this.onChanged});

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       height: 36,
//       decoration: BoxDecoration(
//         color: AppColors.leafGreen.withOpacity(0.08),
//         borderRadius: BorderRadius.circular(10),
//       ),
//       child: Row(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           _segment('km', DistanceUnit.km),
//           _segment('miles', DistanceUnit.miles),
//         ],
//       ),
//     );
//   }

//   Widget _segment(String label, DistanceUnit unit) {
//     final isActive = selected == unit;

//     return GestureDetector(
//       onTap: () => onChanged(unit),
//       child: AnimatedContainer(
//         duration: const Duration(milliseconds: 200),
//         curve: Curves.easeInOut,
//         padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 6),
//         decoration: BoxDecoration(
//           color: isActive ? AppColors.leafGreen : Colors.transparent,
//           borderRadius: BorderRadius.circular(9),
//           boxShadow: isActive
//               ? [
//                   BoxShadow(
//                     color: AppColors.leafGreen.withOpacity(0.25),
//                     blurRadius: 8,
//                     offset: const Offset(0, 2),
//                   ),
//                 ]
//               : null,
//         ),
//         child: Text(
//           label,
//           style: TextStyle(
//             fontSize: 13,
//             fontWeight: FontWeight.w600,
//             color: isActive ? Colors.white : const Color(0xff435B71),
//           ),
//         ),
//       ),
//     );
//   }
// }

import 'package:bharat_bhumi/core/helpers/extensions/lang_extension.dart';
import 'package:bharat_bhumi/core/providers/locale_provider.dart';
import 'package:bharat_bhumi/core/services/local_storage/shared_pref_impl.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:ionicons/ionicons.dart';
import 'package:package_info_plus/package_info_plus.dart';

import 'package:bharat_bhumi/core/constants/app_colors.dart';

// ── Providers ────────────────────────────────────────────────────────────────

final darkModeProvider = StateNotifierProvider<DarkModeNotifier, bool>(
  (ref) => DarkModeNotifier(),
);

class DarkModeNotifier extends StateNotifier<bool> {
  DarkModeNotifier() : super(false) {
    _loadDarkMode();
  }

  Future<void> _loadDarkMode() async {
    final isDark = await SharedPrefImpl().getDarkMode();
    if (mounted) state = isDark;
  }

  Future<void> setDarkMode(bool value) async {
    await SharedPrefImpl().setDarkMode(value);
    if (mounted) state = value;
  }
}

final languageProvider = StateProvider<String>((ref) => 'English');

final distanceUnitProvider = StateProvider<DistanceUnit>(
  (ref) => DistanceUnit.km,
);

enum DistanceUnit { km, miles }

// ── Screen ───────────────────────────────────────────────────────────────────

class SettingsScreen extends ConsumerStatefulWidget {
  final bool isHome;
  const SettingsScreen({super.key, this.isHome = false});

  @override
  ConsumerState<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends ConsumerState<SettingsScreen> {
  String _appVersion = '';
  String _buildNumber = '';

  bool get _isDark => Theme.of(context).brightness == Brightness.dark;

  Color get _scaffold =>
      _isDark ? AppColors.darkScaffoldBackground : AppColors.white;
  Color get _titleColor =>
      _isDark ? AppColors.darkPrimaryText : const Color(0xff002140);
  Color get _subtitleColor =>
      _isDark ? AppColors.darkSecondaryText : const Color(0xff435B71);
  Color get _cardBg =>
      _isDark ? AppColors.darkSurface2 : AppColors.cardBackgroundLight;
  Color get _cardBorder =>
      _isDark ? AppColors.darkBorder : AppColors.leafGreen.withOpacity(0.15);
  Color get _dividerColor =>
      _isDark ? AppColors.darkDivider : AppColors.leafGreen.withOpacity(0.1);
  Color get _activeGreen =>
      _isDark ? AppColors.leafGreenDark : AppColors.leafGreen;
  Color get _iconBg => _activeGreen.withOpacity(0.12);
  Color get _arrowColor =>
      _isDark ? AppColors.darkSecondaryText : Colors.grey.shade400;

  @override
  void initState() {
    super.initState();
    _loadAppVersion();
  }

  Future<void> _loadAppVersion() async {
    final info = await PackageInfo.fromPlatform();
    if (mounted)
      setState(() {
        _appVersion = info.version;
        _buildNumber = info.buildNumber;
      });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _scaffold,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeader(),
            const SizedBox(height: 8),
            _buildSectionLabel('Appearance'),
            _buildAppearanceSection(),
            const SizedBox(height: 24),
            _buildSectionLabel('Preferences'),
            _buildPreferencesSection(),
            const Spacer(),
            _buildVersionFooter(),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          if (!widget.isHome)
            IconButton(
              onPressed: () => Navigator.pop(context),
              icon: Icon(
                Icons.arrow_back_ios_new,
                size: 22,
                color: _subtitleColor,
              ),
            ),
          Text(
            'Settings',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: _titleColor,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionLabel(String label) {
    return Padding(
      padding: const EdgeInsets.only(left: 20, bottom: 8),
      child: Text(
        label.toUpperCase(),
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w700,
          letterSpacing: 1.4,
          color: _activeGreen.withOpacity(0.8),
        ),
      ),
    );
  }

  Widget _buildCard(List<Widget> children) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: _cardBg,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: _cardBorder, width: 1.5),
      ),
      child: Column(children: children),
    );
  }

  Widget _buildCardDivider() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Container(height: 1, color: _dividerColor),
    );
  }

  Widget _buildAppearanceSection() {
    final isDark = ref.watch(darkModeProvider);
    return _buildCard([
      _buildToggleTile(
        icon: isDark ? Ionicons.moon : Ionicons.sunny_outline,
        title: context.t.darkMode,
        subtitle: isDark
            ? context.t.darkThemeEnabled
            : context.t.lightThemeEnabled,
        value: isDark,
        onChanged: (val) =>
            ref.read(darkModeProvider.notifier).setDarkMode(val),
      ),
    ]);
  }

  Widget _buildPreferencesSection() {
    final language = ref.watch(languageProvider);
    final unit = ref.watch(distanceUnitProvider);
    return _buildCard([
      _buildTappableTile(
        icon: Ionicons.language_outline,
        title: context.t.language,
        subtitle: language,
        onTap: _showLanguagePicker,
      ),
      _buildCardDivider(),
      _buildSegmentTile(
        icon: Ionicons.map_outline,
        title: context.t.distanceUnit,
        subtitle: context.t.usedForDeliveryEstimates,
        value: unit,
        onChanged: (val) => ref.read(distanceUnitProvider.notifier).state = val,
      ),
    ]);
  }

  Widget _buildVersionFooter() {
    final versionText = _appVersion.isEmpty
        ? 'Loading…'
        : 'v$_appVersion (build $_buildNumber)';
    return Center(
      child: Column(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: _activeGreen.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(Ionicons.leaf, color: _activeGreen, size: 22),
          ),
          const SizedBox(height: 10),
          Text(
            'Bharat Bhumi',
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w700,
              color: _titleColor,
              letterSpacing: 0.3,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            versionText,
            style: TextStyle(
              fontSize: 12,
              color: _subtitleColor,
              letterSpacing: 0.2,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            '© ${DateTime.now().year} Bharat Bhumi. ${context.t.allRightsReserved}',
            style: TextStyle(
              fontSize: 11,
              color: _subtitleColor.withOpacity(0.6),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildToggleTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: Row(
        children: [
          _buildIconBox(icon),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: _titleColor,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: TextStyle(fontSize: 13, color: _subtitleColor),
                ),
              ],
            ),
          ),
          Switch.adaptive(
            value: value,
            onChanged: onChanged,
            activeColor: _activeGreen,
            activeTrackColor: _activeGreen.withOpacity(0.3),
            inactiveThumbColor: _isDark
                ? AppColors.darkSecondaryText
                : const Color(0xff435B71),
            inactiveTrackColor: _isDark
                ? AppColors.darkSurface3
                : const Color(0xff435B71).withOpacity(0.15),
          ),
        ],
      ),
    );
  }

  Widget _buildTappableTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            _buildIconBox(icon),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: _titleColor,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: TextStyle(fontSize: 13, color: _subtitleColor),
                  ),
                ],
              ),
            ),
            Icon(Icons.arrow_forward_ios, size: 16, color: _arrowColor),
          ],
        ),
      ),
    );
  }

  Widget _buildSegmentTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required DistanceUnit value,
    required ValueChanged<DistanceUnit> onChanged,
  }) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          _buildIconBox(icon),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: _titleColor,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: TextStyle(fontSize: 13, color: _subtitleColor),
                ),
                const SizedBox(height: 10),
                _SegmentedToggle(selected: value, onChanged: onChanged),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildIconBox(IconData icon) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: _iconBg,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Icon(icon, color: _activeGreen, size: 22),
    );
  }

  void _showLanguagePicker() {
    const languages = [
      ('English', 'en'),
      ('हिन्दी (Hindi)', 'hi'),
      ('বাংলা (Bengali)', 'bn'),
    ];

    final isDark = _isDark;
    final sheetBg = isDark ? AppColors.darkSurface2 : Colors.white;
    final titleColor = isDark
        ? AppColors.darkPrimaryText
        : const Color(0xff002140);
    final handleColor = isDark ? AppColors.darkDivider : Colors.grey.shade300;
    final dividerColor = isDark
        ? AppColors.darkDivider
        : AppColors.leafGreen.withOpacity(0.1);
    final activeGreen = isDark ? AppColors.leafGreenDark : AppColors.leafGreen;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => Container(
        constraints: BoxConstraints(
          maxHeight: MediaQuery.of(context).size.height * 0.6,
        ),
        decoration: BoxDecoration(
          color: sheetBg,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              margin: const EdgeInsets.only(top: 12),
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: handleColor,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
              child: Row(
                children: [
                  Icon(Ionicons.language_outline, color: activeGreen, size: 22),
                  const SizedBox(width: 12),
                  Text(
                    'Select Language',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: titleColor,
                    ),
                  ),
                ],
              ),
            ),
            Divider(height: 1, color: dividerColor),
            Flexible(
              child: ListView.separated(
                padding: const EdgeInsets.symmetric(vertical: 8),
                shrinkWrap: true,
                itemCount: languages.length,
                separatorBuilder: (_, __) => Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Divider(height: 1, color: dividerColor),
                ),
                itemBuilder: (_, i) {
                  final lang = languages[i];
                  final isSelected = ref.read(languageProvider) == lang.$1;
                  return ListTile(
                    title: Text(
                      lang.$1,
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: isSelected
                            ? FontWeight.w700
                            : FontWeight.w500,
                        color: isSelected ? activeGreen : titleColor,
                      ),
                    ),
                    trailing: isSelected
                        ? Icon(
                            Icons.check_circle_rounded,
                            color: activeGreen,
                            size: 20,
                          )
                        : null,
                    onTap: () {
                      ref.read(languageProvider.notifier).state = lang.$1;
                      ref
                          .read(localeProvider.notifier)
                          .setLocale(Locale(lang.$2));
                      Navigator.pop(context);
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Segmented toggle ──────────────────────────────────────────────────────────

class _SegmentedToggle extends StatelessWidget {
  final DistanceUnit selected;
  final ValueChanged<DistanceUnit> onChanged;
  const _SegmentedToggle({required this.selected, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final activeGreen = isDark ? AppColors.leafGreenDark : AppColors.leafGreen;

    return Container(
      height: 36,
      decoration: BoxDecoration(
        color: activeGreen.withOpacity(0.08),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _segment(context, 'km', DistanceUnit.km),
          _segment(context, 'miles', DistanceUnit.miles),
        ],
      ),
    );
  }

  Widget _segment(BuildContext context, String label, DistanceUnit unit) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final activeGreen = isDark ? AppColors.leafGreenDark : AppColors.leafGreen;
    final inactiveColor = isDark
        ? AppColors.darkSecondaryText
        : const Color(0xff435B71);
    final isActive = selected == unit;

    return GestureDetector(
      onTap: () => onChanged(unit),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeInOut,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 6),
        decoration: BoxDecoration(
          color: isActive ? activeGreen : Colors.transparent,
          borderRadius: BorderRadius.circular(9),
          boxShadow: isActive
              ? [
                  BoxShadow(
                    color: activeGreen.withOpacity(0.25),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ]
              : null,
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: isActive ? Colors.white : inactiveColor,
          ),
        ),
      ),
    );
  }
}
