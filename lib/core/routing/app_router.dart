import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:portfolio/app/main_layout.dart';
import 'package:portfolio/app/views/home/sections/project_detail_page.dart';
import 'package:portfolio/data/models/project.dart';

GoRouter createRouter() {
  return GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(path: '/', name: 'home', builder: (context, state) => const MainLayout()),
      GoRoute(
        path: '/project/:id',
        name: 'project_detail',
        builder: (context, state) {
          final project = state.extra as Project;
          final langCode = state.uri.queryParameters['lang'] ?? 'en';
          return ProjectDetailPage(project: project, langCode: langCode);
        },
      ),
    ],
    errorBuilder: (context, state) => const MainLayout(),
  );
}
