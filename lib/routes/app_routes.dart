import 'package:flutter/material.dart';

import '../models/mata_kuliah.dart';
import '../screens/beranda_screen.dart';
import '../screens/detail_screen.dart';
import '../screens/form_tugas_screen.dart';
import '../screens/not_found_screen.dart';

class AppRoutes {
  static const beranda = '/';
  static const detail = '/detail';
  static const formTugas = '/form-tugas';

  /// Dipanggil Navigator setiap kali ada pushNamed.
  static Route<dynamic> generate(RouteSettings settings) {
    switch (settings.name) {
      case beranda:
        return MaterialPageRoute(
          builder: (_) => const BerandaScreen(),
          settings: settings,
        );

      case detail:
        final args = settings.arguments;
        if (args is MataKuliah) {
          return MaterialPageRoute(
            builder: (_) => DetailScreen(matkul: args),
            settings: settings,
          );
        }
        return _tidakDitemukan(settings); // argumen salah atau tidak ada

      case formTugas:
        final args = settings.arguments;
        if (args is MataKuliah) {
          return MaterialPageRoute(
            builder: (_) => FormTugasScreen(matkul: args),
            settings: settings,
          );
        }
        return _tidakDitemukan(settings);

      default:
        return _tidakDitemukan(settings); // rute tidak dikenal, mis. /salah
    }
  }

  static Route<dynamic> _tidakDitemukan(RouteSettings settings) {
    return MaterialPageRoute(
      builder: (_) => NotFoundScreen(namaRute: settings.name ?? '(kosong)'),
      settings: settings,
    );
  }
}
