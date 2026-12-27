import 'package:flutter/material.dart';

class Doc {
  final String title;
  final String category;
  final String date;
  final IconData icon;
  final bool private;
  const Doc(
    this.title,
    this.category,
    this.date,
    this.icon, {
    this.private = false,
  });
}

class DocumentsScreen extends StatefulWidget {
  const DocumentsScreen({super.key});

  @override
  State<DocumentsScreen> createState() => _DocumentsScreenState();
}

class _DocumentsScreenState extends State<DocumentsScreen> {
  final _cats = ['All', 'Identity', 'Bills', 'Education', 'Private'];
  String _selected = 'All';
  String _query = '';

  final _docs = const [
    Doc(
      'CNIC Front & Back',
      'Identity',
      '12 Jan 2026',
      Icons.badge_rounded,
      private: true,
    ),
    Doc(
      'Passport Copy',
      'Identity',
      '03 Feb 2026',
      Icons.flight_rounded,
      private: true,
    ),
    Doc('Electricity Bill', 'Bills', '10 Mar 2026', Icons.bolt_rounded),
    Doc('Gas Bill', 'Bills', '11 Mar 2026', Icons.local_fire_department),
    Doc('Degree Certificate', 'Education', '20 Dec 2025', Icons.school_rounded),
    Doc(
      'Bank Statement',
      'Identity',
      '01 Apr 2026',
      Icons.account_balance_rounded,
      private: true,
    ),
  ];

  List<Doc> get _filtered => _docs.where((d) {
    final catOk =
        _selected == 'All' ||
        (_selected == 'Private' ? d.private : d.category == _selected);
    final qOk = d.title.toLowerCase().contains(_query.toLowerCase());
    return catOk && qOk;
  }).toList();

  void _open(Doc d) {
    final msg = d.private
        ? '🔒 Private document: fingerprint lock agle step mein lagega'
        : 'Opening ${d.title}';
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;
    final items = _filtered;

    return Scaffold(
      backgroundColor: Colors.transparent,
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {},
        icon: const Icon(Icons.add_rounded),
        label: const Text('Add'),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 100),
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'VaultMind',
                      style: tt.headlineSmall?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Text(
                      'Aap ke documents, mehfooz aur munazzam',
                      style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant),
                    ),
                  ],
                ),
              ),
              CircleAvatar(
                backgroundColor: cs.primary.withValues(alpha: 0.12),
                child: Icon(Icons.person_rounded, color: cs.primary),
              ),
            ],
          ),
          const SizedBox(height: 20),

          // Summary card
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(24),
              gradient: const LinearGradient(
                colors: [Color(0xFF4F46E5), Color(0xFF7C3AED)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Total Documents',
                        style: tt.bodyMedium?.copyWith(color: Colors.white70),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${_docs.length}',
                        style: tt.displaySmall?.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${_docs.where((d) => d.private).length} private • fingerprint ready',
                        style: tt.bodySmall?.copyWith(color: Colors.white70),
                      ),
                    ],
                  ),
                ),
                const Icon(
                  Icons.shield_rounded,
                  size: 64,
                  color: Colors.white24,
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),

          // Search
          TextField(
            onChanged: (v) => setState(() => _query = v),
            decoration: const InputDecoration(
              hintText: 'Documents search karen...',
              prefixIcon: Icon(Icons.search_rounded),
            ),
          ),
          const SizedBox(height: 16),

          // Category chips
          SizedBox(
            height: 40,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: _cats.length,
              separatorBuilder: (_, __) => const SizedBox(width: 8),
              itemBuilder: (_, i) {
                final c = _cats[i];
                return ChoiceChip(
                  label: Text(c),
                  selected: _selected == c,
                  showCheckmark: false,
                  onSelected: (_) => setState(() => _selected = c),
                );
              },
            ),
          ),
          const SizedBox(height: 16),

          if (items.isEmpty)
            Padding(
              padding: const EdgeInsets.only(top: 40),
              child: Center(
                child: Text(
                  'Koi document nahi mila',
                  style: tt.bodyMedium?.copyWith(color: cs.onSurfaceVariant),
                ),
              ),
            ),

          ...items.map(
            (d) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Material(
                color: Theme.of(context).cardColor,
                borderRadius: BorderRadius.circular(18),
                child: InkWell(
                  borderRadius: BorderRadius.circular(18),
                  onTap: () => _open(d),
                  child: Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(
                        color: cs.outlineVariant.withValues(alpha: 0.5),
                      ),
                    ),
                    child: Row(
                      children: [
                        Container(
                          height: 48,
                          width: 48,
                          decoration: BoxDecoration(
                            color: cs.primary.withValues(alpha: 0.12),
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: Icon(d.icon, color: cs.primary),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                d.title,
                                style: tt.titleSmall?.copyWith(
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                '${d.category} • ${d.date}',
                                style: tt.bodySmall?.copyWith(
                                  color: cs.onSurfaceVariant,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Icon(
                          d.private
                              ? Icons.lock_rounded
                              : Icons.chevron_right_rounded,
                          color: d.private
                              ? Colors.orange
                              : cs.onSurfaceVariant,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
