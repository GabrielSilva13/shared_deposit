import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class TermCell extends StatelessWidget {
  final int index;
  final bool isMarked;
  final bool isMine;
  final bool isHighlighted;

  final VoidCallback onTap;
  final Future<void> Function() onLongPress;

  const TermCell({
    super.key,
    required this.index,
    required this.isMarked,
    required this.isMine,
    required this.isHighlighted,
    required this.onTap,
    required this.onLongPress,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    final bg = isMarked
        ? (isMine ? scheme.primaryContainer : scheme.secondaryContainer)
        : scheme.surfaceContainerHighest;

    final fg = isMarked
        ? (isMine ? scheme.onPrimaryContainer : scheme.onSecondaryContainer)
        : scheme.onSurface;

    final borderColor = isHighlighted
        ? scheme.primary
        : (isMarked
              ? scheme.outline.withOpacity(200 / 255)
              : scheme.outlineVariant);

    final borderWidth = isHighlighted ? 2.2 : 1.0;

    return RepaintBoundary(
      key: ValueKey('b-$index-$isMarked-$isHighlighted'),
      child:
          AnimatedScale(
                duration: const Duration(milliseconds: 180),
                scale: isMarked ? 0.99 : 1.0,
                curve: Curves.easeOut,
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 180),
                  curve: Curves.easeOut,
                  decoration: BoxDecoration(
                    color: bg,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: borderColor, width: borderWidth),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 4,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(16),
                    onTap: onTap,
                    onLongPress: () => onLongPress(),
                    child: Stack(
                      children: [
                        Center(
                          child: AnimatedSwitcher(
                            duration: const Duration(milliseconds: 180),
                            child: Text(
                              '$index',
                              key: ValueKey(
                                't-$index-$isMarked-$isHighlighted',
                              ),
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.w800,
                                color: fg,
                              ),
                            ),
                          ),
                        ),
                        if (isMarked)
                          Positioned(
                            right: 8,
                            top: 8,
                            child: Icon(
                              isMine ? Icons.check_circle : Icons.verified,
                              size: 18,
                              color: fg.withOpacity(200 / 255),
                            ),
                          ),
                        if (isHighlighted && !isMarked)
                          Positioned(
                            left: 8,
                            top: 8,
                            child: Icon(
                              Icons.local_fire_department,
                              size: 18,
                              color: scheme.primary,
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
              )
              .animate(target: isMarked ? 1 : 0)
              .scaleXY(
                begin: 1.0,
                end: 1.03,
                duration: 140.ms,
                curve: Curves.easeOut,
              )
              .then()
              .scaleXY(
                begin: 1.03,
                end: 1.0,
                duration: 180.ms,
                curve: Curves.easeOutBack,
              ),
    );
  }
}
