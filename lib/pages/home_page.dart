import 'package:flutter/material.dart';
import 'package:wally/models/wallpaper.dart';
import 'package:wally/routes.dart';
import 'package:wally/services/supabase_service.dart';
import 'package:wally/services/wallpaper_repository.dart';
import 'package:wally/widgets/ad_slot.dart';
import 'package:wally/widgets/app_shell.dart';
import 'package:wally/widgets/device_card.dart';
import 'package:wally/widgets/footer.dart';
import 'package:wally/widgets/reveal.dart';
import 'package:wally/widgets/section.dart';
import 'package:wally/widgets/responsive.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _controller = TextEditingController();
  final _repository = WallpaperRepository();
  final _genres = const [
    'Minimal',
    'Architecture',
    'Nature',
    'Abstract',
    'Gradient',
    'Texture',
    'Monochrome',
    'Typography',
  ];

  List<Wallpaper> _stream = const [];

  @override
  void initState() {
    super.initState();
    _loadStream();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _loadStream() async {
    if (!SupabaseService.isEnabled) {
      return;
    }
    try {
      final items = await _repository.search(query: '', limit: 18);
      if (!mounted) return;
      setState(() {
        _stream = items;
      });
    } catch (_) {}
  }

  void _runSearch(String value) {
    final trimmed = value.trim();
    if (trimmed.isEmpty) {
      return;
    }
    Navigator.of(context).pushNamed(WallyRoutes.search, arguments: trimmed);
  }

  Future<void> _openGenreDialog() async {
    final selection = await showDialog<String>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Browse genres'),
          content: Wrap(
            spacing: 8,
            runSpacing: 8,
            children: _genres
                .map(
                  (genre) => OutlinedButton(
                    onPressed: () => Navigator.of(context).pop(genre),
                    child: Text(genre),
                  ),
                )
                .toList(),
          ),
        );
      },
    );

    if (selection != null) {
      _controller.text = selection;
      _runSearch(selection);
      if (mounted) {
        setState(() {});
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return AppShell(
      actions: [
        Padding(
          padding: const EdgeInsets.only(right: 8),
          child: OutlinedButton(
            onPressed: _openGenreDialog,
            child: const Text('Browse'),
          ),
        ),
      ],
      child: SingleChildScrollView(
        child: Column(
          children: [
            _LandingHeader(
              controller: _controller,
              onSearch: _runSearch,
            ),
            _FilterRow(
              genres: _genres,
              onSelect: (genre) {
                _controller.text = genre;
                _runSearch(genre);
              },
            ),
            _WallpaperGrid(items: _stream),
            Section(
              title: 'Three surfaces. One paper mind.',
              subtitle:
                  'Wally Paper adapts to computers, tablets, and mobile phones with a monochrome interface tuned for focus, speed, and ad-supported access.',
              child: _DeviceGrid(),
            ),
            Section(
              title: 'Designed for quiet velocity.',
              subtitle:
                  'Every layout is a deliberate balance of whitespace, crisp typography, and subtle motion. No noise, just clarity.',
              child: _FeatureRow(),
            ),
            Section(
              title: 'Ad-ready placements.',
              subtitle:
                  'Reserve minimalist ad slots that blend with the paper aesthetic. You control the density, the pacing, and the earnings model.',
              child: const _AdShowcase(),
            ),
            const _CallToAction(),
            const WallyFooter(),
          ],
        ),
      ),
    );
  }
}

class _LandingHeader extends StatelessWidget {
  const _LandingHeader({
    required this.controller,
    required this.onSearch,
  });

  final TextEditingController controller;
  final ValueChanged<String> onSearch;

