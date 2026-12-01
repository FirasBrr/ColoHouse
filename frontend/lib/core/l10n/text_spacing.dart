import 'package:flutter/widgets.dart';

/// Letter spacing for Latin text only: Arabic letters are joined, spacing would cut them apart.
double letterSpacingFor(BuildContext context, double spacing) =>
    Directionality.of(context) == TextDirection.rtl ? 0 : spacing;
