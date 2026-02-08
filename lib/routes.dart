import 'package:flutter/material.dart';
import 'package:wally/pages/about_page.dart';
import 'package:wally/pages/admin_page.dart';
import 'package:wally/pages/computers_page.dart';
import 'package:wally/pages/devices_page.dart';
import 'package:wally/pages/home_page.dart';
import 'package:wally/pages/mobile_page.dart';
import 'package:wally/pages/not_found_page.dart';
import 'package:wally/pages/search_results_page.dart';
import 'package:wally/pages/tablets_page.dart';
import 'package:wally/pages/wallpaper_detail_page.dart';
import 'package:wally/models/wallpaper.dart';

class WallyRoutes {
  static const home = '/';
  static const devices = '/devices';
  static const computers = '/devices/computers';
  static const tablets = '/devices/tablets';
  static const mobile = '/devices/mobile';
  static const about = '/about';
  static const admin = '/admin';
  static const wallpaperDetail = '/wallpaper';
  static const search = '/search';

  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case home:
        return MaterialPageRoute(
          builder: (_) => const HomePage(),
          settings: settings,
        );
      case devices:
        return MaterialPageRoute(
          builder: (_) => const DevicesPage(),
          settings: settings,
        );
      case computers:
        return MaterialPageRoute(
          builder: (_) => const ComputersPage(),
          settings: settings,
        );
      case tablets:
        return MaterialPageRoute(
          builder: (_) => const TabletsPage(),
          settings: settings,
        );
      case mobile:
        return MaterialPageRoute(
          builder: (_) => const MobilePage(),
          settings: settings,
        );
      case about:
        return MaterialPageRoute(
          builder: (_) => const AboutPage(),
          settings: settings,
        );
      case admin:
        return MaterialPageRoute(
          builder: (_) => const AdminPage(),
          settings: settings,
        );
      case wallpaperDetail:
        final wallpaper = settings.arguments;
        if (wallpaper is Wallpaper) {
          return MaterialPageRoute(
            builder: (_) => WallpaperDetailPage(wallpaper: wallpaper),
            settings: settings,
          );
        }
        return MaterialPageRoute(
          builder: (_) => const NotFoundPage(),
          settings: settings,
        );
      case search:
        final query = settings.arguments;
        if (query is String) {
          return MaterialPageRoute(
            builder: (_) => SearchResultsPage(query: query),
            settings: settings,
          );
        }
        return MaterialPageRoute(
          builder: (_) => const NotFoundPage(),
          settings: settings,
        );
      default:
        return MaterialPageRoute(
          builder: (_) => const NotFoundPage(),
          settings: settings,
        );
    }
  }
}
