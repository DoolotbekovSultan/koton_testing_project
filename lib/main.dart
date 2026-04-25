import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:koton/koton_app.dart';
import 'package:nexo/packages/nexo_core/bloc/nexo_bloc_observer.dart';
import 'package:nexo/packages/nexo_logger/talker_logger_adapter.dart';
import 'package:talker_flutter/talker_flutter.dart';
import 'core/di/di.dart';

void main() {
  configureDependencies();
  final logger = TalkerLoggerAdapter(Talker());
  Bloc.observer = NexoBlocObserver(logger);
  runApp(const AppBootstrap());
}

class AppBootstrap extends StatelessWidget {
  const AppBootstrap({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(390, 844),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (_, child) {
        return const KotonApp();
      },
    );
  }
}