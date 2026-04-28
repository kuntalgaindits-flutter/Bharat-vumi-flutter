// import 'package:bharat_bhumi/core/helpers/extensions/lang_extension.dart';
// import 'package:bharat_bhumi/l10n/app_localizations.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:ionicons/ionicons.dart';

// import 'package:bharat_bhumi/core/constants/app_colors.dart';
// import 'package:bharat_bhumi/core/helpers/custom_snackbar.dart';
// import 'package:bharat_bhumi/core/helpers/loader.dart';
// import 'package:bharat_bhumi/core/services/route_generator.dart';
// import 'package:bharat_bhumi/core/utils/auth_guard.dart';
// import 'package:bharat_bhumi/features/auth_module/model/auth_model.dart';
// import 'package:bharat_bhumi/features/auth_module/ui/provider/login_provider.dart';
// import 'package:bharat_bhumi/features/order_module/provider/order_provider.dart';
// import 'package:bharat_bhumi/features/profile_module/provider/user_provider.dart';
// import 'package:bharat_bhumi/features/profile_module/ui/widget/bottom_sheet.dart';
// import 'package:bharat_bhumi/features/wishlist_module/ui/provider/wishlist_provider.dart';

// class UserProfileScreen extends ConsumerStatefulWidget {
//   final bool isHome;
//   const UserProfileScreen({super.key, this.isHome = false});

//   @override
//   ConsumerState<UserProfileScreen> createState() => _UserProfileScreenState();
// }

// class _UserProfileScreenState extends ConsumerState<UserProfileScreen> {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: AppColors.white,
//       body: SafeArea(
//         child: SingleChildScrollView(
//           child: Column(
//             children: [
//               _buildHeader(),
//               _buildProfileCard(),
//               const SizedBox(height: 20),
//               _buildStatsSection(),
//               const SizedBox(height: 24),
//               _buildMenuSection(),
//               const SizedBox(height: 24),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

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
//                 size: 24,
//                 color: Color(0xff435B71),
//               ),
//             ),
//           Text(
//             context.t.profile,
//             style: TextStyle(
//               fontSize: 24,
//               fontWeight: FontWeight.bold,
//               color: Color(0xff002140),
//             ),
//           ),
//           const Spacer(),
//           IconButton(
//             onPressed: () {
//               Navigator.pushNamed(context, RouteGenerator.kSettings);
//             },
//             icon: const Icon(
//               Ionicons.settings_outline,
//               size: 24,
//               color: Color(0xff435B71),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildProfileCard() {
//     final userAsync = ref.watch(userProvider);

