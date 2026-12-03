import 'package:material_ui/material_ui.dart';

import 'package:oxwaldfood/core/theme/oxwald_theme.dart';
import 'package:oxwaldfood/data/local/local_db.dart';
import 'package:oxwaldfood/data/remote/grpc_client.dart';
import 'package:oxwaldfood/data/repository/food_repository.dart';
import 'package:oxwaldfood/services/notification_service.dart';
import 'package:oxwaldfood/ui/screens/auth_screen.dart';
import 'package:oxwaldfood/ui/screens/home_shell.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final repo = FoodRepository(
    db: LocalDb(),
    grpc: OxwaldGrpcClient(),
    notifications: NotificationService(),
  );
  await repo.init();
  runApp(OxwaldFoodApp(repo: repo));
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
