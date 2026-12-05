import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';

import 'di.config.dart';

final getIt = GetIt.instance;

// Injectable собирает регистрации из аннотаций и записывает их в di.config.dart.
@InjectableInit()
void setupDI() => getIt.init();
