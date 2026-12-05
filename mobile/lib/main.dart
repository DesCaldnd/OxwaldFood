import 'dart:async';

import 'package:material_ui/material_ui.dart';

import 'package:oxwaldfood/core/theme/oxwald_theme.dart';
import 'package:oxwaldfood/data/local/scoped_local_db.dart';
import 'package:oxwaldfood/data/remote/grpc_client.dart';
import 'package:oxwaldfood/data/repository/food_repository.dart';
import 'package:oxwaldfood/ecosystem/food_account.dart';
import 'package:oxwaldfood/ecosystem/food_action_channel.dart';
import 'package:oxwaldfood/ecosystem/food_pulse.dart';
import 'package:oxwaldfood/ecosystem/food_updates.dart';
import 'package:oxwaldfood/services/notification_service.dart';
import 'package:oxwaldfood/ui/screens/auth_screen.dart';
import 'package:oxwaldfood/ui/screens/home_shell.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final account = FoodAccount();
  final pulse = FoodPulseService(account);
  await pulse.init();
  final repo = FoodRepository(
    account: account,
    db: ScopedLocalDb(),
    grpc: OxwaldGrpcClient(account: account),
    notifications: NotificationService(),
    updates: FoodUpdates.production(account),
    pulse: pulse,
  );
  await repo.init();
  await FoodActionChannel(repo).init();
  final lifecycle = _FoodLifecycleObserver(repo);
  WidgetsBinding.instance.addObserver(lifecycle);
  lifecycle.didChangeAppLifecycleState(
    WidgetsBinding.instance.lifecycleState ?? AppLifecycleState.resumed,
  );
  runApp(OxwaldFoodApp(repo: repo));
}

class _FoodLifecycleObserver extends WidgetsBindingObserver {
  _FoodLifecycleObserver(this.repo);

  final FoodRepository repo;

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    unawaited(repo.setForeground(state == AppLifecycleState.resumed));
  }
}

class OxwaldFoodApp extends StatelessWidget {
  final FoodRepository repo;

  const OxwaldFoodApp({super.key, required this.repo});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'OxwaldFood',
      debugShowCheckedModeBanner: false,
      theme: OxwaldTheme.darkTheme(),
      home: AnimatedBuilder(
        animation: repo,
        builder: (context, _) {
          if (!repo.initialized) {
            return const Scaffold(
              body: Center(
                child: CircularProgressIndicator(color: OxwaldColors.mintCyan),
              ),
            );
          }
          if (!repo.isAuthenticated) {
            return AuthScreen(repo: repo);
          }
          return HomeShell(repo: repo);
        },
      ),
    );
  }
}
