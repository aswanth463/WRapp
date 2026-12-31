import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../core/constants.dart';
import '../models/file_item.dart';
import '../models/gov_doc_category.dart';
import '../providers/filevia_provider.dart';
import 'help_screen.dart';
import 'naming_history_screen.dart';

class _NamingTemplate {
  const _NamingTemplate({
    required this.label,
    required this.docType,
    required this.sampleDetail,
    required this.extension,
  });

  final String label;
  final String docType;
  final String sampleDetail;
  final String extension;
}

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
  String _separator = '_';
  String _pattern = 'type_name_detail';
  DateTime _selectedDate = DateTime.now();

  static const List<String> _extensions = ['pdf', 'jpg', 'png'];

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(1990),
      lastDate: DateTime(2050),
    );
    if (picked != null) {
      final y = picked.year.toString();
      final m = picked.month.toString().padLeft(2, '0');
      final d = picked.day.toString().padLeft(2, '0');
      setState(() {
        _selectedDate = picked;
        _detailController.text = '$y-$m-$d';
      });
    }
  }

  static const List<_NamingTemplate> _templates = [
    _NamingTemplate(
      label: 'Aadhaar Front',
      docType: 'Aadhaar Card',
      sampleDetail: 'Front_2026',
      extension: 'pdf',
    ),
    _NamingTemplate(
      label: 'PAN Card',
      docType: 'PAN Card',
      sampleDetail: '2026',
      extension: 'pdf',
    ),
    _NamingTemplate(
      label: 'Passport',
      docType: 'Passport',
      sampleDetail: 'Valid_2036',
      extension: 'pdf',
    ),
    _NamingTemplate(
      label: 'Voter ID',
      docType: 'Voter ID',
      sampleDetail: 'EPIC',
      extension: 'pdf',
    ),
    _NamingTemplate(
      label: 'Driving Licence',
      docType: 'Driving Licence',
      sampleDetail: 'Front_Back',
      extension: 'pdf',
    ),
    _NamingTemplate(
      label: 'Birth Cert',
      docType: 'Birth Certificate',
      sampleDetail: 'Original',
      extension: 'pdf',
    ),
    _NamingTemplate(
      label: 'Income Cert',
      docType: 'Income Certificate',
      sampleDetail: 'FY2026',
      extension: 'pdf',
    ),
    _NamingTemplate(
      label: 'Community Cert',
      docType: 'Community Certificate',
      sampleDetail: 'Signed',
      extension: 'pdf',
    ),
  ];

  @override
  void dispose() {
    _nameController.dispose();
    _detailController.dispose();
    _customTypeController.dispose();
    super.dispose();
  }

  String _sanitize(String input) {
    final sep = _separator == ' ' ? ' ' : _separator;
    return input
        .trim()
        .replaceAll(RegExp(r'[^a-zA-Z0-9]+'), sep)
        .replaceAll(RegExp(r'[_ \-]+'), sep)
        .trim();
  }

  String get _generatedFilename {
    final rawType = _selectedType == 'Custom'
        ? _customTypeController.text
        : _selectedType;
    final typePart = _sanitize(rawType.isEmpty ? 'Document' : rawType);
    final namePart = _sanitize(_nameController.text);
    final detailPart = _sanitize(_detailController.text);

    List<String> ordered;
    switch (_pattern) {
      case 'detail_type_name':
        ordered = [detailPart, typePart, namePart];
      case 'name_type_detail':
        ordered = [namePart, typePart, detailPart];
      default:
        ordered = [typePart, namePart, detailPart];
    }

    final clean = ordered.where((p) => p.isNotEmpty).toList();
    return '${clean.join(_separator)}.$_extension';
  }

  void _applyTemplate(_NamingTemplate template) {
    setState(() {
      _selectedType = template.docType;
      _detailController.text = template.sampleDetail;
      _extension = template.extension;
    });
  }

  Future<void> _copyFilename() async {
    widget.provider?.addNamingHistory(_generatedFilename);
    await Clipboard.setData(ClipboardData(text: _generatedFilename));
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Copied: $_generatedFilename')),
    );
  }

  Future<void> _shareFilename() async {
    final shareText = 'Filevia Document Name:\n$_generatedFilename\n'
        'Type: $_selectedType\n'
        'Format: .${_extension.toUpperCase()}';
    await Clipboard.setData(ClipboardData(text: shareText));
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Share text copied to clipboard — ready to paste & share!'),
      ),
    );
  }

  void _saveToWorkspace() {
    final provider = widget.provider;
    if (provider == null) return;
    provider.addNamingHistory(_generatedFilename);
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
        actions: [
          IconButton(
            tooltip: 'Naming help & examples',
            icon: const Icon(Icons.help_outline_rounded),
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) => const HelpScreen(),
              ),
            ),
          ),
          if (widget.provider != null)
            IconButton(
              tooltip: 'Filename history',
              icon: const Icon(Icons.history_rounded),
              onPressed: () => Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => NamingHistoryScreen(provider: widget.provider!),
                ),
              ),
            ),
        ],
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 680),
          child: ListView(
            padding: EdgeInsets.all(padding),
            children: [
              Text(
                'Pick a predefined template or customize the format below to generate clean filenames.',
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 16),

              // Predefined templates
              Text(
                'Predefined Templates',
                style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: _templates
                    .map(
                      (tpl) => ActionChip(
                        avatar: const Icon(Icons.description_outlined, size: 16),
                        label: Text(tpl.label),
                        onPressed: () => _applyTemplate(tpl),
                      ),
                    )
                    .toList(),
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
                        FilledButton.tonalIcon(
                          onPressed: _shareFilename,
                          icon: const Icon(Icons.share_rounded),
                          label: const Text('Share'),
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
                initialValue: _selectedType,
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

              // Date / Year or relevant detail
              TextField(
                controller: _detailController,
                onChanged: (_) => setState(() {}),
                decoration: InputDecoration(
                  labelText: 'Date, Year or Extra Detail',
                  hintText: 'e.g., 2026-12-31, Front, Back, Renewal',
                  prefixIcon: const Icon(Icons.calendar_today_outlined),
                  suffixIcon: IconButton(
                    tooltip: 'Pick date',
                    icon: const Icon(Icons.date_range_rounded),
                    onPressed: _pickDate,
                  ),
                ),
              ),
              const SizedBox(height: 18),

              // Pattern selector
              Text(
                'Filename Format Pattern',
                style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 8),
              DropdownButtonFormField<String>(
                initialValue: _pattern,
                decoration: const InputDecoration(
                  prefixIcon: Icon(Icons.format_list_bulleted_rounded),
                ),
                items: const [
                  DropdownMenuItem(
                    value: 'type_name_detail',
                    child: Text('Type + Name + Detail (e.g., Aadhaar_Arun_2026)'),
                  ),
                  DropdownMenuItem(
                    value: 'detail_type_name',
                    child: Text('Detail + Type + Name (e.g., 2026_Aadhaar_Arun)'),
                  ),
                  DropdownMenuItem(
                    value: 'name_type_detail',
                    child: Text('Name + Type + Detail (e.g., Arun_Aadhaar_2026)'),
                  ),
                ],
                onChanged: (value) {
                  if (value != null) setState(() => _pattern = value);
                },
              ),
              const SizedBox(height: 16),

              // Separator selector
              Text(
                'Word Separator',
                style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 8),
              SegmentedButton<String>(
                segments: const [
                  ButtonSegment(value: '_', label: Text('Underscore (_)')),
                  ButtonSegment(value: '-', label: Text('Hyphen (-)')),
                  ButtonSegment(value: ' ', label: Text('Space')),
                ],
                selected: {_separator},
                onSelectionChanged: (selection) {
                  setState(() => _separator = selection.first);
                },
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
