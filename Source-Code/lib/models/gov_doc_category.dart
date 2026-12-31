import 'package:material_ui/material_ui.dart';

class GovDocCategory {
  const GovDocCategory({
    required this.id,
    required this.title,
    required this.shortDescription,
    required this.authority,
    required this.icon,
    required this.color,
    required this.namingExample,
    required this.requiredDocs,
    required this.tips,
  });

  final String id;
  final String title;
  final String shortDescription;
  final String authority;
  final IconData icon;
  final Color color;
  final String namingExample;
  final List<String> requiredDocs;
  final List<String> tips;

  static const List<GovDocCategory> all = [
    GovDocCategory(
      id: 'aadhaar',
      title: 'Aadhaar Card',
      shortDescription: '12-digit unique identity proof for residents of India.',
      authority: 'UIDAI (Unique Identification Authority of India)',
      icon: Icons.fingerprint_rounded,
      color: Color(0xFF2563EB),
      namingExample: 'Aadhaar_Card_FullName_2026.pdf',
      requiredDocs: [
        'Proof of Identity (Passport, PAN, or Voter ID)',
        'Proof of Address (Utility bill, Bank passbook, or Rent agreement)',
        'Date of Birth proof (Birth certificate or SSLC marksheet)',
      ],
      tips: [
        'Keep your registered mobile number active for OTP updates.',
        'Download the masked Aadhaar when sharing for general verification.',
      ],
    ),
    GovDocCategory(
      id: 'pan',
      title: 'PAN Card',
      shortDescription: 'Permanent Account Number for tax and financial records.',
      authority: 'Income Tax Department (NSDL / UTIITSL)',
      icon: Icons.credit_card_rounded,
      color: Color(0xFF0EA5E9),
      namingExample: 'PAN_Card_FullName.pdf',
      requiredDocs: [
        'Identity proof (Aadhaar Card or Passport)',
        'Address proof (Aadhaar, Voter ID, or Utility bill)',
        'Recent passport-size photograph and signature scan',
      ],
      tips: [
        'Ensure your name matches your Aadhaar card exactly for linking.',
        'Save both the e-PAN PDF and a clear scan of the physical card.',
      ],
    ),
    GovDocCategory(
      id: 'voter_id',
      title: 'Voter ID',
      shortDescription: 'EPIC card issued to eligible citizens for voting.',
      authority: 'Election Commission of India (ECI)',
      icon: Icons.how_to_vote_rounded,
      color: Color(0xFF7C3AED),
      namingExample: 'Voter_ID_EPIC_FullName.pdf',
      requiredDocs: [
        'Age proof (Birth certificate, Aadhaar, or SSLC certificate)',
        'Address proof (Utility bill, Ration card, or Bank passbook)',
        'Recent passport-size color photograph',
      ],
      tips: [
        'Verify your constituency details before every election.',
        'Store the digital e-EPIC PDF for quick offline access.',
      ],
    ),
    GovDocCategory(
      id: 'passport',
      title: 'Passport',
      shortDescription: 'Official international travel and nationality document.',
      authority: 'Ministry of External Affairs (Passport Seva)',
      icon: Icons.menu_book_rounded,
      color: Color(0xFF059669),
      namingExample: 'Passport_FullName_2026.pdf',
      requiredDocs: [
        'Proof of Address (Aadhaar, Utility bill, or Bank statement)',
        'Proof of Date of Birth (Birth certificate or PAN card)',
        'Non-ECR proof (if applicable, e.g., 10th marksheet)',
      ],
      tips: [
        'Save clear scans of both the front and back address pages.',
        'Track your expiry date and renew 6–9 months in advance.',
      ],
    ),
    GovDocCategory(
      id: 'driving_licence',
      title: 'Driving Licence',
      shortDescription: 'Official permit to drive motor vehicles on public roads.',
      authority: 'Regional Transport Office (RTO / Parivahan)',
      icon: Icons.directions_car_rounded,
      color: Color(0xFFD97706),
      namingExample: 'Driving_Licence_FullName_2026.pdf',
      requiredDocs: [
        'Learner’s Licence (for permanent DL application)',
        'Age & Address proof (Aadhaar or Passport)',
        'Form 1 / 1A medical fitness certificate (if required)',
      ],
      tips: [
        'Note the validity date for both non-transport and transport classes.',
        'Keep a high-resolution scan of front and back sides.',
      ],
    ),
    GovDocCategory(
      id: 'birth_cert',
      title: 'Birth Certificate',
      shortDescription: 'Official record of birth date, place, and parentage.',
      authority: 'Municipal Corporation / Registrar of Births & Deaths',
      icon: Icons.child_care_rounded,
      color: Color(0xFFEC4899),
      namingExample: 'Birth_Certificate_FullName.pdf',
      requiredDocs: [
        'Hospital discharge summary or birth slip',
        'Parents’ identity proofs (Aadhaar or Passport)',
        'Address proof of parents',
      ],
      tips: [
        'Verify the spelling of the child’s and parents’ names immediately.',
        'Keep a certified copy alongside the digital PDF.',
      ],
    ),
    GovDocCategory(
      id: 'income_cert',
      title: 'Income Certificate',
      shortDescription: 'Proof of annual family income for scholarships and schemes.',
      authority: 'State Revenue Department / Tahsildar Office',
      icon: Icons.account_balance_wallet_rounded,
      color: Color(0xFF14B8A6),
      namingExample: 'Income_Certificate_2026.pdf',
      requiredDocs: [
        'Salary slips or income self-declaration',
        'Ration card / Family card copy',
        'Aadhaar Card and address proof',
      ],
      tips: [
        'Income certificates usually expire after 1 year — note the issue date.',
        'Store the acknowledgment slip until the final PDF is issued.',
      ],
    ),
    GovDocCategory(
      id: 'community_cert',
      title: 'Community Certificate',
      shortDescription: 'Official certificate verifying social category/community.',
      authority: 'State Revenue Department (e-District)',
      icon: Icons.groups_rounded,
      color: Color(0xFF6366F1),
      namingExample: 'Community_Certificate_FullName.pdf',
      requiredDocs: [
        'Parent’s community certificate',
        'Transfer Certificate (TC) or school record',
        'Aadhaar Card and Ration Card',
      ],
      tips: [
        'Keep the digitally signed e-District PDF with QR code intact.',
      ],
    ),
    GovDocCategory(
      id: 'domicile_cert',
      title: 'Domicile Certificate',
      shortDescription: 'Proof of permanent residence in a state or union territory.',
      authority: 'State Revenue Department / e-District',
      icon: Icons.home_work_rounded,
      color: Color(0xFF0284C7),
      namingExample: 'Domicile_Certificate_FullName.pdf',
      requiredDocs: [
        'Long-term address proof (Ration card, Electricity bill, or Property deed)',
        'Aadhaar Card or Voter ID',
        'Schooling or birth proof in the state',
      ],
      tips: [
        'Useful for state college admissions and government job applications.',
      ],
    ),
    GovDocCategory(
      id: 'ration_card',
      title: 'Ration Card',
      shortDescription: 'Family card for PDS benefits and household address proof.',
      authority: 'Department of Food & Civil Supplies',
      icon: Icons.receipt_long_rounded,
      color: Color(0xFFEF4444),
      namingExample: 'Ration_Card_Family_2026.pdf',
      requiredDocs: [
        'Aadhaar cards of all family members',
        'Residence proof (Rental agreement or Utility bill)',
        'Head of family passport-size photograph',
      ],
      tips: [
        'Keep family member details updated after address or household changes.',
      ],
    ),
  ];
}
