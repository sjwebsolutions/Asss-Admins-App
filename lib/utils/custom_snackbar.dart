import 'package:flutter/material.dart';

OverlayEntry? _currentOverlayEntry;

enum SnackBarType { success, info, error }

/// Displays a custom floating SnackBar/Toast at the TOP of the screen using Overlay.
/// All notifications use a bright, beautiful Green background by default.
void showTopSnackBar(
  BuildContext context,
  String message, {
  SnackBarType type = SnackBarType.success,
  IconData? icon,
  Color? backgroundColor,
  Color iconColor = Colors.white,
  Duration duration = const Duration(seconds: 3),
}) {
  // Always use vibrant green for success & info so no black/dark background ever appears!
  final Color effectiveBgColor = backgroundColor ??
      switch (type) {
        SnackBarType.success => const Color(0xFF16A34A), // Vibrant Green
        SnackBarType.info => const Color(0xFF16A34A),    // Vibrant Green
        SnackBarType.error => const Color(0xFFDC2626),   // Red
      };

  final IconData effectiveIcon = icon ??
      switch (type) {
        SnackBarType.success => Icons.check_circle_rounded,
        SnackBarType.info => Icons.check_circle_rounded,
        SnackBarType.error => Icons.error_outline_rounded,
      };

  // Dismiss any currently visible top snackbar first
  if (_currentOverlayEntry != null && _currentOverlayEntry!.mounted) {
    _currentOverlayEntry!.remove();
    _currentOverlayEntry = null;
  }

  final overlayState = Overlay.maybeOf(context);
  if (overlayState == null) return;

  late final OverlayEntry overlayEntry;

  overlayEntry = OverlayEntry(
    builder: (context) {
      return _TopSnackBarWidget(
        message: message,
        icon: effectiveIcon,
        backgroundColor: effectiveBgColor,
        iconColor: iconColor,
        duration: duration,
        onDismiss: () {
          if (_currentOverlayEntry == overlayEntry) {
            _currentOverlayEntry = null;
          }
          if (overlayEntry.mounted) {
            overlayEntry.remove();
          }
        },
      );
    },
  );

  _currentOverlayEntry = overlayEntry;
  overlayState.insert(overlayEntry);
}

class _TopSnackBarWidget extends StatefulWidget {
  final String message;
  final IconData icon;
  final Color backgroundColor;
  final Color iconColor;
  final Duration duration;
  final VoidCallback onDismiss;

  const _TopSnackBarWidget({
    required this.message,
    required this.icon,
    required this.backgroundColor,
    required this.iconColor,
    required this.duration,
    required this.onDismiss,
  });

  @override
  State<_TopSnackBarWidget> createState() => _TopSnackBarWidgetState();
}

class _TopSnackBarWidgetState extends State<_TopSnackBarWidget>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<Offset> _offsetAnimation;
  late final Animation<double> _fadeAnimation;
  bool _isDismissing = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 350),
    );

    _offsetAnimation = Tween<Offset>(
      begin: const Offset(0.0, -1.2),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOutBack,
      reverseCurve: Curves.easeIn,
    ));

    _fadeAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeIn,
    );

    _controller.forward();

    // Auto dismiss after specified duration
    Future.delayed(widget.duration, () {
      if (mounted && !_isDismissing) {
        _dismiss();
      }
    });
  }

  void _dismiss() async {
    if (_isDismissing) return;
    _isDismissing = true;
    if (mounted) {
      await _controller.reverse();
      widget.onDismiss();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final topPadding = MediaQuery.of(context).padding.top;

    return Positioned(
      top: topPadding + 10,
      left: 14,
      right: 14,
      child: Material(
        color: Colors.transparent,
        child: SlideTransition(
          position: _offsetAnimation,
          child: FadeTransition(
            opacity: _fadeAnimation,
            child: Dismissible(
              key: UniqueKey(),
              direction: DismissDirection.up,
              onDismissed: (_) {
                _isDismissing = true;
                widget.onDismiss();
              },
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                decoration: BoxDecoration(
                  color: widget.backgroundColor,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: Colors.white.withValues(alpha: 0.25),
                    width: 1,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.25),
                      blurRadius: 16,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(5),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.2),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(widget.icon,
                          color: widget.iconColor, size: 18),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        widget.message,
                        style: const TextStyle(
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                          fontSize: 13,
                          letterSpacing: 0.2,
                        ),
                      ),
                    ),
                    GestureDetector(
                      onTap: _dismiss,
                      child: Padding(
                        padding: const EdgeInsets.all(4.0),
                        child: Icon(
                          Icons.close_rounded,
                          color: Colors.white.withValues(alpha: 0.7),
                          size: 18,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
