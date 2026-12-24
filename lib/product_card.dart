import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class ProductCard extends StatefulWidget {
  const ProductCard({
    super.key,
    required this.title,
    required this.price,
    this.imageUrl,
    this.imageWidget,
    this.oldPrice,
    this.currency = '\$',
    this.addToCartLabel = 'إضافة للسلة',
    this.addedLabel = 'تمت الإضافة',
    this.onTap,
    this.onAddToCart,
  }) : assert(
         imageUrl == null || imageWidget == null,
         'استخدم imageUrl أو imageWidget وليس كليهما',
       );

  final String title;
  final double price;
  final double? oldPrice;
  final String currency;

  /// رابط الصورة (شبكة).
  final String? imageUrl;

  /// بديل عن [imageUrl] إذا أردت صورة من الأصول أو Widget مخصصاً.
  final Widget? imageWidget;

  final String addToCartLabel;
  final String addedLabel;

  final VoidCallback? onTap;
  final VoidCallback? onAddToCart;

  @override
  State<ProductCard> createState() => _ProductCardState();
}

class _ProductCardState extends State<ProductCard> {
  bool _cardPressed = false;
  bool _added = false;

  Future<void> _handleAddToCart() async {
    if (_added) return;
    HapticFeedback.lightImpact();
    widget.onAddToCart?.call();
    setState(() => _added = true);
    await Future<void>.delayed(const Duration(milliseconds: 1500));
    if (mounted) setState(() => _added = false);
  }

  int? get _discountPercent {
    final old = widget.oldPrice;
    if (old == null || old <= widget.price || old <= 0) return null;
    return (((old - widget.price) / old) * 100).round();
  }

  String _format(double value) =>
      '${widget.currency}${value.toStringAsFixed(2)}';

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final radius = BorderRadius.circular(24);

