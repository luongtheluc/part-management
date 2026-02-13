import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:myapp/l10n/app_localizations.dart';

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.erpDashboard),
      ),
      body: GridView.count(
        crossAxisCount: 2,
        padding: const EdgeInsets.all(8.0),
        children: <Widget>[
          _buildDashboardCard(context, l10n.hr, Icons.people, Colors.orange, () {}),
          _buildDashboardCard(context, l10n.crm, Icons.business, Colors.green, () {}),
          _buildDashboardCard(context, l10n.inventory, Icons.inventory, Colors.blue, () {}),
          _buildDashboardCard(context, l10n.productBrands, Icons.branding_watermark, Colors.purple, () {
            context.go('/brands');
          }),
          _buildDashboardCard(context, l10n.productCategories, Icons.category, Colors.red, () {
            context.go('/categories');
          }),
          _buildDashboardCard(context, l10n.serviceManagement, Icons.miscellaneous_services, Colors.teal, () {
            context.go('/services');
          }),
           _buildDashboardCard(context, l10n.componentManagement, Icons.settings, Colors.brown, () {
            context.go('/components');
          }),
        ],
      ),
    );
  }

  Card _buildDashboardCard(BuildContext context, String title, IconData icon, Color color, VoidCallback onTap) {
    return Card(
      elevation: 4.0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
      ),
      color: color,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(10),
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              Icon(icon, size: 50.0, color: Colors.white),
              const SizedBox(height: 8),
              Text(
                title,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 18.0,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
