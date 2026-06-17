import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

/// Tile que muestra un enlace del proyecto (GitHub, Figma, Deploy)
class ProjectLinkTile extends StatelessWidget {
  final String label;
  final String? url;
  final IconData icon;

  const ProjectLinkTile({
    super.key,
    required this.label,
    required this.url,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final hasUrl = url != null && url!.isNotEmpty;

    return ListTile(
      leading: Icon(icon, color: hasUrl ? colorScheme.primary : colorScheme.outline),
      title: Text(
        label,
        style: TextStyle(
          color: hasUrl ? colorScheme.onSurface : colorScheme.outline,
        ),
      ),
      subtitle: hasUrl
          ? Text(
              url!,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(color: colorScheme.onSurfaceVariant, fontSize: 12),
            )
          : Text('No configurado', style: TextStyle(color: colorScheme.outline, fontSize: 12)),
      trailing: hasUrl
          ? Icon(Icons.open_in_new, size: 18, color: colorScheme.primary)
          : null,
      onTap: hasUrl ? () => _launchUrl(url!) : null,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    );
  }

  Future<void> _launchUrl(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }
}
