class TimeItem {
  final String label;
  final DateTime dateTime;

  TimeItem(this.label, this.dateTime);

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is TimeItem &&
          runtimeType == other.runtimeType &&
          label == other.label &&
          dateTime == other.dateTime;

  @override
  int get hashCode => label.hashCode ^ dateTime.hashCode;

  @override
  String toString() => label;
}
