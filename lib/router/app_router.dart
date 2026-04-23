import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../views/home_view.dart';
import '../views/accidentes_stats_view.dart';
import '../views/establecimientos_list_view.dart';
import '../views/establecimiento_form_view.dart';
import '../models/establecimiento.dart';

final appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      name: 'home',
      builder: (context, state) => const HomeView(),
    ),
    GoRoute(
      path: '/accidentes',
      name: 'accidentes',
      builder: (context, state) => const AccidentesStatsView(),
    ),
    GoRoute(
      path: '/establecimientos',
      name: 'establecimientos',
      builder: (context, state) => const EstablecimientosListView(),
      routes: [
        GoRoute(
          path: 'nuevo',
          name: 'nuevo_establecimiento',
          builder: (context, state) => const EstablecimientoFormView(),
        ),
        GoRoute(
          path: 'editar',
          name: 'editar_establecimiento',
          builder: (context, state) {
            final establishment = state.extra as Establecimiento;
            return EstablecimientoFormView(establishment: establishment);
          },
        ),
      ],
    ),
  ],
);
