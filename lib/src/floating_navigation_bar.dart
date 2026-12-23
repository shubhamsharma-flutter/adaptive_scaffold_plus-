import 'dart:ui';

import 'package:flutter/material.dart';

import 'adaptive_destination.dart';

/// Visual style for the navigation surface rendered on small screens.
enum AdaptiveNavigationStyle {
  /// A full-width, opaque [NavigationBar] docked to the bottom edge.
  docked,

  /// A frosted-glass, pill-shaped bar that floats above the body content
  /// with margin on all sides — the modern "floating tab bar" pattern
  /// (e.g. Instagram's updated navigation bar).
  floating,
}

/// A frosted-glass, pill-shaped navigation bar that floats above content.
///
/// Used automatically by [AdaptiveScaffoldPlus] on small screens when
/// `navigationStyle: AdaptiveNavigationStyle.floating` is set, but can also
/// be dropped in anywhere on its own (e.g. as a `bottomNavigationBar`,
/// combined with `Scaffold(extendBody: true)`).
class FloatingNavigationBar extends StatelessWidget {
  /// Destinations to display.
  final List<AdaptiveDestination> destinations;

  /// Index of the currently selected destination.
  final int selectedIndex;

  /// Called when the user taps a destination.
  final ValueChanged<int> onDestinationSelected;

  /// Tint color of the glass surface. Defaults to white in light theme and
  /// black in dark theme, matching the platform convention.
  final Color? backgroundColor;

  /// Opacity of [backgroundColor] behind the blur, from 0 to 1.
  final double opacity;

  /// Strength of the frosted-glass blur applied to whatever is behind the bar.
  final double blurSigma;

  /// Height of the bar itself (margin is applied outside this).
  final double height;

  /// Icon size for destinations.
  final double iconSize;

  const FloatingNavigationBar({
    super.key,
    required this.destinations,
    required this.selectedIndex,
    required this.onDestinationSelected,
    this.backgroundColor,
    this.opacity = 0.45,
    this.blurSigma = 30,
    this.height = 56,
    this.iconSize = 26,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final Color surface = backgroundColor ??
        (theme.brightness == Brightness.dark ? Colors.black : Colors.white);
    final Brightness barBrightness =
        ThemeData.estimateBrightnessForColor(surface);
    final Color onSurface =
        barBrightness == Brightness.dark ? Colors.white : Colors.black;
    final Color borderColor = onSurface.withOpacity(
      barBrightness == Brightness.dark ? 0.14 : 0.08,
    );

    return ClipRRect(
      borderRadius: BorderRadius.circular(999),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: blurSigma, sigmaY: blurSigma),
        child: Container(
          height: height,
          decoration: BoxDecoration(
            color: surface.withOpacity(opacity),
            borderRadius: BorderRadius.circular(999),
            border: Border.all(color: borderColor),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.12),
                blurRadius: 20,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              for (var i = 0; i < destinations.length; i++)
                _FloatingDestination(
                  destination: destinations[i],
                  selected: i == selectedIndex,
                  onSurface: onSurface,
                  iconSize: iconSize,
                  onTap: () => onDestinationSelected(i),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _FloatingDestination extends StatelessWidget {
  final AdaptiveDestination destination;
  final bool selected;
  final Color onSurface;
  final double iconSize;
  final VoidCallback onTap;

  const _FloatingDestination({
    required this.destination,
    required this.selected,
    required this.onSurface,
    required this.iconSize,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    Widget icon = Icon(
      selected ? (destination.selectedIcon ?? destination.icon) : destination.icon,
      size: iconSize,
      color: selected ? onSurface : onSurface.withOpacity(0.55),
    );

    if (destination.badge != null) {
      icon = Badge(label: destination.badge, child: icon);
    }

    return Expanded(
      child: Semantics(
        button: true,
        selected: selected,
        label: destination.tooltip ?? destination.label,
        child: InkWell(
          onTap: onTap,
          customBorder: const StadiumBorder(),
          child: Center(
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              curve: Curves.easeOut,
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              decoration: BoxDecoration(
                color: selected ? onSurface.withOpacity(0.1) : Colors.transparent,
                borderRadius: BorderRadius.circular(999),
              ),
              child: icon,
            ),
          ),
        ),
      ),
    );
  }
}
