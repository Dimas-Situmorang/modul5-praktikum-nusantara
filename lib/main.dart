import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'models/state_model.dart';
import 'navigation/app_routes.dart';

void main() => runApp(
  MultiBlocProvider(
    providers: [
      BlocProvider(create: (_) => FavoritCubit()),
      BlocProvider(create: (_) => PengajuanCubit()),
    ],
    child: const NusantaraApp(),
  ),
);

class NusantaraApp extends StatelessWidget {
  const NusantaraApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'Nusantara Cerdas Mobile',
    debugShowCheckedModeBanner: false,
    theme: ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xff27664d)),
      scaffoldBackgroundColor: const Color(0xfff6f7f4),
    ),
    initialRoute: AppRoutes.beranda,
    routes: AppRoutes.daftarRoute(),
    onGenerateRoute: AppRoutes.bentukRoute,
    onUnknownRoute: AppRoutes.routeTidakDikenal,
  );
}
