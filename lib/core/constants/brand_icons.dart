import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

class BrandIcons {
  static Widget getIcon(String? iconName) {
    if (iconName == null) return const SizedBox();

    switch (iconName.toLowerCase()) {
      case 'male':
        return const Icon(LucideIcons.user, color: Colors.blue, size: 20);
      case 'female':
        return const Icon(LucideIcons.user, color: Colors.pink, size: 20);
      case 'lose weight':
        return const Icon(LucideIcons.trendingDown, color: Colors.redAccent, size: 20);
      case 'build muscle':
        return const Icon(LucideIcons.dumbbell, color: Colors.orange, size: 20);
      case 'maintain health':
        return const Icon(LucideIcons.heartPulse, color: Colors.green, size: 20);
      case 'instagram':
        return SvgPicture.string(
          '''<svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" class="lucide lucide-instagram"><rect width="20" height="20" x="2" y="2" rx="5" ry="5"/><path d="M16 11.37A4 4 0 1 1 12.63 8 4 4 0 0 1 16 11.37z"/><line x1="17.5" x2="17.51" y1="6.5" y2="6.5"/></svg>''',
          colorFilter: const ColorFilter.mode(Color(0xFFE4405F), BlendMode.srcIn),
        );
      case 'tiktok':
        return const Icon(LucideIcons.music, color: Colors.black, size: 20);
      case 'facebook':
        return const Icon(Icons.facebook, color: Color(0xFF1877F2), size: 24);
      case 'youtube':
        return const Icon(LucideIcons.youtube, color: Color(0xFFFF0000), size: 24);
      case 'snapchat':
        return const Icon(LucideIcons.ghost, color: Color(0xFFFFFC00), size: 24);
      case 'google search':
        return SvgPicture.string(
          '''<svg viewBox="0 0 24 24" xmlns="http://www.w3.org/2000/svg"><path d="M22.56 12.25c0-.78-.07-1.53-.2-2.25H12v4.26h5.92c-.26 1.37-1.04 2.53-2.21 3.31v2.77h3.57c2.08-1.92 3.28-4.74 3.28-8.09z" fill="#4285F4"/><path d="M12 23c2.97 0 5.46-.98 7.28-2.66l-3.57-2.77c-.98.66-2.23 1.06-3.71 1.06-2.86 0-5.29-1.93-6.16-4.53H2.18v2.84C3.99 20.53 7.7 23 12 23z" fill="#34A853"/><path d="M5.84 14.09c-.22-.66-.35-1.36-.35-2.09s.13-1.43.35-2.09V7.07H2.18C1.43 8.55 1 10.22 1 12s.43 3.45 1.18 4.93l3.66-2.84z" fill="#FBBC05"/><path d="M12 5.38c1.62 0 3.06.56 4.21 1.64l3.15-3.15C17.45 2.09 14.97 1 12 1 7.7 1 3.99 3.47 2.18 7.07l3.66 2.84c.87-2.6 3.3-4.53 6.16-4.53z" fill="#EA4335"/></svg>''',
          width: 20,
          height: 20,
        );
      case 'friend/family':
        return const Icon(LucideIcons.users, color: Colors.blue, size: 20);
      case 'other':
        return const Icon(LucideIcons.sparkles, color: Colors.amber, size: 20);
      default:
        // Try to see if it's an emoji
        if (iconName.length <= 2) {
          return Text(iconName, style: const TextStyle(fontSize: 20));
        }
        return const SizedBox();
    }
  }
}
