import 'package:beamer/beamer.dart';
import 'package:flutter/material.dart';
import '../presentation/instituto/instituto.page.dart';
import '../presentation/instituto/vistas/estilismo_diseno.dart';
import '../presentation/instituto/vistas/tecnico_computacion.dart';
import '../presentation/login/login.page.dart';
import '../presentation/dashboard/dashboard.page.dart';

class HomeLocation extends BeamLocation<BeamState> {
  @override
  List<String> get pathBlueprints => [
    '/',
    '/estilismo-diseno',
    '/tecnico-computacion',
  ];

  @override
  List<BeamPage> buildPages(BuildContext context, BeamState state) {
    final pages = <BeamPage>[
      const BeamPage(
        key: ValueKey('instituto'),
        title: 'Instituto Mexicano Tepeaca',
        child: InstitutoPage(),
      ),
    ];

    final path = state.uri.path;
    if (path == '/estilismo-diseno') {
      pages.add(
        const BeamPage(
          key: ValueKey('estilismo-diseno'),
          title: 'Estilismo y Diseño de Imagen',
          child: EstilismoDisenoDePage(),
        ),
      );
    } else if (path == '/tecnico-computacion') {
      pages.add(
        const BeamPage(
          key: ValueKey('tecnico-computacion'),
          title: 'Técnico en Computación',
          child: TecnicoComputacionPage(),
        ),
      );
    }

    return pages;
  }

  @override
  List<Pattern> get pathPatterns => pathBlueprints;
}

class AuthLocation extends BeamLocation<BeamState> {
  @override
  List<String> get pathBlueprints => ['/login'];

  @override
  List<BeamPage> buildPages(BuildContext context, BeamState state) => [
    const BeamPage(
      key: ValueKey('login'),
      title: 'Iniciar Sesión',
      child: LoginPage(),
    ),
  ];

  @override
  List<Pattern> get pathPatterns => pathBlueprints;
}

class DashboardLocation extends BeamLocation<BeamState> {
  @override
  List<String> get pathBlueprints => ['/dashboard'];

  @override
  List<BeamPage> buildPages(BuildContext context, BeamState state) {
    return [
      const BeamPage(
        key: ValueKey('dashboard'),
        title: 'Panel de Administración',
        child: DashboardPage(),
      ),
    ];
  }

  @override
  List<Pattern> get pathPatterns => pathBlueprints;
}