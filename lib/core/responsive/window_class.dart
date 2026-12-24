import 'package:flutter/widgets.dart';

import 'package:rootlearn_stocks/core/theme/rl_spacing.dart';

RLWindowClass windowClassOf(BuildContext context) {
  return RLBreakpoints.of(MediaQuery.sizeOf(context).width);
}

bool useNavigationRail(BuildContext context) {
  final window = windowClassOf(context);
  return window == RLWindowClass.expanded || window == RLWindowClass.large;
}
