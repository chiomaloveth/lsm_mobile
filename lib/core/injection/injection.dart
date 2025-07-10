import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';
import 'package:lsm_app/core/injection/injection.config.dart';

final sl = GetIt.instance;

@InjectableInit(preferRelativeImports: true)
Future<void> configureInjection() async => sl.init();
