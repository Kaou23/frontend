import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/theme/app_theme.dart';

/// Sites List screen - "Mes Chantiers" for Chef de Chantier
class SitesListScreen extends StatelessWidget {
  final String title;
  final String? backRoute;
  final bool isAdmin;

  const SitesListScreen({
    super.key,
    this.title = 'Mes Sites',
    this.backRoute,
    this.isAdmin = false, // defaults to false
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.textLightPrimary),
          onPressed: () => context.go(backRoute ?? '/dashboard'),
        ),
        title: Text(
          title,
          style: GoogleFonts.inter(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: AppColors.textLightPrimary,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.search, color: AppColors.textLightPrimary),
            onPressed: () {},
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildSiteCard(
            context: context,
            siteId: '1',
            name: 'Projet Grand Paris - Lot B2',
            phase: 'Fondations',
            phaseColor: const Color(0xFF3B82F6),
            lastObservation: 'Dernière observation: Hier à 14:30',
            riskIcon: Icons.local_fire_department,
            riskColor: AppColors.riskHigh,
          ),
          const SizedBox(height: 12),
          _buildSiteCard(
            context: context,
            siteId: '2',
            name: 'Tour Trinity - CVC',
            phase: 'Gros-œuvre',
            phaseColor: const Color(0xFF1E3A5F),
            lastObservation: "Dernière observation: Aujourd'hui à 09:15",
            riskIcon: Icons.bolt,
            riskColor: AppColors.riskLow,
          ),
          const SizedBox(height: 12),
          _buildSiteCard(
            context: context,
            siteId: '3',
            name: 'Réhabilitation Hôpital Necker',
            phase: 'Finitions',
            phaseColor: const Color(0xFF3B82F6),
            lastObservation: 'Dernière observation: Il y a 2 jours',
            riskIcon: null,
            riskColor: null,
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => isAdmin
            ? context.push('/sites/create')
            : context.go('/observation/new'),
        backgroundColor: const Color(0xFF3B82F6),
        child: const Icon(Icons.add, color: Colors.white, size: 28),
      ),
    );
  }

  Widget _buildSiteCard({
    required BuildContext context,
    required String siteId,
    required String name,
    required String phase,
    required Color phaseColor,
    required String lastObservation,
    IconData? riskIcon,
    Color? riskColor,
  }) {
    return GestureDetector(
      onTap: isAdmin
          ? null
          : () =>
                context.pushNamed('siteDetail', pathParameters: {'id': siteId}),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    name,
                    style: GoogleFonts.inter(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textLightPrimary,
                    ),
                  ),
                ),
                if (riskIcon != null && riskColor != null)
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: riskColor.withValues(alpha: 0.1),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(riskIcon, color: riskColor, size: 24),
                  ),
              ],
            ),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              decoration: BoxDecoration(
                color: phaseColor.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                phase,
                style: GoogleFonts.inter(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: phaseColor,
                ),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              lastObservation,
              style: GoogleFonts.inter(
                fontSize: 14,
                color: AppColors.textLightSecondary,
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                _buildActionButton(
                  context: context,
                  icon: Icons.add_box_outlined,
                  label: 'Ajouter observati...',
                  onTap: () => context.go('/observation/new'),
                ),
                const SizedBox(width: 8),
                _buildActionButton(
                  context: context,
                  icon: Icons.visibility_outlined,
                  label: 'Voir incidents',
                  onTap: () => context.go('/incidents'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActionButton({
    required BuildContext context,
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: Colors.grey.shade100,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 16, color: AppColors.textLightPrimary),
            const SizedBox(width: 6),
            Text(
              label,
              style: GoogleFonts.inter(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: AppColors.textLightPrimary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
