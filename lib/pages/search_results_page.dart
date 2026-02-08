import 'package:flutter/material.dart';
import 'package:wally/models/wallpaper.dart';
import 'package:wally/services/supabase_service.dart';
import 'package:wally/services/wallpaper_repository.dart';
import 'package:wally/widgets/app_shell.dart';
import 'package:wally/widgets/responsive.dart';
import 'package:wally/routes.dart';

class SearchResultsPage extends StatefulWidget {
  const SearchResultsPage({super.key, required this.query});

  final String query;

  @override
  State<SearchResultsPage> createState() => _SearchResultsPageState();
}

class _SearchResultsPageState extends State<SearchResultsPage> {
  final _repository = WallpaperRepository();
  bool _loading = false;
  String? _error;
  List<Wallpaper> _results = const [];

  @override
  void initState() {
    super.initState();
    _runSearch();
  }

  Future<void> _runSearch() async {
    if (!SupabaseService.isEnabled) {
      return;
    }
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final items = await _repository.search(query: widget.query, limit: 36);
      if (!mounted) return;
      setState(() {
        _results = items;
      });
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _error = error.toString();
      });
    } finally {
      if (!mounted) return;
      setState(() {
        _loading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return AppShell(
      child: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: Responsive.pagePadding(context),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Search results',
                    style: Theme.of(context).textTheme.headlineLarge,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Query: ${widget.query}',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: const Color(0xFF4C4C4C),
                        ),
                  ),
                ],
              ),
            ),
            if (!SupabaseService.isEnabled)
              Padding(
                padding: Responsive.pagePadding(context),
                child: Text(
                  'Supabase is not configured. Add your .env keys to enable search.',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: const Color(0xFF6B6B6B),
                      ),
                ),
              )
            else if (_loading)
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 32),
                child: LinearProgressIndicator(minHeight: 2),
              )
            else if (_error != null)
              Padding(
                padding: Responsive.pagePadding(context),
                child: Text(
                  'Search failed: $_error',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: const Color(0xFFB00020),
                      ),
                ),
              )
            else
              _WallpaperGrid(items: _results),
          ],
        ),
      ),
    );
  }
}

class _WallpaperGrid extends StatelessWidget {
  const _WallpaperGrid({required this.items});

  final List<Wallpaper> items;

  @override
  Widget build(BuildContext context) {
    final padding = Responsive.pagePadding(context);

    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final crossAxisCount = width < 700 ? 1 : width < 1100 ? 2 : 3;

        final displayItems = items.isEmpty
            ? List.generate(6, (index) => null)
            : items.cast<Wallpaper?>();

        return Padding(
          padding: padding,
          child: GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: displayItems.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: crossAxisCount,
              mainAxisSpacing: 20,
              crossAxisSpacing: 20,
              childAspectRatio: 1.45,
            ),
            itemBuilder: (context, index) {
              final wallpaper = displayItems[index];
              return _WallpaperTile(wallpaper: wallpaper);
            },
          ),
        );
      },
    );
  }
}

class _WallpaperTile extends StatelessWidget {
  const _WallpaperTile({required this.wallpaper});

  final Wallpaper? wallpaper;

  @override
  Widget build(BuildContext context) {
    if (wallpaper == null) {
      return ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: Container(
          decoration: BoxDecoration(
            color: const Color(0xFFF1F1F1),
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: const Color(0xFFE0E0E0)),
          ),
        ),
      );
    }

    return ClipRRect(
      borderRadius: BorderRadius.circular(24),
      child: InkWell(
        onTap: () => Navigator.of(context).pushNamed(
          WallyRoutes.wallpaperDetail,
          arguments: wallpaper,
        ),
        child: Container(
          decoration: BoxDecoration(
            color: const Color(0xFFF1F1F1),
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: const Color(0xFFE0E0E0)),
          ),
          child: Stack(
            fit: StackFit.expand,
            children: [
              Image.network(
                wallpaper!.imageUrl,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => Container(
                  color: const Color(0xFFEDEDED),
                ),
                loadingBuilder: (context, child, progress) {
                  if (progress == null) return child;
                  return Container(color: const Color(0xFFEDEDED));
                },
              ),
              Positioned(
                left: 12,
                bottom: 12,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.85),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Text(
                    wallpaper!.title,
                    style: Theme.of(context).textTheme.labelLarge,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
