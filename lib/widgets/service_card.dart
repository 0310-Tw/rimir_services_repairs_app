import 'package:flutter/material.dart';
import 'package:rimir_services_repairs_app/utils/format.dart';
import '../models/service_model.dart';
import '../theme/app_theme.dart';

class ServiceCard extends StatelessWidget {
  final ServiceModel service;
  final VoidCallback onViewDetails;
  final VoidCallback onBookNow;

  const ServiceCard({
    super.key,
    required this.service,
    required this.onViewDetails,
    required this.onBookNow,
  });

  IconData _getCategoryIcon(String serviceName) {
    final name = serviceName.toLowerCase();
    if (name.contains('plumb') || name.contains('pipe') || name.contains('drain')) {
      return Icons.plumbing_rounded;
    } else if (name.contains('electric') || name.contains('light') || name.contains('power')) {
      return Icons.electrical_services_rounded;
    } else if (name.contains('paint') || name.contains('wall')) {
      return Icons.format_paint_rounded;
    } else if (name.contains('clean') || name.contains('garbage') || name.contains('waste')) {
      return Icons.cleaning_services_rounded;
    } else if (name.contains('roof') || name.contains('leak')) {
      return Icons.roofing_rounded;
    } else if (name.contains('garden') || name.contains('landscape') || name.contains('tree')) {
      return Icons.grass_rounded;
    } else if (name.contains('ac') || name.contains('air') || name.contains('cool')) {
      return Icons.ac_unit_rounded;
    } else if (name.contains('carpenter') || name.contains('wood') || name.contains('furniture')) {
      return Icons.carpenter_rounded;
    } else if (name.contains('appliance') || name.contains('repair') || name.contains('fix')) {
      return Icons.handyman_rounded;
    } else if (name.contains('security') || name.contains('alarm') || name.contains('lock')) {
      return Icons.security_rounded;
    }
    return Icons.build_circle_rounded;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: AppTheme.primaryColor.withOpacity(0.08),
            blurRadius: 20,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(20),
        child: InkWell(
          onTap: onViewDetails,
          borderRadius: BorderRadius.circular(20),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header Row with Icon
                Row(
                  children: [
                    // Category Icon Container
                    Container(
                      width: 52,
                      height: 52,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [
                            AppTheme.accentColor.withOpacity(0.1),
                            AppTheme.primaryColor.withOpacity(0.1),
                          ],
                        ),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Icon(
                        _getCategoryIcon(service.name),
                        color: AppTheme.accentColor,
                        size: 26,
                      ),
                    ),
                    const SizedBox(width: 14),
                    // Title and Availability
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            service.name,
                            style: const TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.w700,
                              color: AppTheme.textPrimary,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 4),
                          Row(
                            children: [
                              Icon(
                                service.isAvailable
                                    ? Icons.check_circle_rounded
                                    : Icons.cancel_rounded,
                                size: 14,
                                color: service.isAvailable
                                    ? AppTheme.successColor
                                    : AppTheme.textMuted,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                service.isAvailable ? 'Available' : 'Unavailable',
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                  color: service.isAvailable
                                      ? AppTheme.successColor
                                      : AppTheme.textMuted,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                // Description
                Text(
                  service.shortDescription,
                  style: TextStyle(
                    color: AppTheme.textSecondary,
                    height: 1.5,
                    fontSize: 14,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 16),
                // Bottom Row with Price, Duration, and Button
                Row(
                  children: [
                    // Price
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Price',
                          style: TextStyle(
                            fontSize: 11,
                            color: AppTheme.textMuted,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          AppFormatters.money(service.price),
                          style: const TextStyle(
                            fontWeight: FontWeight.w800,
                            fontSize: 18,
                            color: AppTheme.primaryColor,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(width: 16),
                    // Duration
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: AppTheme.surfaceColor,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.schedule_rounded,
                            size: 16,
                            color: AppTheme.textSecondary,
                          ),
                          const SizedBox(width: 6),
                          Text(
                            AppFormatters.duration(service.estimatedDurationMinutes),
                            style: const TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                              color: AppTheme.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Spacer(),
                    // Book Now Button
                    ElevatedButton(
                      onPressed: service.isAvailable ? onBookNow : null,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppTheme.accentColor,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 18,
                          vertical: 12,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        elevation: 0,
                      ),
                      child: const Text(
                        'Book',
                        style: TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: 14,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

