import 'dart:async';

import 'package:flutter/material.dart';
import 'package:wally/models/wallpaper.dart';
import 'package:wally/services/supabase_service.dart';
import 'package:wally/services/wallpaper_repository.dart';
import 'package:wally/widgets/responsive.dart';

class WallpaperSearch extends StatefulWidget {
  const WallpaperSearch({super.key});

  @override
  State<WallpaperSearch> createState() => _WallpaperSearchState();
}

class _WallpaperSearchState extends State<WallpaperSearch> {
  final _controller = TextEditingController();
  final _repository = WallpaperRepository();
  Timer? _debounce;
  bool _loading = false;
  String _query = '';
  List<Wallpaper> _results = const [];
  String? _error;

  @override
  void initState() {
    super.initState();
    _runSearch();
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _controller.dispose();
    super.dispose();
  }

  void _onChanged(String value) {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 350), () {
      if (!mounted) return;
      setState(() {
        _query = value;
      });
      _runSearch();
    });
  }

  Future<void> _runSearch() async {
    if (!SupabaseService.isEnabled) {
      setState(() {
        _results = const [];
        _error = null;
        _loading = false;
      });
      return;
    }

    setState(() {
      _loading = true;
      _error = null;
    });

    try {
      final results = await _repository.search(query: _query);
      if (!mounted) return;
      setState(() {
        _results = results;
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
    final compact = Responsive.isCompact(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextField(
          controller: _controller,
          onChanged: _onChanged,
          decoration: InputDecoration(
            hintText: 'Search wallpapers by title or tag',
            prefixIcon: const Icon(Icons.search),
            suffixIcon: _query.isEmpty
                ? null
                : IconButton(
                    onPressed: () {
                      _controller.clear();
                      _onChanged('');
                    },
                    icon: const Icon(Icons.close),
                  ),
            filled: true,
            fillColor: Colors.white,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(18),
              borderSide: const BorderSide(color: Color(0xFFE0E0E0)),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(18),
              borderSide: const BorderSide(color: Color(0xFFE0E0E0)),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(18),
              borderSide: const BorderSide(color: Color(0xFF111111), width: 1.4),
            ),
          ),
        ),
        const SizedBox(height: 16),
        if (!SupabaseService.isEnabled)
          Text(
            'Supabase is not configured. Add your .env keys to enable search.',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: const Color(0xFF6B6B6B),
                ),
          )
        else if (_loading)
          const LinearProgressIndicator(minHeight: 2)
        else if (_error != null)
          Text(
            'Search failed: $_error',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: const Color(0xFFB00020),
                ),
          )
        else if (_results.isEmpty)
          Text(
            'No wallpapers found. Try a different keyword.',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: const Color(0xFF6B6B6B),
                ),
          )
        else
          Wrap(
            spacing: 16,
            runSpacing: 16,
            children: _results
                .map(
                  (wallpaper) => SizedBox(
                    width: compact ? double.infinity : 320,
                    child: _WallpaperCard(wallpaper: wallpaper),
                  ),
                )
                .toList(),
          ),
      ],
    );
  }
}

class _WallpaperCard extends StatelessWidget {
  const _WallpaperCard({required this.wallpaper});

  final Wallpaper wallpaper;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFE0E0E0)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            wallpaper.title,
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 8),
          Text(
            wallpaper.description ?? 'No description yet.',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: const Color(0xFF4C4C4C),
                ),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _MetaChip(label: wallpaper.device.toUpperCase()),
              if (wallpaper.resolution != null)
                _MetaChip(label: wallpaper.resolution!),
              if (wallpaper.orientation != null)
                _MetaChip(label: wallpaper.orientation!),
            ],
          ),
        ],
      ),
    );
  }
}

class _MetaChip extends StatelessWidget {
  const _MetaChip({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: const Color(0xFFF2F2F2),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE0E0E0)),
      ),
      child: Text(
        label,
        style: Theme.of(context).textTheme.labelLarge?.copyWith(
              color: const Color(0xFF4C4C4C),
            ),
      ),
    );
  }
}
