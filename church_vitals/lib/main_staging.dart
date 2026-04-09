import 'package:church_vitals/app/app.dart';
import 'package:church_vitals/bootstrap.dart';

Future<void> main() async {
  await bootstrap(() => const App(), env: 'staging');
}