//     return userAsync.when(
//       loading: () => loaderWidget(),
//       error: (err, stack) => errorGuard(context, err),
//       data: (data) {
//         final user = data.loggedInUser;
//         return Container(
//           width: double.infinity,
//           margin: const EdgeInsets.symmetric(horizontal: 16),
//           padding: const EdgeInsets.all(24),
//           decoration: BoxDecoration(
//             gradient: LinearGradient(
//               colors: [AppColors.leafGreen, AppColors.leafGreenLight],
//               begin: Alignment.topLeft,
//               end: Alignment.bottomRight,
//             ),
//             borderRadius: BorderRadius.circular(24),
//             boxShadow: [
//               BoxShadow(
//                 color: AppColors.leafGreen.withOpacity(0.3),
//                 blurRadius: 20,
//                 offset: const Offset(0, 10),
//               ),
//             ],
//           ),
//           child: Column(
//             children: [
//               Stack(
//                 children: [
//                   Container(
//                     decoration: BoxDecoration(
//                       shape: BoxShape.circle,
//                       border: Border.all(color: Colors.white, width: 4),
//                       boxShadow: [
//                         BoxShadow(
//                           color: Colors.black.withOpacity(0.1),
//                           blurRadius: 15,
//                           offset: const Offset(0, 5),
//                         ),
//                       ],
//                     ),
//                     child: CircleAvatar(
//                       radius: 50,
//                       backgroundColor: Colors.white,
//                       backgroundImage: AssetImage('assets/temp/pic.jpg'),
//                       // child: Icon(
//                       //   Icons.person,
//                       //   size: 50,
//                       //   color: AppColors.leafGreen.withOpacity(0.3),
//                       // ),
//                     ),
//                   ),
//                   Positioned(
//                     bottom: 0,
//                     right: 0,
//                     child: Container(
//                       padding: const EdgeInsets.all(8),
//                       decoration: BoxDecoration(
//                         color: Colors.white,
//                         shape: BoxShape.circle,
//                         boxShadow: [
//                           BoxShadow(
//                             color: Colors.black.withOpacity(0.1),
//                             blurRadius: 10,
//                           ),
//                         ],
//                       ),
//                       child: const Icon(
//                         Ionicons.camera,
//                         size: 18,
//                         color: AppColors.leafGreen,
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//               const SizedBox(height: 16),
//               Text(
//                 user.name ?? "",
//                 style: TextStyle(
//                   fontSize: 24,
//                   fontWeight: FontWeight.bold,
//                   color: Colors.white,
//                 ),
//               ),
//               const SizedBox(height: 4),
//               Text(
//                 user.email ?? "",
//                 style: TextStyle(fontSize: 14, color: Colors.white70),
//               ),
//               const SizedBox(height: 16),
//               // Container(
//               //   padding: const EdgeInsets.symmetric(
//               //     horizontal: 20,
//               //     vertical: 8,
//               //   ),
//               //   decoration: BoxDecoration(
//               //     color: Colors.white.withOpacity(0.2),
//               //     borderRadius: BorderRadius.circular(20),
//               //   ),
//               //   child: Row(
//               //     mainAxisSize: MainAxisSize.min,
//               //     children: [
//               //       const Icon(Icons.verified, color: Colors.white, size: 18),
//               //       const SizedBox(width: 8),
//               //       const Text(
//               //         'Verified Member',
//               //         style: TextStyle(
//               //           color: Colors.white,
//               //           fontWeight: FontWeight.w600,
//               //           fontSize: 13,
//               //         ),
//               //       ),
//               //     ],
//               //   ),
//               // ),
//             ],
//           ),
//         );
//       },
//     );
//   }

//   Widget _buildStatsSection() {
//     final orderCnt = ref.watch(orderProvider).length;
//     final wishlistCnt = ref.watch(wishlistProductsProvider).length;
//     final plantCnt = ref
//         .watch(orderProvider)
//         .expand((order) => order.items)
//         .length;

