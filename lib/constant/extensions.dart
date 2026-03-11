/*
 * @Author: Km Muzahid
 * @Date: 2026-03-07 10:44:47
 * @Email: km.muzahid@gmail.com
 */
import 'package:intl/intl.dart';
import 'package:mygarage/config/api/api_end_point.dart';

extension StringExtension on String {
  String get toHttp => '${ApiEndPoint.instance.domain}/$this';
}

extension datetime on DateTime {
  String get toNetworkDate => DateFormat('yyyy-MM-dd').format(this);
}
