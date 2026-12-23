class TimeScheduleModel {
  final String? timeStart;
  final String? timeEnd;
  final String? date;
  final bool isActive;

  /// The real start/end of the slot. Unlike the display strings these keep
  /// the date, so slots after midnight of an overnight shift stay correct.
  final DateTime? startAt;
  final DateTime? endAt;

  const TimeScheduleModel({
    this.timeStart,
    this.timeEnd,
    this.date,
    this.isActive = true,
    this.startAt,
    this.endAt,
  });

  /// Same slot (by real start time when known, else by label).
  bool isSameSlot(TimeScheduleModel? other) {
    if (other == null) return false;
    if (startAt != null && other.startAt != null) return startAt == other.startAt;
    return timeStart == other.timeStart;
  }
}
// [TimeScheduleModel(timeStart: '10:00 AM', timeEnd: '10:15 AM', isActive: true),TimeScheduleModel(timeStart: '10:15 AM', timeEnd: '10:30 AM', isActive: true)]