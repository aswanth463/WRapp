import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../core/constants.dart';

class _GovServiceItem {
  const _GovServiceItem({
    required this.name,
    required this.description,
    required this.url,
    required this.icon,
  });

  final String name;
  final String description;
  final String url;
  final IconData icon;
}

class _GovServiceGroup {
  const _GovServiceGroup({
    required this.category,
    required this.color,
    required this.items,
  });

  final String category;
  final Color color;
  final List<_GovServiceItem> items;
}

class GovServicesScreen extends StatelessWidget {
  const GovServicesScreen({super.key});

  static const List<_GovServiceGroup> _groups = [
    _GovServiceGroup(
      category: 'Identity & Digital Locker',
      color: Color(0xFF2563EB),
      items: [
        _GovServiceItem(
          name: 'UIDAI (Aadhaar)',
          description: 'Download e-Aadhaar, check status, and update address details.',
          url: 'https://uidai.gov.in',
          icon: Icons.fingerprint_rounded,
        ),
        _GovServiceItem(
          name: 'DigiLocker',
          description: 'Official digital wallet to access issued government documents.',
          url: 'https://www.digilocker.gov.in',
          icon: Icons.cloud_done_outlined,
        ),
        _GovServiceItem(
          name: 'Voter Services Portal (ECI)',
          description: 'Register as a voter, download e-EPIC, and verify details.',
          url: 'https://voters.eci.gov.in',
          icon: Icons.how_to_vote_rounded,
        ),
      ],
    ),
    _GovServiceGroup(
      category: 'Tax & Finance',
      color: Color(0xFF0EA5E9),
      items: [
        _GovServiceItem(
          name: 'Income Tax e-Filing',
          description: 'Link PAN with Aadhaar, get instant e-PAN, and file returns.',
          url: 'https://www.incometax.gov.in',
          icon: Icons.account_balance_wallet_rounded,
        ),
        _GovServiceItem(
          name: 'Protean (NSDL) PAN',
          description: 'Apply for a new PAN card or request reprints and corrections.',
          url: 'https://www.onlineservices.nsdl.com/paam/endUserRegisterContact.html',
          icon: Icons.credit_card_rounded,
        ),
      ],
    ),
    _GovServiceGroup(
      category: 'Travel & Transport',
      color: Color(0xFF059669),
      items: [
        _GovServiceItem(
          name: 'Passport Seva',
          description: 'Apply, renew, and track passport applications online.',
          url: 'https://www.passportindia.gov.in',
          icon: Icons.menu_book_rounded,
        ),
        _GovServiceItem(
          name: 'Parivahan Sewa (RTO)',
          description: 'Driving licence, learner licence, and vehicle RC services.',
          url: 'https://parivahan.gov.in',
          icon: Icons.directions_car_rounded,
        ),
      ],
    ),
    _GovServiceGroup(
      category: 'Certificates & Portals',
      color: Color(0xFF7C3AED),
      items: [
        _GovServiceItem(
          name: 'National Portal of India',
          description: 'Single-window gateway to official government information.',
          url: 'https://www.india.gov.in',
          icon: Icons.public_rounded,
        ),
        _GovServiceItem(
          name: 'UMANG App Portal',
          description: 'Unified platform for central and state e-Governance services.',
          url: 'https://web.umang.gov.in',
          icon: Icons.apps_rounded,
        ),
      ],
    ),
  ];

  Future<void> _copyUrl(BuildContext context, String url) async {
    await Clipboard.setData(ClipboardData(text: url));
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Copied "$url". Internet connection required to open official portals.',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final width = MediaQuery.sizeOf(context).width;
    final padding = width >= AppConstants.compactBreakpoint
        ? AppConstants.pagePaddingDesktop
        : AppConstants.pagePaddingMobile;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Government Services'),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 820),
          child: ListView(
            padding: EdgeInsets.all(padding),
            children: [
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: theme.colorScheme.secondaryContainer.withValues(alpha: 0.6),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.wifi_off_rounded,
                      color: theme.colorScheme.onSecondaryContainer,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        'Service guides work offline. An internet connection is only needed when opening official government websites.',
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: theme.colorScheme.onSecondaryContainer,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'Browse official government portals organized by category. Tap copy to open any link safely in your browser.',
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 20),
              ..._groups.map(
                (group) => Padding(
                  padding: const EdgeInsets.only(bottom: 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        group.category,
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w800,
                          color: group.color,
                        ),
                      ),
                      const SizedBox(height: 10),
                      ...group.items.map(
                        (item) => Card(
                          margin: const EdgeInsets.only(bottom: 10),
                          child: ListTile(
                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: 14,
                              vertical: 8,
                            ),
                            leading: Container(
                              width: 44,
                              height: 44,
                              decoration: BoxDecoration(
                                color: group.color.withValues(alpha: 0.14),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Icon(item.icon, color: group.color),
                            ),
                            title: Text(
                              item.name,
                              style: theme.textTheme.titleSmall?.copyWith(
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            subtitle: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const SizedBox(height: 2),
                                Text(item.description),
                                const SizedBox(height: 4),
                                SelectableText(
                                  item.url,
                                  style: theme.textTheme.labelSmall?.copyWith(
                                    color: theme.colorScheme.primary,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                            trailing: IconButton(
                              tooltip: 'Copy official link',
                              icon: const Icon(Icons.copy_rounded),
                              onPressed: () => _copyUrl(context, item.url),
                            ),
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
