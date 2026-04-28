import 'dart:ui';

import 'package:bharat_bhumi/core/helpers/fontsizes.dart';
import 'package:bharat_bhumi/features/auth_module/ui/auth_screen.dart';
import 'package:bharat_bhumi/features/auth_module/ui/forgot_screen.dart';
import 'package:bharat_bhumi/features/cart/ui/cart_screen.dart';
import 'package:bharat_bhumi/features/cart/ui/checkout_screen.dart';
import 'package:bharat_bhumi/features/feed_module/ui/feed_screen.dart';
import 'package:bharat_bhumi/features/feed_module/ui/product_screen.dart';
import 'package:bharat_bhumi/features/feed_module/ui/search_screen.dart';
import 'package:bharat_bhumi/features/home_module/ui/home_screen.dart';
import 'package:bharat_bhumi/features/order_module/ui/order_screen.dart';
import 'package:bharat_bhumi/features/profile_module/app_settings.dart';
import 'package:bharat_bhumi/features/profile_module/ui/profile_screen.dart';
import 'package:bharat_bhumi/features/ar_vr/ui/ar_view_screen.dart';
import 'package:bharat_bhumi/features/profile_module/ui/widget/coupons_screen.dart';
import 'package:bharat_bhumi/features/splash_module/ui/splash_screen.dart';
import 'package:flutter/material.dart';

class RouteGenerator {
  // write your route constants here
  static const String kSplash = "/";

  // ---------- AUTH ---------------------
  static const String kAuth = "/auth";
  static const String kForgot = "/forgot";
  static const String kOtp = "/otp";

  // ---------- HOME ---------------------
  static const String kHome = "/home";

  // ---------- FEED ---------------------
  static const String kFeed = "/feed";
  static const String kProduct = "/product";
  static const String kSearch = "/search";

  // ---------- CART ---------------------
  static const String kCart = "/cart";
  static const String kCheckout = "/checkout";

  // ---------- PROFILE ------------------
  static const String kProfile = "/profile";
  static const String kRewardsOffers = "/rewards-offers";
  static const String kSettings = "/settings";

  // ---------- ORDER ---------------------
  static const String kOrders = "/orders";

  // ---------- AR/VR ---------------------
  static const String kArView = "/ar-view";

  // navigator
  static GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

  // generate routes method
  static Route<dynamic> generateRoute(RouteSettings settings) {
    final args = settings.arguments;

    switch (settings.name) {
      case kSplash:
        return _animatedPageRoute(const SplashScreen());
      case kAuth:
        return _animatedPageRoute(AuthScreen());

      case kForgot:
        return _animatedPageRoute(const ForgotPasswordScreen());
      case kHome:
        return _animatedPageRoute(const HomeScreen());
      case kOtp:
        return _animatedPageRoute(const OtpVerificationScreen());
      case kFeed:
        return _animatedPageRoute(const FeedScreen());
      case kProduct:
        return _animatedPageRoute(const ProductDetailsScreen());
      case kSearch:
        return _animatedPageRoute(const SearchScreen());
      case kCart:
        return _animatedPageRoute(const CartScreen());
      case kCheckout:
        return _animatedPageRoute(const CheckoutScreen());
      case kProfile:
        return _animatedPageRoute(const UserProfileScreen());
      case kRewardsOffers:
        return _animatedPageRoute(const RewardsOffersScreen());
      case kOrders:
        return _animatedPageRoute(const OrderScreen());
      case kSettings:
        return _animatedPageRoute(const SettingsScreen());
      case kArView:
        final args = settings.arguments as Map<String, dynamic>?;
        return _animatedPageRoute(ArViewScreen(
          productImage: args?['productImage'] ?? 'assets/images/plant1.png',
          productName: args?['productName'] ?? 'Plant',
        ));
      default:
        return _errorRoute(errorMessage: "Route not found: ${settings.name}");
    }
  }

  // utility methods for navigation
  /// animated push navigator
  static Route<dynamic> _animatedPageRoute(Widget page) {
    return PageRouteBuilder(
      pageBuilder: (context, animation, secondaryAnimation) {
        return page; // The page to navigate to
      },
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        // Define the transition animation

        // Slide from the right (Offset animation)
        const begin = Offset(1.0, 0.0);
        const end = Offset.zero;
        final curve = Curves.easeInToLinear; // A more natural easing curve

        var offsetTween = Tween(
          begin: begin,
          end: end,
        ).chain(CurveTween(curve: curve));
        var offsetAnimation = animation.drive(offsetTween);

        // Scale transition (page zooms in slightly)
        var scaleTween = Tween(begin: 0.95, end: 1.0);
        var scaleAnimation = animation.drive(scaleTween);

        // Fade transition (opacity increases from 0 to 1)
        var fadeTween = Tween(begin: 0.0, end: 1.0);
        var fadeAnimation = animation.drive(fadeTween);

        // Return a combination of Slide, Fade, and Scale
        return SlideTransition(
          position: offsetAnimation,
          child: FadeTransition(
            opacity: fadeAnimation,
            child: ScaleTransition(
              scale: scaleAnimation,
              child: Material(
                color: Colors.transparent,
                child: BackdropFilter(
                  filter: ImageFilter.blur(
                    sigmaX: 5.0,
                    sigmaY: 5.0,
                  ), // Add blur effect
                  child: child,
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  /// error handling for navigation
  static Route<dynamic> _errorRoute({String errorMessage = ''}) {
    return MaterialPageRoute(
      builder: (context) {
        return Scaffold(
          appBar: AppBar(
            title: Text(
              "Error",
              style: Theme.of(
                context,
              ).textTheme.displayMedium?.copyWith(color: Colors.black),
            ),
          ),
          body: Center(
            child: Column(
              children: [
                Text(
                  "Oops something went wrong",
                  style: Theme.of(context).textTheme.displayMedium?.copyWith(
                    fontSize: AppFontSize.textExtraLarge,
                    color: Colors.black,
                  ),
                ),
                Text(
                  errorMessage,
                  style: Theme.of(context).textTheme.displayMedium?.copyWith(
                    fontSize: AppFontSize.textExtraLarge,
                    color: Colors.black,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
