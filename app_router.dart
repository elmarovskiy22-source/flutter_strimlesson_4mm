import 'package:auto_route/auto_route.dart';
import '../pages/main_page.dart';
import '../pages/on_board_page.dart';

part 'app_router.gr.dart';

@AutoRouterConfig()
class AppRouter extends RootStackRouter {
  @override
  List<AutoRoute> get routes => [
    AutoRoute(page: OnBoardRoute.page, initial: true),
    AutoRoute(page: MainRoute.page),
  ];
}
