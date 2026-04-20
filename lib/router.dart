import 'package:go_router/go_router.dart';
import 'screens/dashboard_screen.dart';
import 'screens/transactions_screen.dart';
import 'screens/add_edit_screen.dart';
import 'screens/charts_screen.dart';

final appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(path: '/',         builder: (context, _) => const DashboardScreen()),
    GoRoute(path: '/transactions', builder: (context, _) => const TransactionsScreen()),
    GoRoute(
      path: '/add-edit',
      builder: (context, state) {
        final id = state.uri.queryParameters['id'];
        return AddEditScreen(transactionId: id != null ? int.parse(id) : null);
      },
    ),
    GoRoute(path: '/charts', builder: (context, _) => const ChartsScreen()),
  ],
);
