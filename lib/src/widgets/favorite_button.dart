import 'package:flutter/material.dart';

import '../services/app_services.dart';
import '../theme/app_theme.dart';

class FavoriteButton extends StatefulWidget {
  const FavoriteButton({super.key, required this.propertyId});

  final String propertyId;

  @override
  State<FavoriteButton> createState() => _FavoriteButtonState();
}

class _FavoriteButtonState extends State<FavoriteButton> {
  bool _popped = false;

  void _toggle() {
    AppServices.favorites.toggle(widget.propertyId);
    setState(() => _popped = true);
    Future<void>.delayed(const Duration(milliseconds: 180), () {
      if (mounted) setState(() => _popped = false);
    });
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: AppServices.favorites,
      builder: (context, _) {
        final isFavorite = AppServices.favorites.isFavorite(widget.propertyId);
        return AnimatedScale(
          scale: _popped ? 1.18 : 1,
          duration: const Duration(milliseconds: 180),
          curve: Curves.easeOutBack,
          child: IconButton.filledTonal(
            onPressed: _toggle,
            tooltip: isFavorite ? 'Remove saved' : 'Save',
            icon: AnimatedSwitcher(
              duration: const Duration(milliseconds: 180),
              child: Icon(
                isFavorite
                    ? Icons.bookmark_rounded
                    : Icons.bookmark_border_rounded,
                key: ValueKey(isFavorite),
                color: isFavorite ? AppTheme.primaryGreen : null,
              ),
            ),
          ),
        );
      },
    );
  }
}
