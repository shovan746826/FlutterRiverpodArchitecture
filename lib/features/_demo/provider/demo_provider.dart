import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../controller/demo_controller.dart';
import '../model/response/demo_item.dart';

final demoControllerProvider =
    AsyncNotifierProvider.autoDispose<DemoController, List<DemoItem>>(
      DemoController.new,
    );
