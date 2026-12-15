import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import 'app.dart';
import 'core/locale/locale_cubit.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // Phase 1: await Firebase.initializeApp() here.
  final localeCubit = await LocaleCubit.load();
  runApp(BlocProvider.value(value: localeCubit, child: const DrSleemApp()));
}
