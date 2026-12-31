import 'package:material_ui/material_ui.dart';

import '../core/constants.dart';

class _ProcedureGuide {
  const _ProcedureGuide({
    required this.title,
    required this.shortLabel,
    required this.summary,
    required this.timeline,
    required this.color,
    required this.icon,
    required this.requirements,
    required this.steps,
  });

  final String title;
  final String shortLabel;
  final String summary;
  final String timeline;
  final Color color;
  final IconData icon;
  final List<String> requirements;
  final List<String> steps;
}

class ProcedureGuidesScreen extends StatefulWidget {
  const ProcedureGuidesScreen({super.key});

  @override
  State<ProcedureGuidesScreen> createState() => _ProcedureGuidesScreenState();
}

class _ProcedureGuidesScreenState extends State<ProcedureGuidesScreen> {
  int _selectedIndex = 0;

  static const List<_ProcedureGuide> _guides = [
    _ProcedureGuide(
      title: 'Aadhaar Card Procedure',
      shortLabel: 'Aadhaar',
      summary: 'How to apply for a new Aadhaar card or update your address and mobile number.',
      timeline: 'Usually 7–30 days',
      color: Color(0xFF2563EB),
      icon: Icons.fingerprint_rounded,
      requirements: [
        'Proof of Identity (Passport, PAN, or Voter ID)',
        'Proof of Address (Utility bill, Bank passbook, or Rent agreement)',
        'Date of Birth proof (Birth certificate or SSLC marksheet)',
      ],
      steps: [
        'Visit the official UIDAI website to locate your nearest Aadhaar Seva Kendra.',
        'Book an appointment online or walk in with original supporting documents.',
        'Fill out the enrolment/update form and complete biometric verification.',
        'Collect the enrolment acknowledgement slip containing the 14-digit URN.',
        'Track status online and download your e-Aadhaar PDF once approved.',
      ],
    ),
    _ProcedureGuide(
      title: 'PAN Card Procedure',
      shortLabel: 'PAN Card',
      summary: 'Simple steps to get a new PAN card or instant e-PAN online.',
      timeline: 'Instant e-PAN or 10–15 days',
      color: Color(0xFF0EA5E9),
      icon: Icons.credit_card_rounded,
      requirements: [
        'Aadhaar Card linked with an active mobile number',
        'Passport-size photograph and signature scan (for physical card)',
        'Valid email ID for receiving the e-PAN PDF',
      ],
      steps: [
        'Choose Income Tax e-Filing (for instant e-PAN) or Protean/NSDL (for physical card).',
        'Select Form 49A for Indian citizens and fill in your personal details.',
        'Verify your identity using Aadhaar OTP e-KYC.',
        'Pay the applicable fee (if ordering a physical card) and submit.',
        'Save the acknowledgement number and download the signed e-PAN PDF.',
      ],
    ),
    _ProcedureGuide(
      title: 'Passport Procedure',
      shortLabel: 'Passport',
      summary: 'Step-by-step guide to applying for a fresh passport or renewal.',
      timeline: 'Usually 2–4 weeks',
      color: Color(0xFF059669),
      icon: Icons.menu_book_rounded,
      requirements: [
        'Proof of Address (Aadhaar, Utility bill, or Bank statement)',
        'Proof of Date of Birth (Birth certificate or PAN card)',
        '10th marksheet for Non-ECR status (if applicable)',
      ],
      steps: [
        'Register and log in on the official Passport Seva portal.',
        'Fill out the online passport application form and verify spelling carefully.',
        'Pay the fee online and schedule an appointment at your nearest PSK.',
        'Visit the PSK on time with all original documents for verification.',
        'Complete police verification at your address and track dispatch online.',
      ],
    ),
    _ProcedureGuide(
      title: 'Voter ID Procedure',
      shortLabel: 'Voter ID',
      summary: 'How eligible citizens (18+) can register and download their e-EPIC.',
      timeline: 'Usually 2–6 weeks',
      color: Color(0xFF7C3AED),
      icon: Icons.how_to_vote_rounded,
      requirements: [
        'Age proof showing 18 years or above',
        'Address proof in your current constituency',
        'Recent passport-size color photograph',
      ],
      steps: [
        'Open the official Voter Services Portal (voters.eci.gov.in).',
        'Create an account and select Form 6 for new voter registration.',
        'Enter your personal, family, and constituency details.',
        'Upload your photo, age proof, and address proof documents.',
        'Submit and track your application; download e-EPIC once approved.',
      ],
    ),
    _ProcedureGuide(
      title: 'Driving Licence Procedure',
      shortLabel: 'Driving Licence',
      summary: 'From Learner’s Licence to permanent Driving Licence via Parivahan.',
      timeline: '30+ days (LL to permanent DL)',
      color: Color(0xFFD97706),
      icon: Icons.directions_car_rounded,
      requirements: [
        'Age & address proof (Aadhaar Card or Passport)',
        'Medical certificate (Form 1A) if applicable',
        'Valid Learner’s Licence (held for at least 30 days before permanent DL)',
      ],
      steps: [
        'Visit parivahan.gov.in and select Driving Licence Related Services.',
        'Apply for a Learner’s Licence (LL) and pass the road-rules quiz.',
        'Practice driving for at least 30 days after receiving your LL.',
        'Book a driving test slot at your local RTO and pass the practical test.',
        'Download your digital DL and store it safely in Filevia or DigiLocker.',
      ],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final width = MediaQuery.sizeOf(context).width;
    final padding = width >= AppConstants.compactBreakpoint
        ? AppConstants.pagePaddingDesktop
        : AppConstants.pagePaddingMobile;

    final guide = _guides[_selectedIndex];
    final hasPrev = _selectedIndex > 0;
    final hasNext = _selectedIndex < _guides.length - 1;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Procedure Guides'),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 820),
          child: ListView(
            padding: EdgeInsets.all(padding),
            children: [
              // Topic navigation chips
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: List.generate(_guides.length, (index) {
                    final item = _guides[index];
                    return Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: ChoiceChip(
                        avatar: Icon(item.icon, size: 18),
                        label: Text(item.shortLabel),
                        selected: _selectedIndex == index,
                        onSelected: (_) => setState(() => _selectedIndex = index),
                      ),
                    );
                  }),
                ),
              ),
              const SizedBox(height: 20),

              // Guide header
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: guide.color.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: guide.color.withValues(alpha: 0.3)),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 56,
                      height: 56,
                      decoration: BoxDecoration(
                        color: guide.color,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Icon(guide.icon, size: 30, color: Colors.white),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            guide.title,
                            style: theme.textTheme.titleLarge?.copyWith(
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(guide.summary, style: theme.textTheme.bodyMedium),
                          const SizedBox(height: 6),
                          Text(
                            'Estimated time: ${guide.timeline}',
                            style: theme.textTheme.labelMedium?.copyWith(
                              color: guide.color,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              // Requirements
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Requirements',
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 12),
                      ...guide.requirements.map(
                        (req) => Padding(
                          padding: const EdgeInsets.only(bottom: 8),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Icon(Icons.check_circle_rounded, size: 20, color: guide.color),
                              const SizedBox(width: 10),
                              Expanded(child: Text(req, style: theme.textTheme.bodyMedium)),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 12),

              // Step-by-step procedure
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Step-by-Step Procedure',
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 12),
                      ...List.generate(guide.steps.length, (i) {
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              CircleAvatar(
                                radius: 13,
                                backgroundColor: guide.color,
                                child: Text(
                                  '${i + 1}',
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Text(
                                  guide.steps[i],
                                  style: theme.textTheme.bodyMedium,
                                ),
                              ),
                            ],
                          ),
                        );
                      }),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),

              // Previous / Next guide navigation
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: hasPrev
                          ? () => setState(() => _selectedIndex--)
                          : null,
                      icon: const Icon(Icons.arrow_back_rounded),
                      label: const Text('Previous Guide'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: FilledButton.icon(
                      onPressed: hasNext
                          ? () => setState(() => _selectedIndex++)
                          : null,
                      icon: const Icon(Icons.arrow_forward_rounded),
                      label: const Text('Next Guide'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
