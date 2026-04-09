import 'package:auto_route/auto_route.dart';
import 'package:church_vitals/features/admin/presentation/pages/admin_reports_view_page.dart';
import 'package:church_vitals/features/admin/presentation/pages/admin_template_builder_page.dart';
import 'package:church_vitals/features/auth/presentation/pages/login_page.dart';
import 'package:church_vitals/features/vitals/presentation/pages/vitals_home_page.dart';
import 'package:church_vitals/features/vitals/presentation/pages/vitals_wizard_page.dart';

part 'app_router.gr.dart';

@AutoRouterConfig(replaceInRouteName: 'Page,Route')
class AppRouter extends RootStackRouter {
  @override
  List<AutoRoute> get routes => [
    AutoRoute(
      page: VitalsHomeRoute.page,
    ),
    AutoRoute(
      page: VitalsWizardRoute.page,
    ),
    AutoRoute(
      page: AdminTemplateBuilderRoute.page,
    ),
    AutoRoute(
      page: AdminReportsViewRoute.page,
    ),
    AutoRoute(
      page: LoginRoute.page,
      initial: true,
    ),
  ];
}
