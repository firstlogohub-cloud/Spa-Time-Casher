class TimeScheduleModel {
  final String? timeStart;
  final String? timeEnd;
  final String? date;
  final bool isActive;

  const TimeScheduleModel({
    this.timeStart,
    this.timeEnd,
    this.date,
    this.isActive = true,
  });
}
// [TimeScheduleModel(timeStart: '10:00 AM', timeEnd: '10:15 AM', isActive: true),TimeScheduleModel(timeStart: '10:15 AM', timeEnd: '10:30 AM', isActive: true)]