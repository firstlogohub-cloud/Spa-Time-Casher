import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../../core/constants/app_colors.dart';
import '../../../../../../core/utils/extension/string_extension.dart';
import '../../../../../../core/widget/custom_app_bar.dart';
import '../../../../../../generated/locale_keys.g.dart';
import '../../../../data/models/home_data_model.dart';
import '../widgets/employee_body.dart';


class EmployeeScreen extends ConsumerWidget {
  final EmployeeData employeeData;
  const EmployeeScreen({super.key,required this.employeeData});
  @override
  Widget build(BuildContext context, WidgetRef ref) {


    return Scaffold(
      backgroundColor: AppColors.edGrayColor,
      appBar: CustomAppBar(title: LocaleKeys.specialist.tr(),leading: const BackButton(),),
       body:  EmployeeBody(employee: employeeData,),
    );
  }
}
