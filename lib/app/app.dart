import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'dart:async';
import 'dart:io';
import '../core/shortcuts/app_shortcuts.dart';
import '../features/settings/providers/theme_provider.dart';
import '../features/settings/providers/business_settings_provider.dart';
import '../core/window/window_service.dart';
import 'router.dart';

/// Aplicación principal LOS NILKAS POS
class LosNilkasApp extends ConsumerWidget {
  const LosNilkasApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Observar el tema dinámico desde ThemeSettings (paleta + tipografía + layout)
    final themeData = ref.watch(themeDataProvider);
    final businessSettings = ref.watch(businessSettingsProvider);

    // Sincronizar barra de título e icono de la ventana nativa.
    // Nota: `ref.listen` debe ejecutarse dentro de `build`.
    ref.listen(businessSettingsProvider, (previous, next) {
      if (!(Platform.isWindows || Platform.isLinux || Platform.isMacOS)) return;
      unawaited(
        WindowService.applyBranding(
          businessName: next.businessName,
          logoPath: next.logoPath,
        ),
      );
    });

    return AppShortcuts(
      child: MaterialApp.router(
        title: businessSettings.businessName.isNotEmpty
            ? businessSettings.businessName
            : 'MI NEGOCIO',
        debugShowCheckedModeBanner: false,
        theme: themeData, // Tema dinámico desde el provider de app_themes
        routerConfig: AppRouter.router,
      ),
    );
  }
}
