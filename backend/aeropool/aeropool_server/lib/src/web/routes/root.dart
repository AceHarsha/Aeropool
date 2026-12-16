import 'dart:io';

import 'package:aeropool_server/src/cache_busting.dart';
import 'package:serverpod/serverpod.dart';

class AeroPoolLandingWidget extends TemplateWidget {
  AeroPoolLandingWidget() : super(name: 'aeropool_landing') {
    final frontendUrl =
        Platform.environment['FRONTEND_APP_URL']?.trim().isNotEmpty == true
        ? Platform.environment['FRONTEND_APP_URL']!.trim()
        : 'https://aeropool-orcin.vercel.app/';

    values = {
      'runMode': Serverpod.instance.runMode,
      'frontendUrl': frontendUrl,
      'servedAt': DateTime.now().toUtc().toIso8601String(),
    };
  }
}

class RootRoute extends WidgetRoute {
  RootRoute() : super(cacheBustingConfig: cacheBustingConfig);

  @override
  Future<TemplateWidget> build(Session session, Request request) async {
    return AeroPoolLandingWidget();
  }
}
