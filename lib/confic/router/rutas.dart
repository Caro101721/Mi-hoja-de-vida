import 'package:go_router/go_router.dart';
import 'package:app_kaponi/presentation/screens/home_screen.dart';
import 'package:app_kaponi/presentation/screens/details_screen.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      name: HomeScreen.name,
      builder: (context, state) => const HomeScreen(),
      routes: [
        GoRoute(
          path: '/details',
          name: DetailsScreen.name,
          builder: (context, state) => const DetailsScreen(),
        ),
      ],
    ),
  ],
);
