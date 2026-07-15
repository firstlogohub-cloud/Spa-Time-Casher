import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:spatime_cashier/features/home/data/models/home_data_model.dart';
import 'package:spatime_cashier/features/home/features/employees/presentation/widgets/save_time_schedule.dart';
import 'package:spatime_cashier/features/home/features/employees/presentation/widgets/time_schedule.dart';

import 'employee_header_section.dart';

class EmployeeBody extends ConsumerWidget {
  final EmployeeData employee;
  const EmployeeBody({super.key, required this.employee});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Column(
      children: [
        EmployeeHeaderSection(employee: employee),
        Expanded(child: TimeSchedule()),
        SaveTimeSchedule(employee: employee),
      ],
    );
  }
}