//     return Container(
//       margin: const EdgeInsets.symmetric(horizontal: 16),
//       padding: const EdgeInsets.all(20),
//       decoration: BoxDecoration(
//         color: AppColors.cardBackgroundLight,
//         borderRadius: BorderRadius.circular(20),
//         border: Border.all(
//           color: AppColors.leafGreen.withOpacity(0.15),
//           width: 1.5,
//         ),
//       ),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceAround,
//         children: [
//           _buildStatItem(
//             Ionicons.bag_handle_outline,
//             orderCnt.toString(),
//             context.t.orders,
//           ),
//           _buildDivider(),
//           _buildStatItem(
//             Ionicons.heart_outline,
//             wishlistCnt.toString(),
//             context.t.wishlist,
//           ),
//           _buildDivider(),
//           _buildStatItem(
//             Ionicons.leaf_outline,
//             plantCnt.toString(),
//             context.t.plants,
//             // color: AppColors.leafGreen,
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildStatItem(IconData icon, String value, String label) {
//     return Column(
//       children: [
//         Container(
//           padding: const EdgeInsets.all(12),
//           decoration: BoxDecoration(
//             color: AppColors.leafGreen.withOpacity(0.1),
//             borderRadius: BorderRadius.circular(12),
//           ),
//           child: Icon(icon, color: AppColors.leafGreen, size: 24),
//         ),
//         const SizedBox(height: 8),
//         Text(
//           value,
//           style: const TextStyle(
//             fontSize: 20,
//             fontWeight: FontWeight.bold,
//             color: Color(0xff002140),
//           ),
//         ),
//         const SizedBox(height: 4),
//         Text(
//           label,
//           style: const TextStyle(fontSize: 13, color: Color(0xff435B71)),
//         ),
//       ],
//     );
//   }

//   Widget _buildDivider() {
//     return Container(
//       height: 50,
//       width: 1,
//       color: AppColors.leafGreen.withOpacity(0.2),
//     );
//   }

//   Widget _buildMenuSection() {
//     final userAsync = ref.watch(userProvider);

//     return userAsync.when(
//       loading: () => const SizedBox.shrink(),
//       error: (error, stackTrace) => const SizedBox.shrink(),
//       data: (data) {
//         final user = data.loggedInUser;
//         return Container(
//           margin: const EdgeInsets.symmetric(horizontal: 16),
//           decoration: BoxDecoration(
//             color: AppColors.cardBackgroundLight,
//             borderRadius: BorderRadius.circular(20),
//             border: Border.all(
//               color: AppColors.leafGreen.withOpacity(0.15),
//               width: 1.5,
//             ),
//           ),
//           child: Column(
//             children: [
//               _buildMenuItem(
//                 Ionicons.person_outline,
//                 context.t.edit,
//                 context.t.updateYourPersonalInformation,
//                 () {
//                   showEditProfileSheet(
//                     context,
//                     user: user,
//                   ); // pass the LoggedInUser
//                 },
//               ),

//               _buildMenuItem(
//                 Ionicons.location_outline,
//                 context.t.addresses,
//                 context.t.manageShippingAddresses,
//                 () {
//                   showAddressesSheet(context);
//                 },
//               ),

//               _buildMenuItem(
//                 Ionicons.card_outline,
//                 context.t.paymentMethods,
//                 context.t.manageYourPaymentOptions,
//                 () {
//                   showPaymentMethodsSheet(context);
//                 },
//               ),
//               _buildMenuDivider(),
//               _buildMenuItem(
//                 Ionicons.receipt_outline,
//                 context.t.myOrders,
//                 context.t.trackYourOrdersAndHistory,
//                 () {
//                   Navigator.pushNamed(context, RouteGenerator.kOrders);
//                 },
//               ),
//               _buildMenuDivider(),
//               _buildMenuItem(
//                 Ionicons.notifications_outline,
//                 context.t.notifications,
//                 context.t.configureNotificationPreferences,
//                 () {
//                   showNotificationsSheet(context);
//                 },
//               ),
//               _buildMenuDivider(),
//               _buildMenuItem(
//                 Ionicons.gift_outline,
//                 context.t.rewardsAndOffers,
//                 context.t.viewYourRewardsAndDiscounts,
//                 () {
//                   Navigator.of(
//                     context,
//                   ).pushNamed(RouteGenerator.kRewardsOffers);
//                 },
//                 showBadge: true,
//                 badgeText: '3',
//               ),
//               _buildMenuDivider(),
//               _buildMenuItem(
//                 Ionicons.help_circle_outline,
//                 context.t.helpAndSupport,
//                 context.t.getHelpWithYourOrders,
//                 () {
//                   showHelpSupportSheet(context);
//                 },
//               ),
//               _buildMenuDivider(),
//               _buildMenuItem(
//                 Ionicons.shield_checkmark_outline,
//                 context.t.privacyPolicyTitle,
//                 context.t.readOurPrivacyPolicy,
//                 () {
//                   showPrivacyPolicySheet(context);
//                 },
//               ),
//               _buildMenuDivider(),
//               _buildMenuItem(
//                 Ionicons.log_out_outline,
//                 context.t.logout,
//                 context.t.signOutOfYourAccount,
//                 () {
//                   _showLogoutDialog();
//                 },
//                 isDestructive: true,
//               ),
//             ],
//           ),
//         );
//       },
//     );
//   }

//   Widget _buildMenuItem(
//     IconData icon,
//     String title,
//     String subtitle,
//     VoidCallback onTap, {
//     bool isDestructive = false,
//     bool showBadge = false,
//     String badgeText = '',
//   }) {
//     return InkWell(
//       onTap: onTap,
//       borderRadius: BorderRadius.circular(20),
//       child: Padding(
//         padding: const EdgeInsets.all(16),
//         child: Row(
//           children: [
//             Container(
//               padding: const EdgeInsets.all(10),
//               decoration: BoxDecoration(
//                 color: isDestructive
//                     ? Colors.red.shade50
//                     : AppColors.leafGreen.withOpacity(0.1),
//                 borderRadius: BorderRadius.circular(12),
//               ),
//               child: Icon(
//                 icon,
//                 color: isDestructive
//                     ? Colors.red.shade400
//                     : AppColors.leafGreen,
//                 size: 22,
//               ),
//             ),
//             const SizedBox(width: 16),
//             Expanded(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Row(
//                     children: [
//                       Text(
//                         title,
//                         style: TextStyle(
//                           fontSize: 16,
//                           fontWeight: FontWeight.w600,
//                           color: isDestructive
//                               ? Colors.red.shade400
//                               : const Color(0xff002140),
//                         ),
//                       ),
//                       if (showBadge) ...[
//                         const SizedBox(width: 8),
//                         Container(
//                           padding: const EdgeInsets.symmetric(
//                             horizontal: 8,
//                             vertical: 2,
//                           ),
//                           decoration: BoxDecoration(
//                             color: Colors.red.shade400,
//                             borderRadius: BorderRadius.circular(10),
//                           ),
//                           child: Text(
//                             badgeText,
//                             style: const TextStyle(
//                               color: Colors.white,
//                               fontSize: 10,
//                               fontWeight: FontWeight.bold,
//                             ),
//                           ),
//                         ),
//                       ],
//                     ],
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

//   Widget _buildMenuDivider() {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 16),
//       child: Container(height: 1, color: AppColors.leafGreen.withOpacity(0.1)),
//     );
//   }

//   void _showLogoutDialog() {
//     showDialog(
//       context: context,
//       builder: (BuildContext context) {
//         return Dialog(
//           shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(24),
//           ),
//           child: Container(
//             padding: const EdgeInsets.all(24),
//             child: Column(
//               mainAxisSize: MainAxisSize.min,
//               children: [
//                 Container(
//                   padding: const EdgeInsets.all(16),
//                   decoration: BoxDecoration(
//                     color: AppColors.leafGreen.withValues(alpha: 0.15),
//                     shape: BoxShape.circle,
//                   ),
//                   child: Icon(
//                     Ionicons.log_out_outline,
//                     color: AppColors.leafGreen.withValues(alpha: 0.5),
//                     size: 40,
//                   ),
//                 ),
//                 const SizedBox(height: 20),
//                 const Text(
//                   'Logout',
//                   style: TextStyle(
//                     fontSize: 22,
//                     fontWeight: FontWeight.bold,
//                     color: Color(0xff002140),
//                   ),
//                 ),
//                 const SizedBox(height: 12),
//                 const Text(
//                   'Are you sure you want to logout from your account?',
//                   style: TextStyle(fontSize: 15, color: Color(0xff435B71)),
//                   textAlign: TextAlign.center,
//                 ),
//                 const SizedBox(height: 24),
//                 Row(
//                   children: [
//                     Expanded(
//                       child: OutlinedButton(
//                         onPressed: () => Navigator.pop(context),
//                         style: OutlinedButton.styleFrom(
//                           padding: const EdgeInsets.symmetric(vertical: 14),
//                           shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(12),
//                           ),
//                           side: BorderSide(color: Colors.grey.shade300),
//                         ),
//                         child: const Text(
//                           'Cancel',
//                           style: TextStyle(
//                             fontSize: 16,
//                             fontWeight: FontWeight.w600,
//                             color: Color(0xff435B71),
//                           ),
//                         ),
//                       ),
//                     ),
//                     const SizedBox(width: 12),
//                     Expanded(
//                       child: ElevatedButton(
//                         onPressed: () async {
//                           await ref.read(loginFormProvider.notifier).logout();

//                           Navigator.pop(context);

//                           Navigator.pushNamedAndRemoveUntil(
//                             context,
//                             "/auth",
//                             (_) => false,
//                           );

//                           successBar(context, 'Logged out successfully');
//                         },
//                         style: ElevatedButton.styleFrom(
//                           backgroundColor: AppColors.leafGreen,
//                           padding: const EdgeInsets.symmetric(vertical: 14),
//                           shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(12),
//                           ),
//                           elevation: 0,
//                         ),
//                         child: const Text(
//                           'Logout',
//                           style: TextStyle(
//                             fontSize: 16,
//                             fontWeight: FontWeight.w600,
//                             color: Colors.white,
//                           ),
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//           ),
//         );
//       },
//     );
//   }
// }

import 'package:bharat_bhumi/core/helpers/extensions/lang_extension.dart';
import 'package:bharat_bhumi/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ionicons/ionicons.dart';

import 'package:bharat_bhumi/core/constants/app_colors.dart';
import 'package:bharat_bhumi/core/helpers/custom_snackbar.dart';
import 'package:bharat_bhumi/core/helpers/loader.dart';
import 'package:bharat_bhumi/core/services/route_generator.dart';
import 'package:bharat_bhumi/core/utils/auth_guard.dart';
import 'package:bharat_bhumi/features/auth_module/model/auth_model.dart';
import 'package:bharat_bhumi/features/auth_module/ui/provider/login_provider.dart';
import 'package:bharat_bhumi/features/order_module/provider/order_provider.dart';
import 'package:bharat_bhumi/features/profile_module/provider/user_provider.dart';
import 'package:bharat_bhumi/features/profile_module/ui/widget/bottom_sheet.dart';
import 'package:bharat_bhumi/features/wishlist_module/ui/provider/wishlist_provider.dart';

class UserProfileScreen extends ConsumerStatefulWidget {
  final bool isHome;
  const UserProfileScreen({super.key, this.isHome = false});

  @override
  ConsumerState<UserProfileScreen> createState() => _UserProfileScreenState();
}

class _UserProfileScreenState extends ConsumerState<UserProfileScreen> {
  bool get _isDark => Theme.of(context).brightness == Brightness.dark;

  // ── Semantic color helpers ───────────────────────────────────────────────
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

  Color get _menuDivider =>
      _isDark ? AppColors.darkDivider : AppColors.leafGreen.withOpacity(0.1);

  Color get _iconBg => _isDark
      ? AppColors.leafGreenDarkMuted.withOpacity(0.2)
      : AppColors.leafGreen.withOpacity(0.1);

  Color get _activeGreen =>
      _isDark ? AppColors.leafGreenDark : AppColors.leafGreen;

  Color get _arrowColor =>
      _isDark ? AppColors.darkSecondaryText : Colors.grey.shade400;

  Color get _statDivider =>
      _isDark ? AppColors.darkDivider : AppColors.leafGreen.withOpacity(0.2);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _scaffold,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              _buildHeader(),
              _buildProfileCard(),
              const SizedBox(height: 20),
              _buildStatsSection(),
              const SizedBox(height: 24),
              _buildMenuSection(),
              const SizedBox(height: 24),
            ],
          ),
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
                size: 24,
                color: _subtitleColor,
              ),
            ),
          Text(
            context.t.profile,
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: _titleColor,
            ),
          ),
          const Spacer(),
          IconButton(
            onPressed: () =>
                Navigator.pushNamed(context, RouteGenerator.kSettings),
            icon: Icon(
              Ionicons.settings_outline,
              size: 24,
              color: _subtitleColor,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProfileCard() {
    final userAsync = ref.watch(userProvider);

    return userAsync.when(
      loading: () => loaderWidget(),
      error: (err, stack) => errorGuard(context, err),
      data: (data) {
        final user = data.loggedInUser;
        return Container(
          width: double.infinity,
          margin: const EdgeInsets.symmetric(horizontal: 16),
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: _isDark
                  ? [AppColors.leafGreenDark, AppColors.leafGreenDarkMuted]
                  : [AppColors.leafGreen, AppColors.leafGreenLight],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(24),
            boxShadow: [
              BoxShadow(
                color: _activeGreen.withOpacity(_isDark ? 0.2 : 0.3),
                blurRadius: 20,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: Column(
            children: [
              Stack(
                children: [
                  Container(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: 4),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.15),
                          blurRadius: 15,
                          offset: const Offset(0, 5),
                        ),
                      ],
                    ),
                    child: const CircleAvatar(
                      radius: 50,
                      backgroundColor: Colors.white,
                      backgroundImage: AssetImage('assets/temp/pic.jpg'),
                    ),
                  ),
                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 10,
                          ),
                        ],
                      ),
                      child: Icon(
                        Ionicons.camera,
                        size: 18,
                        color: _activeGreen,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Text(
                user.name ?? "",
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                user.email ?? "",
                style: const TextStyle(fontSize: 14, color: Colors.white70),
              ),
              const SizedBox(height: 16),
            ],
          ),
        );
      },
    );
  }

  Widget _buildStatsSection() {
    final orderCnt = ref.watch(orderProvider).length;
    final wishlistCnt = ref.watch(wishlistProductsProvider).length;
    final plantCnt = ref.watch(orderProvider).expand((o) => o.items).length;

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: _cardBg,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: _cardBorder, width: 1.5),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildStatItem(
            Ionicons.bag_handle_outline,
            orderCnt.toString(),
            context.t.orders,
          ),
          _buildStatDivider(),
          _buildStatItem(
            Ionicons.heart_outline,
            wishlistCnt.toString(),
            context.t.wishlist,
          ),
          _buildStatDivider(),
          _buildStatItem(
            Ionicons.leaf_outline,
            plantCnt.toString(),
            context.t.plants,
          ),
        ],
      ),
    );
  }

  Widget _buildStatItem(IconData icon, String value, String label) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: _iconBg,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: _activeGreen, size: 24),
        ),
        const SizedBox(height: 8),
        Text(
          value,
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: _titleColor,
          ),
        ),
        const SizedBox(height: 4),
        Text(label, style: TextStyle(fontSize: 13, color: _subtitleColor)),
      ],
    );
  }

  Widget _buildStatDivider() {
    return Container(height: 50, width: 1, color: _statDivider);
  }

  Widget _buildMenuSection() {
    final userAsync = ref.watch(userProvider);

    return userAsync.when(
      loading: () => const SizedBox.shrink(),
      error: (_, __) => const SizedBox.shrink(),
      data: (data) {
        final user = data.loggedInUser;
        return Container(
          margin: const EdgeInsets.symmetric(horizontal: 16),
          decoration: BoxDecoration(
            color: _cardBg,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: _cardBorder, width: 1.5),
          ),
          child: Column(
            children: [
              _buildMenuItem(
                Ionicons.person_outline,
                context.t.edit,
                context.t.updateYourPersonalInformation,
                () => showEditProfileSheet(context, user: user),
              ),
              _buildMenuItem(
                Ionicons.location_outline,
                context.t.addresses,
                context.t.manageShippingAddresses,
                () => showAddressesSheet(context),
              ),
              _buildMenuItem(
                Ionicons.card_outline,
                context.t.paymentMethods,
                context.t.manageYourPaymentOptions,
                () => showPaymentMethodsSheet(context),
              ),
              _buildMenuDivider(),
              _buildMenuItem(
                Ionicons.receipt_outline,
                context.t.myOrders,
                context.t.trackYourOrdersAndHistory,
                () => Navigator.pushNamed(context, RouteGenerator.kOrders),
              ),
              _buildMenuDivider(),
              _buildMenuItem(
                Ionicons.notifications_outline,
                context.t.notifications,
                context.t.configureNotificationPreferences,
                () => showNotificationsSheet(context),
              ),
              _buildMenuDivider(),
              _buildMenuItem(
                Ionicons.gift_outline,
                context.t.rewardsAndOffers,
                context.t.viewYourRewardsAndDiscounts,
                () => Navigator.of(
                  context,
                ).pushNamed(RouteGenerator.kRewardsOffers),
                showBadge: true,
                badgeText: '3',
              ),
              _buildMenuDivider(),
              _buildMenuItem(
                Ionicons.help_circle_outline,
                context.t.helpAndSupport,
                context.t.getHelpWithYourOrders,
                () => showHelpSupportSheet(context),
              ),
              _buildMenuDivider(),
              _buildMenuItem(
                Ionicons.shield_checkmark_outline,
                context.t.privacyPolicyTitle,
                context.t.readOurPrivacyPolicy,
                () => showPrivacyPolicySheet(context),
              ),
              _buildMenuDivider(),
              _buildMenuItem(
                Ionicons.log_out_outline,
                context.t.logout,
                context.t.signOutOfYourAccount,
                () => _showLogoutDialog(),
                isDestructive: true,
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildMenuItem(
    IconData icon,
    String title,
    String subtitle,
    VoidCallback onTap, {
    bool isDestructive = false,
    bool showBadge = false,
    String badgeText = '',
  }) {
    final destructiveBg = _isDark
        ? AppColors.darkError.withOpacity(0.12)
        : Colors.red.shade50;
    final destructiveColor = _isDark
        ? AppColors.darkError
        : Colors.red.shade400;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: isDestructive ? destructiveBg : _iconBg,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                icon,
                color: isDestructive ? destructiveColor : _activeGreen,
                size: 22,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        title,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: isDestructive ? destructiveColor : _titleColor,
                        ),
                      ),
                      if (showBadge) ...[
                        const SizedBox(width: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.red.shade400,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Text(
                            badgeText,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ],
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

  Widget _buildMenuDivider() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Container(height: 1, color: _menuDivider),
    );
  }

  void _showLogoutDialog() {
    showDialog(
      context: context,
      builder: (ctx) {
        final isDark = Theme.of(ctx).brightness == Brightness.dark;
        final dialogBg = isDark ? AppColors.darkSurface2 : Colors.white;
        final titleColor = isDark
            ? AppColors.darkPrimaryText
            : const Color(0xff002140);
        final subtitleColor = isDark
            ? AppColors.darkSecondaryText
            : const Color(0xff435B71);
        final cancelBorder = isDark
            ? AppColors.darkBorder
            : Colors.grey.shade300;
        final cancelTextColor = isDark
            ? AppColors.darkSecondaryText
            : const Color(0xff435B71);
        final activeGreen = isDark
            ? AppColors.leafGreenDark
            : AppColors.leafGreen;

        return Dialog(
          backgroundColor: dialogBg,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24),
          ),
          child: Container(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: activeGreen.withOpacity(0.15),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Ionicons.log_out_outline,
                    color: activeGreen.withOpacity(0.6),
                    size: 40,
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  'Logout',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: titleColor,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  'Are you sure you want to logout from your account?',
                  style: TextStyle(fontSize: 15, color: subtitleColor),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 24),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () => Navigator.pop(ctx),
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          side: BorderSide(color: cancelBorder),
                        ),
                        child: Text(
                          'Cancel',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: cancelTextColor,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () async {
                          await ref.read(loginFormProvider.notifier).logout();
                          Navigator.pop(ctx);
                          Navigator.pushNamedAndRemoveUntil(
                            context,
                            "/auth",
                            (_) => false,
                          );
                          successBar(context, 'Logged out successfully');
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: activeGreen,
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          elevation: 0,
                        ),
                        child: const Text(
                          'Logout',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
