import 'package:flutter/material.dart';
import '../../config/theme/app_colors.dart';

enum ToothCondition {
  healthy,
  cavity,
  filled,
  crown,
  extracted,
  rootCanal,
  implant,
  braces,
  bridge,
  veneer,
  missing,
  fractured,
  abscessed;

  String get displayName {
    switch (this) {
      case ToothCondition.healthy:
        return 'Healthy';
      case ToothCondition.cavity:
        return 'Cavity';
      case ToothCondition.filled:
        return 'Filled';
      case ToothCondition.crown:
        return 'Crown';
      case ToothCondition.extracted:
        return 'Extracted';
      case ToothCondition.rootCanal:
        return 'Root Canal';
      case ToothCondition.implant:
        return 'Implant';
      case ToothCondition.braces:
        return 'Braces';
      case ToothCondition.bridge:
        return 'Bridge';
      case ToothCondition.veneer:
        return 'Veneer';
      case ToothCondition.missing:
        return 'Missing';
      case ToothCondition.fractured:
        return 'Fractured';
      case ToothCondition.abscessed:
        return 'Abscessed';
    }
  }

  Color get color {
    switch (this) {
      case ToothCondition.healthy:
        return AppColors.toothHealthy;
      case ToothCondition.cavity:
        return AppColors.toothCavity;
      case ToothCondition.filled:
        return AppColors.toothFilling;
      case ToothCondition.crown:
        return AppColors.toothCrown;
      case ToothCondition.extracted:
        return AppColors.toothExtracted;
      case ToothCondition.rootCanal:
        return AppColors.toothRootCanal;
      case ToothCondition.implant:
        return AppColors.toothImplant;
      case ToothCondition.braces:
        return AppColors.toothBraces;
      case ToothCondition.bridge:
        return AppColors.accentGold;
      case ToothCondition.veneer:
        return AppColors.accentPink;
      case ToothCondition.missing:
        return AppColors.textTertiary;
      case ToothCondition.fractured:
        return AppColors.accentOrange;
      case ToothCondition.abscessed:
        return AppColors.error;
    }
  }

  IconData get icon {
    switch (this) {
      case ToothCondition.healthy:
        return Icons.check_circle;
      case ToothCondition.cavity:
        return Icons.warning;
      case ToothCondition.filled:
        return Icons.build_circle;
      case ToothCondition.crown:
        return Icons.star;
      case ToothCondition.extracted:
        return Icons.remove_circle;
      case ToothCondition.rootCanal:
        return Icons.healing;
      case ToothCondition.implant:
        return Icons.settings;
      case ToothCondition.braces:
        return Icons.grid_view;
      default:
        return Icons.circle;
    }
  }
}