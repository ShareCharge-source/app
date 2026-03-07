/*
 * @Author: Km Muzahid
 * @Date: 2026-02-04 10:46:48
 * @Email: km.muzahid@gmail.com
 */
// ignore_for_file: constant_identifier_names
import 'package:mygarage/constant/app_string.dart';

enum Role { PARKING_OWNER, EV_OWNER }

enum ChargerType { AC, DC }

enum ChargingSpeed {
  KWH_3('3 kWh'),
  KWH_7('7 kWh'),
  KWH_11('11 kWh'),
  KWH_22('22 kWh'),
  KWH_50('50 kWh');

  final String displayName;

  const ChargingSpeed(this.displayName);
}

enum MyBookingSpaceStatus {
  ACTIVE,
  PENDING,
  DISABLED;

  String get translate {
    return switch (this) {
      ACTIVE => AppString.active,
      PENDING => AppString.pending,
      DISABLED => AppString.disable,
    };
  }

  const MyBookingSpaceStatus();
}

enum ParkingBookingTab {
  NEW('New'),
  ACTIVE('Active'),
  HISTORY('History');

  final String displayName;

  String get translate {
    return switch (this) {
      NEW => AppString.newString,
      ACTIVE => AppString.active,
      HISTORY => AppString.history,
    };
  }

  const ParkingBookingTab(this.displayName);
}


enum PaymentUrlType { CHECKOUT, CONNECT_STRIPE }
