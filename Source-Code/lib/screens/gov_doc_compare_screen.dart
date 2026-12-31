import 'package:material_ui/material_ui.dart';

import '../core/constants.dart';
import '../models/gov_doc_category.dart';

class GovDocCompareScreen extends StatefulWidget {
  const GovDocCompareScreen({super.key});

  @override
  State<GovDocCompareScreen> createState() => _GovDocCompareScreenState();
}

class _GovDocCompareScreenState extends State<GovDocCompareScreen> {
  GovDocCategory _docA = GovDocCategory.all[0]; // Aadhaar Card
  GovDocCategory _docB = GovDocCategory.all[1]; // PAN Card

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final width = MediaQuery.sizeOf(context).width;
    final padding = width >= AppConstants.compactBreakpoint
        ? AppConstants.pagePaddingDesktop
        : AppConstants.pagePaddingMobile;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Compare Documents'),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 960),
          child: ListView(
            padding: EdgeInsets.all(padding),
            children: [
              Text(
                'Compare two government documents side by side to understand their purpose and key differences.',
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 16),

              // Selectors
              Row(
                children: [
                  Expanded(
                    child: DropdownButtonFormField<GovDocCategory>(
                      initialValue: _docA,
                      isExpanded: true,
                      decoration: const InputDecoration(labelText: 'Document 1'),
                      items: GovDocCategory.all
                          .map(
                            (doc) => DropdownMenuItem(
                              value: doc,
                              child: Text(doc.title, overflow: TextOverflow.ellipsis),
                            ),
                          )
                          .toList(),
                      onChanged: (value) {
                        if (value != null) setState(() => _docA = value);
                      },
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: DropdownButtonFormField<GovDocCategory>(
                      initialValue: _docB,
                      isExpanded: true,
                      decoration: const InputDecoration(labelText: 'Document 2'),
                      items: GovDocCategory.all
                          .map(
                            (doc) => DropdownMenuItem(
                              value: doc,
                              child: Text(doc.title, overflow: TextOverflow.ellipsis),
                            ),
                          )
                          .toList(),
                      onChanged: (value) {
                        if (value != null) setState(() => _docB = value);
                      },
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),

              // Side-by-side comparison cards
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(child: _CompareCard(doc: _docA)),
                  const SizedBox(width: 12),
                  Expanded(child: _CompareCard(doc: _docB)),
                ],
              ),
              const SizedBox(height: 28),

              // At-a-glance usage matrix
              Text(
                'Quick Use-Case Comparison',
                style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 12),
              Card(
                clipBehavior: Clip.antiAlias,
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: DataTable(
                    columns: const [
                      DataColumn(label: Text('Document')),
                      DataColumn(label: Text('ID Proof')),
                      DataColumn(label: Text('Address')),
                      DataColumn(label: Text('Tax / Bank')),
                      DataColumn(label: Text('Travel')),
                    ],
                    rows: const [
                      DataRow(cells: [
                        DataCell(Text('Aadhaar Card', style: TextStyle(fontWeight: FontWeight.w600))),
                        DataCell(Icon(Icons.check_circle, color: Color(0xFF059669), size: 20)),
                        DataCell(Icon(Icons.check_circle, color: Color(0xFF059669), size: 20)),
                        DataCell(Icon(Icons.check_circle, color: Color(0xFF059669), size: 20)),
                        DataCell(Icon(Icons.remove_circle_outline, color: Color(0xFF94A3B8), size: 20)),
                      ]),
                      DataRow(cells: [
                        DataCell(Text('PAN Card', style: TextStyle(fontWeight: FontWeight.w600))),
                        DataCell(Icon(Icons.check_circle, color: Color(0xFF059669), size: 20)),
                        DataCell(Icon(Icons.remove_circle_outline, color: Color(0xFF94A3B8), size: 20)),
                        DataCell(Icon(Icons.check_circle, color: Color(0xFF059669), size: 20)),
                        DataCell(Icon(Icons.remove_circle_outline, color: Color(0xFF94A3B8), size: 20)),
                      ]),
                      DataRow(cells: [
                        DataCell(Text('Voter ID', style: TextStyle(fontWeight: FontWeight.w600))),
                        DataCell(Icon(Icons.check_circle, color: Color(0xFF059669), size: 20)),
                        DataCell(Icon(Icons.check_circle, color: Color(0xFF059669), size: 20)),
                        DataCell(Icon(Icons.remove_circle_outline, color: Color(0xFF94A3B8), size: 20)),
                        DataCell(Icon(Icons.remove_circle_outline, color: Color(0xFF94A3B8), size: 20)),
                      ]),
                      DataRow(cells: [
                        DataCell(Text('Passport', style: TextStyle(fontWeight: FontWeight.w600))),
                        DataCell(Icon(Icons.check_circle, color: Color(0xFF059669), size: 20)),
                        DataCell(Icon(Icons.check_circle, color: Color(0xFF059669), size: 20)),
                        DataCell(Icon(Icons.remove_circle_outline, color: Color(0xFF94A3B8), size: 20)),
                        DataCell(Icon(Icons.check_circle, color: Color(0xFF059669), size: 20)),
                      ]),
                      DataRow(cells: [
                        DataCell(Text('Driving Licence', style: TextStyle(fontWeight: FontWeight.w600))),
                        DataCell(Icon(Icons.check_circle, color: Color(0xFF059669), size: 20)),
                        DataCell(Icon(Icons.check_circle, color: Color(0xFF059669), size: 20)),
                        DataCell(Icon(Icons.remove_circle_outline, color: Color(0xFF94A3B8), size: 20)),
                        DataCell(Icon(Icons.remove_circle_outline, color: Color(0xFF94A3B8), size: 20)),
                      ]),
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

class _CompareCard extends StatelessWidget {
  const _CompareCard({required this.doc});

  final GovDocCategory doc;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: doc.color.withValues(alpha: 0.14),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(doc.icon, color: doc.color),
            ),
            const SizedBox(height: 10),
            Text(
              doc.title,
              style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 10),
            _InfoRow(label: 'Purpose', value: doc.shortDescription),
            const Divider(height: 20),
            _InfoRow(label: 'Issued By', value: doc.authority),
            const Divider(height: 20),
            _InfoRow(label: 'File Name', value: doc.namingExample),
            const Divider(height: 20),
            _InfoRow(
              label: 'Key Tip',
              value: doc.tips.isNotEmpty ? doc.tips.first : 'Keep a clear PDF scan.',
            ),
          ],
        ),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: theme.textTheme.labelSmall?.copyWith(
            color: theme.colorScheme.primary,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 3),
        Text(
          value,
          style: theme.textTheme.bodySmall,
        ),
      ],
    );
  }
}
