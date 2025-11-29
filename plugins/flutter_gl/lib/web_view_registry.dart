import 'dart:ui' as ui;

typedef ViewFactory = dynamic Function(int);

void registerViewFactory(String viewType, ViewFactory factory) {
  final dynamic uiDyn = ui;
  uiDyn.platformViewRegistry.registerViewFactory(viewType, factory);
}
