import 'package:flutter/material.dart';

abstract class NetworkClient {
  String getHttpErrorMessage({@required int statusCode});
}
