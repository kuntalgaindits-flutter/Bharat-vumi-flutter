import 'package:bharat_bhumi/core/helpers/no_data_found.dart';
import 'package:bharat_bhumi/core/network/api_helper/locator.dart';
import 'package:bharat_bhumi/core/network/api_helper/resource.dart';
import 'package:bharat_bhumi/core/services/local_storage/shared_pref.dart';
import 'package:bharat_bhumi/core/services/route_generator.dart';
import 'package:flutter/material.dart';

Widget errorGuard(
  BuildContext context,
  Object err, {
  VoidCallback? onRefresh,
  String? message,
  IconData? icon,
  String? title,
}) {
  if (err is Resource) {
    // Check for 401 Unauthorized
    if (err.statusCode == 401 ||
        err.message?.toLowerCase().contains("unauthorized") == true) {
      WidgetsBinding.instance.addPostFrameCallback((_) async {
        final pref = getIt<SharedPref>();
        pref.clearOnLogout();

        if (context.mounted) {
          Navigator.pushNamedAndRemoveUntil(
            context,
            RouteGenerator.kAuth,
            (route) => false,
          );
        }
      });
    }
  }

  print("error : ${err.toString()}");

  // Always return a widget
  return Center(
    child: NoDataFoundWidget(
      title: title ?? 'Something went wrong',
      message: message ?? err.toString(),
      icon: icon ?? Icons.warning,
      onRefresh: onRefresh,
    ),
  );
}
