import 'package:flutter/material.dart';
import '../models/service_item.dart';
import '../utils.dart';

class ServiceImage extends StatelessWidget {
  final String url;
  final double height;
  final double? width;
  const ServiceImage({super.key, required this.url, required this.height, this.width});

  @override
  Widget build(BuildContext context) {
    final fallback = Icon(Icons.face_retouching_natural,
        size: height / 2, color: Theme.of(context).colorScheme.primary);
    return Container(
      height: height,
      width: width,
      color: Theme.of(context).colorScheme.primaryContainer,
      child: url.isEmpty
          ? fallback
          : Image.network(url, fit: BoxFit.cover, errorBuilder: (c, e, s) => fallback),
    );
  }
}

class ServiceCard extends StatelessWidget {
  final ServiceItem item;
  final VoidCallback onTap;
  const ServiceCard({super.key, required this.item, required this.onTap});

  @override
  Widget build(BuildContext context) => Card(
        clipBehavior: Clip.antiAlias,
        margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        child: InkWell(
          onTap: onTap,
          child: Row(children: [
            ServiceImage(url: item.imageUrl, height: 96, width: 96),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(item.name, style: const TextStyle(fontWeight: FontWeight.bold)),
                  Text(item.category, style: Theme.of(context).textTheme.bodySmall),
                  const SizedBox(height: 6),
                  Text(rupiah(item.price),
                      style: TextStyle(
                          color: Theme.of(context).colorScheme.primary,
                          fontWeight: FontWeight.w600)),
                ]),
              ),
            ),
          ]),
        ),
      );
}
