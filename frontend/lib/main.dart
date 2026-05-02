import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'theme/app_theme.dart';
import 'widgets/grid_background.dart';
import 'widgets/top_bar.dart';
import 'widgets/bottom_nav.dart';
import 'screens/dashboard_screen.dart';
import 'screens/placeholder_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  // Force dark status bar
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
      systemNavigationBarColor: AppColors.bgBase,
    ),
  );

  runApp(const CoreOsApp());
}

class CoreOsApp extends StatelessWidget {
  const CoreOsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CORE-OS SYNC',
      debugShowCheckedModeBanner: false,
      theme: buildAppTheme(),
      home: const _Shell(),
    );
  }
}

// ─────────────────────────────────────────
//  App shell — top bar + body + bottom nav
// ─────────────────────────────────────────

class _Shell extends StatefulWidget {
  const _Shell();

  @override
  State<_Shell> createState() => _ShellState();
}

class _ShellState extends State<_Shell> {
  int _navIndex = 0;
  int _topNavIndex = 0;

  Widget get _body {
    switch (_navIndex) {
      case 0:
        return const DashboardScreen();
      case 1:
        return const PlaceholderScreen(title: 'ECO MONITOR', icon: '🌿');
      case 2:
        return const PlaceholderScreen(title: 'STATISTICS', icon: '📊');
      case 3:
        return const PlaceholderScreen(title: 'NODE MAP', icon: '⬡');
      default:
        return const DashboardScreen();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgBase,
      appBar: CoreTopBar(
        selectedNav: _topNavIndex,
        onNavChanged: (i) => setState(() => _topNavIndex = i),
      ),
      body: GridBackground(
        child: _body,
      ),
      bottomNavigationBar: CoreBottomNav(
        selectedIndex: _navIndex,
        onIndexChanged: (i) => setState(() {
          _navIndex = i;
          _topNavIndex = i; // keep in sync
        }),
      ),
    );
  }
}
