import 'package:material_ui/material_ui.dart';

import '../core/constants.dart';

class _FaqItem {
  const _FaqItem({required this.question, required this.answer});

  final String question;
  final String answer;
}

class HelpScreen extends StatelessWidget {
  const HelpScreen({super.key});

  static const List<_FaqItem> _faqs = [
    _FaqItem(
      question: 'Why should I rename government documents?',
      answer:
          'Clear names let you find any ID or certificate in seconds when applying for jobs, colleges, banks, or travel—without opening every PDF to check what it is.',
    ),
    _FaqItem(
      question: 'What is the best filename format for beginners?',
      answer:
          'Use DocumentType_PersonName_Year.pdf. For example: Passport_Arun_Kumar_2026.pdf or PAN_Card_Priya_2026.pdf.',
    ),
    _FaqItem(
      question: 'Why use underscores (_) instead of spaces?',
      answer:
          'Some government portals reject filenames with spaces or special symbols. Underscores (_) and hyphens (-) work reliably everywhere.',
    ),
    _FaqItem(
      question: 'Are my bookmarks and checklists saved offline?',
      answer:
          'Yes. Filevia stores your bookmarks, checklist progress, and filename history locally on your device using shared_preferences.',
    ),
    _FaqItem(
      question: 'Can I keep front and back scans organized?',
      answer:
          'Yes. Add "Front" or "Back" in the Extra Detail field in the Naming Helper (for example, Aadhaar_Card_Arun_Front.pdf).',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final width = MediaQuery.sizeOf(context).width;
    final padding = width >= AppConstants.compactBreakpoint
        ? AppConstants.pagePaddingDesktop
        : AppConstants.pagePaddingMobile;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Help & FAQ'),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 820),
          child: ListView(
            padding: EdgeInsets.all(padding),
            children: [
              Text(
                'Simple Guide to Naming Government Documents',
                style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w800),
              ),
              const SizedBox(height: 6),
              Text(
                'Follow these easy habits to keep your important files neat, searchable, and ready for any portal.',
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 20),

              // Good vs Bad examples
              Text(
                'Good vs. Bad Examples',
                style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 10),
              const _ExampleCard(
                badName: 'IMG_20260412_9821.pdf',
                goodName: 'Aadhaar_Card_Arun_2026.pdf',
              ),
              const _ExampleCard(
                badName: 'scan_final_v2.jpg',
                goodName: 'PAN_Card_Priya_Front.jpg',
              ),
              const _ExampleCard(
                badName: 'doc(1).pdf',
                goodName: 'Passport_Rahul_Valid_2036.pdf',
              ),
              const _ExampleCard(
                badName: 'new file.pdf',
                goodName: 'Income_Certificate_FY2026.pdf',
              ),
              const SizedBox(height: 24),

              // FAQs
              Text(
                'Frequently Asked Questions',
                style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 10),
              ..._faqs.map(
                (faq) => Card(
                  margin: const EdgeInsets.only(bottom: 10),
                  clipBehavior: Clip.antiAlias,
                  child: ExpansionTile(
                    title: Text(
                      faq.question,
                      style: theme.textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                    children: [
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          faq.answer,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ExampleCard extends StatelessWidget {
  const _ExampleCard({required this.badName, required this.goodName});

  final String badName;
  final String goodName;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.cancel_rounded, color: Color(0xFFEF4444), size: 18),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    badName,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.colorScheme.error,
                      decoration: TextDecoration.lineThrough,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),
            Row(
              children: [
                const Icon(Icons.check_circle_rounded, color: Color(0xFF10B981), size: 18),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    goodName,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                      color: const Color(0xFF047857),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
