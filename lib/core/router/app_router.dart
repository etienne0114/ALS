import 'package:go_router/go_router.dart';

import '../../features/auth/presentation/pages/login_page.dart';
import '../../features/auth/presentation/pages/register_page.dart';
import '../../features/dashboard/presentation/pages/dashboard_page.dart';
import '../../features/image_classification/domain/entities/prediction_result.dart';
import '../../features/image_classification/presentation/pages/classification_page.dart';
import '../../features/image_classification/presentation/pages/classification_result_page.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: '/login', // Start at login
    routes: [
      GoRoute(
        path: '/',
        name: 'dashboard',
        builder: (context, state) => const DashboardPage(),
      ),
      GoRoute(
        path: '/classification',
        name: 'classification',
        builder: (context, state) => const ClassificationPage(),
      ),
      GoRoute(
        path: '/classification-result',
        name: 'classification-result',
        builder: (context, state) {
          final prediction = state.extra as PredictionResult;
          return ClassificationResultPage(prediction: prediction);
        },
      ),
      GoRoute(
        path: '/login',
        name: 'login',
        builder: (context, state) => const LoginPage(),
      ),
      GoRoute(
        path: '/register',
        name: 'register',
        builder: (context, state) => const RegisterPage(),
      ),
    ],
  );
}