  @override
  Widget build(BuildContext context) {
    final padding = Responsive.pagePadding(context);
    final tight = Responsive.isTight(context);

    return Padding(
      padding: padding.copyWith(top: padding.top + 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Wally Paper',
            style: Theme.of(context).textTheme.displayLarge?.copyWith(
                  fontSize: tight ? 32 : 48,
                ),
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: const Color(0xFFE0E0E0)),
            ),
            child: Row(
              children: [
                const Icon(Icons.search, color: Color(0xFF6B6B6B)),
                const SizedBox(width: 12),
                Expanded(
                  child: TextField(
                    controller: controller,
                    onSubmitted: onSearch,
                    decoration: const InputDecoration(
                      hintText: 'Search wallpapers',
                      border: InputBorder.none,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _FilterRow extends StatelessWidget {
  const _FilterRow({
    required this.genres,
    required this.onSelect,
  });

  final List<String> genres;
  final ValueChanged<String> onSelect;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: Responsive.pagePadding(context),
      child: Wrap(
        spacing: 12,
        runSpacing: 10,
        children: genres
            .map(
              (genre) => OutlinedButton(
                onPressed: () => onSelect(genre),
                child: Text(genre),
              ),
            )
            .toList(),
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
            ? List.generate(9, (index) => null)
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

class _HeroStrip extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final compact = Responsive.isCompact(context);
    final tiles = [
      _HeroTile(
        title: 'Monochrome UI',
        subtitle: 'Zero distraction, maximum intent.',
      ),
      _HeroTile(
        title: 'Supabase Sync',
        subtitle: 'Notes follow you across every screen.',
      ),
      _HeroTile(
        title: 'Ad-Supported',
        subtitle: 'Built-in placements you control.',
      ),
    ];

    return Wrap(
      spacing: 16,
      runSpacing: 16,
      children: tiles
          .map(
            (tile) => SizedBox(
              width: compact ? double.infinity : 280,
              child: tile,
            ),
          )
          .toList(),
    );
  }
}

class _HeroTile extends StatelessWidget {
  const _HeroTile({required this.title, required this.subtitle});

  final String title;
  final String subtitle;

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
          Text(title, style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 8),
          Text(
            subtitle,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: const Color(0xFF4C4C4C),
                ),
          ),
        ],
      ),
    );
  }
}

class _DeviceGrid extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final compact = Responsive.isCompact(context);

    return Wrap(
      spacing: 20,
      runSpacing: 20,
      children: [
        SizedBox(
          width: compact ? double.infinity : 320,
          height: 280,
          child: DeviceCard(
            title: 'Computers',
            description: 'Long-form thinking with split panes and deep focus.',
            specs: const ['Keyboard-first', 'Session recall', 'Multi-window'],
            onTap: () => Navigator.of(context).pushNamed(WallyRoutes.computers),
          ),
        ),
        SizedBox(
          width: compact ? double.infinity : 320,
          height: 280,
          child: DeviceCard(
            title: 'Tablets',
            description: 'Ink-like sketching with gesture-driven navigation.',
            specs: const ['Pencil ready', 'Gesture shelf', 'Offline stacks'],
            onTap: () => Navigator.of(context).pushNamed(WallyRoutes.tablets),
            delay: const Duration(milliseconds: 120),
          ),
        ),
        SizedBox(
          width: compact ? double.infinity : 320,
          height: 280,
          child: DeviceCard(
            title: 'Mobile',
            description: 'Pocket capture with instant sync and quick tags.',
            specs: const ['Quick capture', 'Offline queue', 'Voice notes'],
            onTap: () => Navigator.of(context).pushNamed(WallyRoutes.mobile),
            delay: const Duration(milliseconds: 240),
          ),
        ),
      ],
    );
  }
}

class _FeatureRow extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final compact = Responsive.isCompact(context);
    final cards = [
      _FeatureCard(
        title: 'Signal-first typography',
        description: 'A single mono family with calibrated sizes for every view.',
      ),
      _FeatureCard(
        title: 'Session memory',
        description: 'Resume where you left off, even across different devices.',
      ),
      _FeatureCard(
        title: 'Ad pacing controls',
        description: 'Pick subtle placements that do not break reading flow.',
      ),
    ];

    return Wrap(
      spacing: 20,
      runSpacing: 20,
      children: cards
          .map(
            (card) => SizedBox(
              width: compact ? double.infinity : 300,
              child: card,
            ),
          )
          .toList(),
    );
  }
}

class _FeatureCard extends StatelessWidget {
  const _FeatureCard({required this.title, required this.description});

  final String title;
  final String description;

  @override
  Widget build(BuildContext context) {
    return Reveal(
      delay: const Duration(milliseconds: 120),
      child: Container(
        padding: const EdgeInsets.all(22),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: const Color(0xFFE0E0E0)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 10),
            Text(
              description,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: const Color(0xFF4C4C4C),
                  ),
            ),
          ],
        ),
      ),
    );
  }
}

class _AdShowcase extends StatelessWidget {
  const _AdShowcase();

  @override
  Widget build(BuildContext context) {
    final compact = Responsive.isCompact(context);
    return Wrap(
      spacing: 20,
      runSpacing: 20,
      children: [
        SizedBox(
          width: compact ? double.infinity : 420,
          child: const AdSlot(label: 'AD SLOT: HERO'),
        ),
        SizedBox(
          width: compact ? double.infinity : 420,
          child: const AdSlot(label: 'AD SLOT: FEED'),
        ),
      ],
    );
  }
}

class _CallToAction extends StatelessWidget {
  const _CallToAction();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: Responsive.pagePadding(context),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(28),
        decoration: BoxDecoration(
          color: const Color(0xFF111111),
          borderRadius: BorderRadius.circular(24),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Build with Wally Paper.',
              style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                    color: Colors.white,
                  ),
            ),
            const SizedBox(height: 12),
            Text(
              'Launch a monochrome knowledge base, portfolio, or note app across every device. Ads keep it sustainable, Supabase keeps it synced.',
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color: const Color(0xFFE0E0E0),
                  ),
            ),
            const SizedBox(height: 20),
            Wrap(
              spacing: 16,
              runSpacing: 12,
              children: [
                ElevatedButton(
                  onPressed: () {
                    Navigator.of(context).pushNamed(WallyRoutes.devices);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: const Color(0xFF111111),
                  ),
                  child: const Text('See Device Pages'),
                ),
                OutlinedButton(
                  onPressed: () {
                    Navigator.of(context).pushNamed(WallyRoutes.about);
                  },
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Colors.white,
                    side: const BorderSide(color: Colors.white, width: 1.2),
                  ),
                  child: const Text('About The Stack'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
