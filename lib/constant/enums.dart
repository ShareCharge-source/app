/*
 * @Author: Km Muzahid
 * @Date: 2026-02-04 10:46:48
 * @Email: km.muzahid@gmail.com
 */
// ignore_for_file: constant_identifier_names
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
  ACTIVE('Active'),
  PENDING('Pending'),
  DISABLED('Disabled');

  final String displayName;

  const MyBookingSpaceStatus(this.displayName);
}

enum ParkingBookingTab {
  NEW('New'),
  ACTIVE('Active'),
  HISTORY('History');

  final String displayName;

  const ParkingBookingTab(this.displayName);
}
