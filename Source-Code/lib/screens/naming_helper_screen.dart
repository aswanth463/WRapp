import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../core/constants.dart';
import '../models/file_item.dart';
import '../models/gov_doc_category.dart';
import '../providers/filevia_provider.dart';

class NamingHelperScreen extends StatefulWidget {
  const NamingHelperScreen({super.key, this.provider});

  final FileviaProvider? provider;

  @override
  State<NamingHelperScreen> createState() => _NamingHelperScreenState();
}

class _NamingHelperScreenState extends State<NamingHelperScreen> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _detailController =
      TextEditingController(text: '2026');
  final TextEditingController _customTypeController = TextEditingController();

  String _selectedType = GovDocCategory.all.first.title;
  String _extension = 'pdf';

  static const List<String> _extensions = ['pdf', 'jpg', 'png'];

  @override
  void dispose() {
    _nameController.dispose();
    _detailController.dispose();
    _customTypeController.dispose();
    super.dispose();
  }

  String _sanitize(String input) {
    return input
        .trim()
        .replaceAll(RegExp(r'[^a-zA-Z0-9]+'), '_')
        .replaceAll(RegExp(r'_+'), '_')
        .replaceAll(RegExp(r'^_|_$'), '');
  }

  String get _generatedFilename {
    final rawType = _selectedType == 'Custom'
        ? _customTypeController.text
        : _selectedType;
    final parts = [
      _sanitize(rawType.isEmpty ? 'Document' : rawType),
      _sanitize(_nameController.text),
      _sanitize(_detailController.text),
    ].where((p) => p.isNotEmpty).toList();

    return '${parts.join('_')}.$_extension';
  }

  Future<void> _copyFilename() async {
    await Clipboard.setData(ClipboardData(text: _generatedFilename));
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Copied: $_generatedFilename')),
    );
  }

  void _saveToWorkspace() {
    final provider = widget.provider;
    if (provider == null) return;
    provider.addFile(
      name: _generatedFilename,
      category: FileCategory.documents,
      path: '/Documents/Government',
    );
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Saved "$_generatedFilename" to Documents')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final width = MediaQuery.sizeOf(context).width;
    final padding = width >= AppConstants.compactBreakpoint
        ? AppConstants.pagePaddingDesktop
        : AppConstants.pagePaddingMobile;

    final typeOptions = [
      ...GovDocCategory.all.map((c) => c.title),
      'Custom',
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Document Naming Helper'),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 680),
          child: ListView(
            padding: EdgeInsets.all(padding),
            children: [
              Text(
                'Generate clear, consistent filenames for your government documents in seconds.',
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 20),

              // Live preview card
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: theme.colorScheme.primaryContainer,
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Generated Filename',
                      style: theme.textTheme.labelLarge?.copyWith(
                        color: theme.colorScheme.onPrimaryContainer,
                      ),
                    ),
                    const SizedBox(height: 8),
                    SelectableText(
                      _generatedFilename,
                      style: theme.textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w800,
                        color: theme.colorScheme.onPrimaryContainer,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Wrap(
                      spacing: 10,
                      runSpacing: 8,
                      children: [
                        FilledButton.icon(
                          onPressed: _copyFilename,
                          icon: const Icon(Icons.copy_rounded),
                          label: const Text('Copy Name'),
                        ),
                        if (widget.provider != null)
                          OutlinedButton.icon(
                            onPressed: _saveToWorkspace,
                            icon: const Icon(Icons.save_outlined),
                            label: const Text('Save to Documents'),
                          ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // Document Type
              DropdownButtonFormField<String>(
                value: _selectedType,
                decoration: const InputDecoration(
                  labelText: 'Document Type',
                  prefixIcon: Icon(Icons.category_outlined),
                ),
                items: typeOptions
                    .map(
                      (type) => DropdownMenuItem(
                        value: type,
                        child: Text(type),
                      ),
                    )
                    .toList(),
                onChanged: (value) {
                  if (value != null) {
                    setState(() => _selectedType = value);
                  }
                },
              ),
              if (_selectedType == 'Custom') ...[
                const SizedBox(height: 14),
                TextField(
                  controller: _customTypeController,
                  onChanged: (_) => setState(() {}),
                  decoration: const InputDecoration(
                    labelText: 'Custom Document Type',
                    hintText: 'e.g., Medical Report',
                    prefixIcon: Icon(Icons.description_outlined),
                  ),
                ),
              ],
              const SizedBox(height: 14),

              // Person's Name
              TextField(
                controller: _nameController,
                onChanged: (_) => setState(() {}),
                decoration: const InputDecoration(
                  labelText: "Person's Name",
                  hintText: 'e.g., Arun Kumar',
                  prefixIcon: Icon(Icons.person_outline_rounded),
                ),
              ),
              const SizedBox(height: 14),

              // Year or relevant detail
              TextField(
                controller: _detailController,
                onChanged: (_) => setState(() {}),
                decoration: const InputDecoration(
                  labelText: 'Year or Extra Detail',
                  hintText: 'e.g., 2026, Front, Back, Renewal',
                  prefixIcon: Icon(Icons.calendar_today_outlined),
                ),
              ),
              const SizedBox(height: 16),

              // File extension selector
              Text(
                'File Format',
                style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 8),
              SegmentedButton<String>(
                segments: _extensions
                    .map(
                      (ext) => ButtonSegment(
                        value: ext,
                        label: Text('.${ext.toUpperCase()}'),
                      ),
                    )
                    .toList(),
                selected: {_extension},
                onSelectionChanged: (selection) {
                  setState(() => _extension = selection.first);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
