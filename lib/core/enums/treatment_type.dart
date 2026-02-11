enum TreatmentType {
  checkup,
  cleaning,
  filling,
  extraction,
  rootCanal,
  crown,
  bridge,
  implant,
  braces,
  whitening,
  veneer,
  denture,
  sealant,
  xray,
  surgery,
  emergency,
  consultation,
  other;

  String get displayName {
    switch (this) {
      case TreatmentType.checkup:
        return 'Check-up';
      case TreatmentType.cleaning:
        return 'Cleaning';
      case TreatmentType.filling:
        return 'Filling';
      case TreatmentType.extraction:
        return 'Extraction';
      case TreatmentType.rootCanal:
        return 'Root Canal';
      case TreatmentType.crown:
        return 'Crown';
      case TreatmentType.bridge:
        return 'Bridge';
      case TreatmentType.implant:
        return 'Implant';
      case TreatmentType.braces:
        return 'Braces/Orthodontics';
      case TreatmentType.whitening:
        return 'Whitening';
      case TreatmentType.veneer:
        return 'Veneer';
      case TreatmentType.denture:
        return 'Denture';
      case TreatmentType.sealant:
        return 'Sealant';
      case TreatmentType.xray:
        return 'X-Ray';
      case TreatmentType.surgery:
        return 'Oral Surgery';
      case TreatmentType.emergency:
        return 'Emergency';
      case TreatmentType.consultation:
        return 'Consultation';
      case TreatmentType.other:
        return 'Other';
    }
  }

  String get emoji {
    switch (this) {
      case TreatmentType.checkup:
        return '🔍';
      case TreatmentType.cleaning:
        return '✨';
      case TreatmentType.filling:
        return '🔧';
      case TreatmentType.extraction:
        return '🦷';
      case TreatmentType.rootCanal:
        return '💉';
      case TreatmentType.crown:
        return '👑';
      case TreatmentType.bridge:
        return '🌉';
      case TreatmentType.implant:
        return '⚙️';
      case TreatmentType.braces:
        return '😁';
      case TreatmentType.whitening:
        return '⚡';
      case TreatmentType.veneer:
        return '💎';
      case TreatmentType.denture:
        return '🦷';
      case TreatmentType.sealant:
        return '🛡️';
      case TreatmentType.xray:
        return '📸';
      case TreatmentType.surgery:
        return '🏥';
      case TreatmentType.emergency:
        return '🚨';
      case TreatmentType.consultation:
        return '💬';
      case TreatmentType.other:
        return '📋';
    }
  }
}