    return AnimatedScale(
      scale: _cardPressed ? 0.97 : 1.0,
      duration: const Duration(milliseconds: 120),
      curve: Curves.easeOut,
      child: Material(
        color: scheme.surfaceContainerLow,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: radius,
          side: BorderSide(color: scheme.outlineVariant.withValues(alpha: 0.6)),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: widget.onTap,
          onHighlightChanged: (v) => setState(() => _cardPressed = v),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ---------- الصورة ----------
              AspectRatio(
                aspectRatio: 1,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    ColoredBox(
                      color: scheme.surfaceContainerHighest,
                      child: _buildImage(scheme),
                    ),
                    if (_discountPercent != null)
                      PositionedDirectional(
                        top: 10,
                        start: 10,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: scheme.errorContainer,
                            borderRadius: BorderRadius.circular(999),
                          ),
                          child: Text(
                            '-$_discountPercent%',
                            style: text.labelMedium?.copyWith(
                              color: scheme.onErrorContainer,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),

              // ---------- المحتوى ----------
              Padding(
                padding: const EdgeInsetsDirectional.fromSTEB(14, 12, 14, 14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: text.titleMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                        height: 1.25,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.baseline,
                      textBaseline: TextBaseline.alphabetic,
                      children: [
                        Text(
                          _format(widget.price),
                          style: text.titleLarge?.copyWith(
                            color: scheme.primary,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        if (widget.oldPrice != null) ...[
                          const SizedBox(width: 8),
                          Text(
                            _format(widget.oldPrice!),
                            style: text.bodySmall?.copyWith(
                              color: scheme.onSurfaceVariant,
                              decoration: TextDecoration.lineThrough,
                            ),
                          ),
                        ],
                      ],
                    ),
                    const SizedBox(height: 12),
                    _AddToCartButton(
                      added: _added,
                      label: widget.addToCartLabel,
                      addedLabel: widget.addedLabel,
                      onPressed: _handleAddToCart,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildImage(ColorScheme scheme) {
    if (widget.imageWidget != null) return widget.imageWidget!;

    final placeholder = Center(
      child: Icon(
        Icons.image_outlined,
        size: 40,
        color: scheme.onSurfaceVariant.withValues(alpha: 0.6),
      ),
    );

    if (widget.imageUrl == null) return placeholder;

    return Image.network(
      widget.imageUrl!,
      fit: BoxFit.cover,
      loadingBuilder: (context, child, progress) {
        if (progress == null) return child;
        return Center(
          child: CircularProgressIndicator(
            strokeWidth: 2.5,
            value: progress.expectedTotalBytes != null
                ? progress.cumulativeBytesLoaded / progress.expectedTotalBytes!
                : null,
          ),
        );
      },
      errorBuilder: (_, __, ___) => Center(
        child: Icon(
          Icons.broken_image_outlined,
          size: 40,
          color: scheme.onSurfaceVariant.withValues(alpha: 0.6),
        ),
      ),
    );
  }
}

/// زر "إضافة للسلة" مع تأثير ضغط (تصغير بسيط) وتحول لحالة "تمت الإضافة".
class _AddToCartButton extends StatefulWidget {
  const _AddToCartButton({
    required this.added,
    required this.label,
    required this.addedLabel,
    required this.onPressed,
  });

  final bool added;
  final String label;
  final String addedLabel;
  final VoidCallback onPressed;

  @override
  State<_AddToCartButton> createState() => _AddToCartButtonState();
}

class _AddToCartButtonState extends State<_AddToCartButton> {
  bool _pressed = false;

  void _setPressed(bool value) {
    if (_pressed != value) setState(() => _pressed = value);
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    // Listener لا يتعارض مع إيماءات الزر، ويعطينا حالة الضغط لتأثير الـ Scale.
    return Listener(
      onPointerDown: (_) => _setPressed(true),
      onPointerUp: (_) => _setPressed(false),
      onPointerCancel: (_) => _setPressed(false),
      child: AnimatedScale(
        scale: _pressed ? 0.94 : 1.0,
        duration: const Duration(milliseconds: 110),
        curve: Curves.easeOut,
        child: SizedBox(
          width: double.infinity,
          height: 44,
          child: FilledButton(
            onPressed: widget.onPressed,
            style: FilledButton.styleFrom(
              animationDuration: const Duration(milliseconds: 250),
              backgroundColor: widget.added ? scheme.tertiary : scheme.primary,
              foregroundColor: widget.added
                  ? scheme.onTertiary
                  : scheme.onPrimary,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 250),
              transitionBuilder: (child, animation) => FadeTransition(
                opacity: animation,
                child: ScaleTransition(scale: animation, child: child),
              ),
              child: widget.added
                  ? Row(
                      key: const ValueKey('added'),
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.check_rounded, size: 20),
                        const SizedBox(width: 6),
                        Text(widget.addedLabel),
                      ],
                    )
                  : Row(
                      key: const ValueKey('add'),
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.add_shopping_cart_rounded, size: 20),
                        const SizedBox(width: 6),
                        Text(widget.label),
                      ],
                    ),
            ),
          ),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// مثال استخدام (انسخه إلى صفحتك):
//
// GridView.count(
//   crossAxisCount: 2,
//   mainAxisSpacing: 12,
//   crossAxisSpacing: 12,
//   padding: const EdgeInsets.all(16),
//   childAspectRatio: 0.62,
//   children: [
//     ProductCard(
//       title: 'سماعات لاسلكية مع عزل للضوضاء',
//       price: 79.99,
//       oldPrice: 109.99,
//       imageUrl: 'https://example.com/headphones.jpg',
//       onTap: () => debugPrint('فتح صفحة المنتج'),
//       onAddToCart: () => debugPrint('أُضيف للسلة'),
//     ),
//   ],
// )
//
// وللتفعيل الكامل لـ Material 3 تأكد من:
// MaterialApp(theme: ThemeData(colorSchemeSeed: Colors.indigo, useMaterial3: true))
// ---------------------------------------------------------------------------
