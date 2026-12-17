import 'package:flutter/material.dart';
import '../models/service_item.dart';
import '../utils.dart';

/// Gambar layanan: mendukung aset lokal (assets/...) maupun URL jaringan.
class ServiceImage extends StatelessWidget {
  final String url;
  final double height;
  final double? width;
  final BorderRadius? radius;
  const ServiceImage({
    super.key,
    required this.url,
    required this.height,
    this.width,
    this.radius,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final fallback = Center(
        child: Icon(Icons.face_retouching_natural, size: height / 3, color: cs.primary));
    Widget child;
    if (url.isEmpty) {
      child = fallback;
    } else if (url.startsWith('assets/')) {
      child = Image.asset(url,
          fit: BoxFit.cover,
          width: width,
          height: height,
          errorBuilder: (c, e, s) => fallback);
    } else {
      child = Image.network(url,
          fit: BoxFit.cover,
          width: width,
          height: height,
          errorBuilder: (c, e, s) => fallback);
    }
    return ClipRRect(
      borderRadius: radius ?? BorderRadius.zero,
      child: Container(
        height: height,
        width: width,
        color: cs.primaryContainer,
        child: child,
      ),
    );
  }
}

class ServiceCard extends StatelessWidget {
  final ServiceItem item;
  final VoidCallback onTap;
  const ServiceCard({super.key, required this.item, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;
    return Card(
      elevation: 0,
      color: Colors.white,
      clipBehavior: Clip.antiAlias,
      margin: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: BorderSide(color: cs.outlineVariant),
      ),
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Row(children: [
            ServiceImage(
              url: item.imageUrl,
              height: 104,
              width: 104,
              radius: BorderRadius.circular(14),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                  decoration: BoxDecoration(
                    color: cs.primaryContainer,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(item.category,
                      style: tt.labelSmall?.copyWith(
                          color: cs.onPrimaryContainer, fontWeight: FontWeight.w600)),
                ),
                const SizedBox(height: 6),
                Text(item.name,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: tt.titleSmall?.copyWith(fontWeight: FontWeight.bold)),
                const SizedBox(height: 4),
                Row(children: [
                  Icon(Icons.schedule, size: 14, color: cs.outline),
                  const SizedBox(width: 4),
                  Text(item.duration, style: tt.bodySmall),
                ]),
                const SizedBox(height: 6),
                Text(rupiah(item.price),
                    style: tt.titleMedium
                        ?.copyWith(color: cs.primary, fontWeight: FontWeight.w700)),
              ]),
            ),
            Icon(Icons.chevron_right, color: cs.outline),
          ]),
        ),
      ),
    );
  }
}
