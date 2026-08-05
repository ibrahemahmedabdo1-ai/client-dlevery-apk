import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../config/constants.dart';
import '../../config/theme.dart';
import '../../providers/locale_provider.dart';
import '../../l10n/app_localizations.dart';
import '../trip/request_trip_screen.dart';
import '../chat/support_chatbot_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final locale = context.watch<LocaleProvider>();

    return Scaffold(
      appBar: AppBar(
        title: Text(t.appName),
        actions: [
          IconButton(
            icon: const Icon(Icons.language),
            onPressed: () => locale.setLocale(locale.isArabic ? 'en' : 'ar'),
          ),
          IconButton(
            icon: const Icon(Icons.support_agent),
            onPressed: () => Navigator.push(context,
                MaterialPageRoute(builder: (_) => const SupportChatbotScreen())),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: GridView.count(
          crossAxisCount: 2,
          mainAxisSpacing: 16,
          crossAxisSpacing: 16,
          children: [
            _ServiceCard(
              icon: Icons.directions_car_filled,
              label: t.requestRide,
              color: AppTheme.primary,
              onTap: () => Navigator.push(context, MaterialPageRoute(
                  builder: (_) => const RequestTripScreen(type: OrderType.ride))),
            ),
            _ServiceCard(
              icon: Icons.inventory_2,
              label: t.requestParcel,
              color: AppTheme.secondary,
              onTap: () => Navigator.push(context, MaterialPageRoute(
                  builder: (_) => const RequestTripScreen(type: OrderType.parcel))),
            ),
            _ServiceCard(
              icon: Icons.shopping_cart,
              label: t.requestMarket,
              color: AppTheme.danger,
              onTap: () => Navigator.push(context, MaterialPageRoute(
                  builder: (_) => const RequestTripScreen(type: OrderType.market))),
            ),
          ],
        ),
      ),
    );
  }
}

class _ServiceCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  const _ServiceCard({
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(20),
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, 4)),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(radius: 28, backgroundColor: color.withOpacity(0.15), child: Icon(icon, color: color, size: 28)),
            const SizedBox(height: 12),
            Text(label, style: const TextStyle(fontWeight: FontWeight.w600)),
          ],
        ),
      ),
    );
  }
}
