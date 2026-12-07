import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'package:url_launcher/url_launcher.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const WesyndApp());
}

const _navy = Color(0xFF203432);
const _blue = Color(0xFF34766B);
const _green = Color(0xFF198264);
const _muted = Color(0xFF667570);
const _canvas = Color(0xFF0A1245);
const _buttonColor = Color(0xFFFFC857);
const _onBackgroundMuted = Color(0xFFBBC5E2);
const _collectionSurface = Color(0xFF151F5A);

class WesyndApp extends StatelessWidget {
  const WesyndApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Wesynd — Syndic',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'Lora',
        scaffoldBackgroundColor: _canvas,
        colorScheme: ColorScheme.fromSeed(
          seedColor: _blue,
          primary: _blue,
          surface: Colors.white,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: _canvas,
          foregroundColor: Colors.white,
          elevation: 0,
          centerTitle: false,
        ),
        filledButtonTheme: FilledButtonThemeData(
          style: FilledButton.styleFrom(
            backgroundColor: _buttonColor,
            foregroundColor: _canvas,
            minimumSize: const Size(64, 48),
          ),
        ),
        textButtonTheme: TextButtonThemeData(
          style: TextButton.styleFrom(foregroundColor: _blue),
        ),
        floatingActionButtonTheme: const FloatingActionButtonThemeData(
          backgroundColor: _buttonColor,
          foregroundColor: _canvas,
        ),
        navigationBarTheme: NavigationBarThemeData(
          backgroundColor: _canvas,
          indicatorColor: _buttonColor,
          iconTheme: WidgetStateProperty.resolveWith<IconThemeData?>((states) {
            return IconThemeData(
              color: states.contains(WidgetState.selected)
                  ? _canvas
                  : _onBackgroundMuted,
            );
          }),
          labelTextStyle: WidgetStateProperty.resolveWith<TextStyle?>((states) {
            return TextStyle(
              color: states.contains(WidgetState.selected)
                  ? _buttonColor
                  : _onBackgroundMuted,
              fontFamily: 'Lora',
              fontSize: 11,
              fontWeight: FontWeight.w600,
            );
          }),
        ),
        cardTheme: CardThemeData(
          color: const Color(0xFFFFFEFC),
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
            side: const BorderSide(color: Color(0xFFE9EDE5)),
          ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,
          hintStyle: const TextStyle(color: _muted),
          labelStyle: const TextStyle(color: _navy),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide.none,
          ),
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 15,
          ),
        ),
      ),
      home: const SyndicHomePage(),
    );
  }
}

enum _PaymentStatus { none, confirmed }

class _Resident {
  const _Resident({
    required this.number,
    required this.name,
    required this.phone,
    this.status = _PaymentStatus.none,
  });

  final String number;
  final String name;
  final String phone;
  final _PaymentStatus status;

  _Resident copyWith({_PaymentStatus? status}) => _Resident(
    number: number,
    name: name,
    phone: phone,
    status: status ?? this.status,
  );
}

class _Expense {
  const _Expense({
    required this.title,
    required this.category,
    required this.amount,
    required this.date,
    this.isCustom = false,
  });

  final String title;
  final String category;
  final double amount;
  final DateTime date;
  final bool isCustom;
}

class _Payment {
  const _Payment({
    required this.residentNumber,
    required this.amount,
    required this.date,
    required this.status,
  });

  final String residentNumber;
  final double amount;
  final DateTime date;
  final _PaymentStatus status;
}

class SyndicHomePage extends StatefulWidget {
  const SyndicHomePage({super.key});

  @override
  State<SyndicHomePage> createState() => _SyndicHomePageState();
}

class _SyndicHomePageState extends State<SyndicHomePage> {
  int _tabIndex = 0;
  String _search = '';

  final List<_Resident> _residents = [
    const _Resident(
      number: '01',
      name: 'Soufiane Tahir',
      phone: '07 77 76 89 04',
      status: _PaymentStatus.confirmed,
    ),
    const _Resident(
      number: '02',
      name: 'Abou Baker Tahir',
      phone: '06 12 68 54 18',
      status: _PaymentStatus.confirmed,
    ),
    const _Resident(
      number: '03',
      name: 'Othmane Tahir',
      phone: '06 61 48 18 83',
      status: _PaymentStatus.confirmed,
    ),
    const _Resident(
      number: '04',
      name: 'Khadija Berrada',
      phone: '06 12 34 56 04',
    ),
    const _Resident(number: '05', name: 'Omar Tazi', phone: '06 12 34 56 05'),
    const _Resident(
      number: '06',
      name: 'Lina Chraibi',
      phone: '06 12 34 56 06',
    ),
    const _Resident(number: '07', name: 'Amine Fassi', phone: '06 12 34 56 07'),
    const _Resident(
      number: '08',
      name: 'Nadia El Idrissi',
      phone: '06 12 34 56 08',
      status: _PaymentStatus.confirmed,
    ),
    const _Resident(
      number: '09',
      name: 'Rachid Mansouri',
      phone: '06 12 34 56 09',
      status: _PaymentStatus.confirmed,
    ),
  ];

  final List<_Expense> _expenses = [
    _Expense(
      title: 'Eau des parties communes',
      category: 'Eau',
      amount: 1250,
      date: DateTime(2026, 11, 3),
    ),
    _Expense(
      title: 'Électricité & ascenseur',
      category: 'Électricité',
      amount: 2180,
      date: DateTime(2026, 11, 8),
    ),
    _Expense(
      title: 'Entretien de la résidence',
      category: 'Nettoyage',
      amount: 2400,
      date: DateTime(2026, 11, 12),
    ),
    _Expense(
      title: 'Produits d’entretien',
      category: 'Fournitures',
      amount: 640,
      date: DateTime(2026, 11, 16),
    ),
  ];

  final List<_Payment> _payments = [
    _Payment(
      residentNumber: '08',
      amount: 2450,
      date: DateTime(2026, 11, 24),
      status: _PaymentStatus.confirmed,
    ),
    _Payment(
      residentNumber: '09',
      amount: 2300,
      date: DateTime(2026, 11, 23),
      status: _PaymentStatus.confirmed,
    ),
    _Payment(
      residentNumber: '03',
      amount: 2450,
      date: DateTime(2026, 11, 22),
      status: _PaymentStatus.confirmed,
    ),
    _Payment(
      residentNumber: '02',
      amount: 2450,
      date: DateTime(2026, 11, 20),
      status: _PaymentStatus.confirmed,
    ),
    _Payment(
      residentNumber: '01',
      amount: 2450,
      date: DateTime(2026, 11, 19),
      status: _PaymentStatus.confirmed,
    ),
  ];

  String get _month => _frenchMonth(DateTime.now().month);
  int get _upToDateCount => _residents
      .where((resident) => resident.status == _PaymentStatus.confirmed)
      .length;
  int get _unpaidCount => _residents.length - _upToDateCount;
  double get _expenseTotal =>
      _expenses.fold(0, (total, expense) => total + expense.amount);
  double get _collectedTotal => _payments
      .where((payment) => payment.status == _PaymentStatus.confirmed)
      .fold(0, (total, payment) => total + payment.amount);

  @override
  Widget build(BuildContext context) {
    final pages = [
      _dashboard(),
      _residentPage(),
      _expensePage(),
      _historyPage(),
    ];
    const labels = ['Accueil', 'Résidents', 'Charges', 'Suivi'];
    const icons = [
      Icons.grid_view_rounded,
      Icons.people_alt_outlined,
      Icons.receipt_long_outlined,
      Icons.history_rounded,
    ];

    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: _blue,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(
                Icons.apartment_rounded,
                color: Colors.white,
                size: 21,
              ),
            ),
            const SizedBox(width: 10),
            const Text(
              'wesynd',
              style: TextStyle(
                fontWeight: FontWeight.w800,
                letterSpacing: -0.5,
              ),
            ),
          ],
        ),
      ),
      body: SafeArea(
        top: false,
        child: IndexedStack(index: _tabIndex, children: pages),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _tabIndex,
        onDestinationSelected: (index) => setState(() => _tabIndex = index),
        backgroundColor: _canvas,
        indicatorColor: _buttonColor,
        destinations: [
          for (var i = 0; i < labels.length; i++)
            NavigationDestination(icon: Icon(icons[i]), label: labels[i]),
        ],
      ),
      floatingActionButton: _tabIndex == 0
          ? null
          : FloatingActionButton.extended(
              onPressed: _showQuickActions,
              backgroundColor: _buttonColor,
              foregroundColor: _canvas,
              icon: const Icon(Icons.add_rounded),
              label: const Text('Actions'),
            ),
    );
  }

  Widget _dashboard() {
    return _page(
      children: [
        _intro(
          eyebrow: 'LOTISSEMENT LOUBNA',
          title: '${_timeGreeting()} 👋',
          subtitle: _unpaidCount == 0
              ? 'Tous les appartements sont à jour. Merci !'
              : 'Il reste $_unpaidCount ${_unpaidCount == 1 ? 'appartement' : 'appartements'} à régulariser.',
        ),
        _quickActions(),
        const SizedBox(height: 24),
        _sectionTitle('Votre résidence', trailing: _month),
        Row(
          children: [
            Expanded(
              child: _statCard(
                icon: Icons.apartment_rounded,
                label: 'Appartements',
                value: '${_residents.length}',
                detail: 'lots au total',
                tint: const Color(0xFFE9EEFF),
                iconColor: _blue,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _statCard(
                icon: Icons.check_circle_outline_rounded,
                label: 'À régulariser',
                value: '$_unpaidCount',
                detail: 'appartements restants',
                tint: const Color(0xFFFFF1DF),
                iconColor: const Color(0xFFB96831),
              ),
            ),
          ],
        ),
        const SizedBox(height: 14),
        _collectionCard(),
        const SizedBox(height: 26),
        _sectionTitle(
          'Derniers paiements',
          trailing: '${_payments.length} reçus',
        ),
        _recentPaymentsCard(),
        const SizedBox(height: 26),
        _sectionTitle('Charges du mois', trailing: _money(_expenseTotal)),
        _expensePreview(),
        const SizedBox(height: 18),
        _transparencyNote(),
      ],
    );
  }

  Widget _residentPage() {
    final query = _search.trim().toLowerCase();
    final residents = _residents.where((resident) {
      return resident.name.toLowerCase().contains(query) ||
          resident.number.contains(query);
    }).toList();
    return _page(
      children: [
        _intro(
          eyebrow: 'GESTION DE LA RÉSIDENCE',
          title: 'Les résidents',
          subtitle:
              '${_residents.length} appartements · $_upToDateCount paiements confirmés',
        ),
        TextField(
          onChanged: (value) => setState(() => _search = value),
          decoration: const InputDecoration(
            hintText: 'Chercher un nom ou un numéro de lot',
            prefixIcon: Icon(Icons.search_rounded),
          ),
        ),
        const SizedBox(height: 16),
        for (final resident in residents) ...[
          _residentTile(resident),
          const SizedBox(height: 10),
        ],
        if (residents.isEmpty)
          const _EmptyState(
            icon: Icons.person_search_outlined,
            title: 'Aucun résident trouvé',
            message: 'Essayez un autre nom ou numéro d’appartement.',
          ),
        const SizedBox(height: 76),
      ],
    );
  }

  Widget _expensePage() {
    return _page(
      children: [
        _intro(
          eyebrow: 'TRANSPARENCE DES COMPTES',
          title: 'Charges de la résidence',
          subtitle: 'Les dépenses enregistrées pour le mois de $_month.',
        ),
        _totalBanner(
          label: 'Total des dépenses',
          amount: _expenseTotal,
          icon: Icons.account_balance_wallet_outlined,
          color: _blue,
        ),
        const SizedBox(height: 22),
        _sectionTitle(
          'Détail des dépenses',
          trailing: '${_expenses.length} postes',
        ),
        for (final expense in _expenses) ...[
          _expenseTile(expense),
          const SizedBox(height: 10),
        ],
        const SizedBox(height: 90),
      ],
    );
  }

  Widget _historyPage() {
    return _page(
      children: [
        _intro(
          eyebrow: 'SUIVI DES ENCAISSEMENTS',
          title: 'Paiements',
          subtitle: 'Déclarations et confirmations pour $_month.',
        ),
        _totalBanner(
          label: 'Montant confirmé',
          amount: _collectedTotal,
          icon: Icons.payments_outlined,
          color: _green,
        ),
        const SizedBox(height: 22),
        _sectionTitle(
          'Historique récent',
          trailing: '${_payments.length} opérations',
        ),
        if (_payments.isEmpty)
          const _EmptyState(
            icon: Icons.receipt_long_outlined,
            title: 'Aucun paiement',
            message: 'Les paiements enregistrés apparaîtront ici.',
          ),
        for (final payment in _payments) ...[
          _paymentTile(payment),
          const SizedBox(height: 10),
        ],
        const SizedBox(height: 90),
      ],
    );
  }

  Widget _page({required List<Widget> children}) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
      children: children,
    );
  }

  Widget _quickActions() {
    return Row(
      children: [
        Expanded(
          child: FilledButton.icon(
            onPressed: _showResidentPicker,
            icon: const Icon(Icons.payments_outlined),
            label: const Text('Saisir un paiement'),
            style: FilledButton.styleFrom(
              backgroundColor: _buttonColor,
              foregroundColor: _canvas,
              minimumSize: const Size(0, 52),
              padding: const EdgeInsets.symmetric(horizontal: 10),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
            ),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: OutlinedButton.icon(
            onPressed: _showExpenseDialog,
            icon: const Icon(Icons.add_rounded),
            label: const Text('Ajouter une charge'),
            style: OutlinedButton.styleFrom(
              foregroundColor: _buttonColor,
              minimumSize: const Size(0, 52),
              padding: const EdgeInsets.symmetric(horizontal: 10),
              side: const BorderSide(color: _buttonColor),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _intro({
    required String eyebrow,
    required String title,
    required String subtitle,
  }) {
    return Padding(
      padding: const EdgeInsets.only(top: 8, bottom: 23),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            eyebrow.toUpperCase(),
            style: const TextStyle(
              color: _buttonColor,
              fontSize: 11,
              fontWeight: FontWeight.w800,
              letterSpacing: 1.15,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            title,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 27,
              fontWeight: FontWeight.w800,
              letterSpacing: -0.6,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            subtitle,
            style: const TextStyle(
              color: _onBackgroundMuted,
              fontSize: 14,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }

  Widget _sectionTitle(String title, {String? trailing}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Expanded(
            child: Text(
              title,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
          if (trailing != null)
            Text(
              trailing,
              style: const TextStyle(
                color: _onBackgroundMuted,
                fontSize: 11,
                fontWeight: FontWeight.w600,
              ),
            ),
        ],
      ),
    );
  }

  Widget _statCard({
    required IconData icon,
    required String label,
    required String value,
    required String detail,
    required Color tint,
    required Color iconColor,
  }) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: tint,
                borderRadius: BorderRadius.circular(11),
              ),
              child: Icon(icon, size: 18, color: iconColor),
            ),
            const SizedBox(height: 13),
            Text(label, style: const TextStyle(color: _muted, fontSize: 11)),
            const SizedBox(height: 4),
            FittedBox(
              fit: BoxFit.scaleDown,
              alignment: Alignment.centerLeft,
              child: Text(
                value,
                style: const TextStyle(
                  color: _navy,
                  fontSize: 23,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
            const SizedBox(height: 2),
            Text(detail, style: const TextStyle(color: _muted, fontSize: 10)),
          ],
        ),
      ),
    );
  }

  Widget _collectionCard() {
    final percent = _residents.isEmpty
        ? 0.0
        : _upToDateCount / _residents.length;
    return Card(
      color: _collectionSurface,
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Expanded(
                  child: Text(
                    'Encaissements confirmés',
                    style: TextStyle(color: Colors.white70, fontSize: 12),
                  ),
                ),
                const Icon(
                  Icons.trending_up_rounded,
                  color: Color(0xFF7ED7BA),
                  size: 20,
                ),
              ],
            ),
            const SizedBox(height: 7),
            Text(
              _money(_collectedTotal),
              style: const TextStyle(
                color: Colors.white,
                fontSize: 27,
                fontWeight: FontWeight.w800,
                letterSpacing: -0.5,
              ),
            ),
            const SizedBox(height: 15),
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: LinearProgressIndicator(
                value: percent,
                minHeight: 6,
                backgroundColor: Colors.white24,
                valueColor: const AlwaysStoppedAnimation(Color(0xFF7ED7BA)),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              '${(percent * 100).round()} % des appartements à jour',
              style: const TextStyle(color: Colors.white70, fontSize: 11),
            ),
          ],
        ),
      ),
    );
  }

  Widget _recentPaymentsCard() {
    final recent = _payments.take(3).toList();
    if (recent.isEmpty) {
      return const _EmptyState(
        icon: Icons.receipt_long_outlined,
        title: 'Aucun paiement',
        message: 'Les paiements confirmés apparaîtront ici.',
      );
    }
    return Card(
      child: Column(
        children: [
          for (var i = 0; i < recent.length; i++) ...[
            _paymentTile(recent[i], compact: true),
            if (i < recent.length - 1)
              const Divider(height: 1, indent: 64, endIndent: 16),
          ],
        ],
      ),
    );
  }

  Widget _residentTile(_Resident resident) {
    final status = _statusDetails(resident.status);
    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
        child: Row(
          children: [
            _avatar(resident.name),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    resident.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: _navy,
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Appt ${resident.number} · ${resident.phone}',
                    style: const TextStyle(color: _muted, fontSize: 11),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    status.label == 'Confirmé' ? 'À jour' : 'À payer',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: status.color,
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 6),
            Tooltip(
              message: 'Enregistrer un paiement',
              child: FilledButton.tonalIcon(
                onPressed: () => _showPaymentDialog(resident),
                icon: const Icon(Icons.add_rounded, size: 17),
                label: const Text('Paiement'),
                style: FilledButton.styleFrom(
                  foregroundColor: _blue,
                  minimumSize: const Size(0, 42),
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(13),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _expensePreview() {
    final expenses = _expenses.reversed.take(3).toList();
    return Card(
      child: Column(
        children: [
          for (var i = 0; i < expenses.length; i++) ...[
            _expenseTile(expenses[i], compact: true),
            if (i < expenses.length - 1)
              const Divider(height: 1, indent: 62, endIndent: 16),
          ],
        ],
      ),
    );
  }

  Widget _expenseTile(_Expense expense, {bool compact = false}) {
    final icon = _expenseIcon(expense.category);
    return Card(
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: compact ? 14 : 16,
          vertical: compact ? 11 : 14,
        ),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: const Color(0xFFF0F3FA),
                borderRadius: BorderRadius.circular(13),
              ),
              child: Icon(icon, color: _blue, size: 19),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    expense.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: _navy,
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${expense.category} · ${_formatDate(expense.date)}',
                    style: const TextStyle(color: _muted, fontSize: 10),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            Text(
              _money(expense.amount),
              style: const TextStyle(
                color: _navy,
                fontSize: 12,
                fontWeight: FontWeight.w800,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _paymentTile(_Payment payment, {bool compact = false}) {
    final resident = _residentByNumber(payment.residentNumber);
    final status = _statusDetails(payment.status);
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: compact ? 14 : 16,
        vertical: compact ? 12 : 14,
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: status.background,
              borderRadius: BorderRadius.circular(13),
            ),
            child: Icon(status.icon, color: status.color, size: 19),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Appt ${payment.residentNumber} · ${resident.name}',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: _navy,
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 5),
                Row(
                  children: [
                    Text(
                      _formatDate(payment.date),
                      style: const TextStyle(color: _muted, fontSize: 10),
                    ),
                    const SizedBox(width: 7),
                    _StatusChip(label: status.label, color: status.color),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Text(
            _money(payment.amount),
            style: const TextStyle(
              color: _navy,
              fontSize: 12,
              fontWeight: FontWeight.w800,
            ),
          ),
          if (compact)
            IconButton.filledTonal(
              tooltip: 'Envoyer le reçu sur WhatsApp',
              onPressed: () => _showWhatsAppReceipt(resident, payment),
              icon: const Icon(Icons.chat_rounded, color: _green, size: 18),
              style: IconButton.styleFrom(
                minimumSize: const Size(44, 44),
                backgroundColor: const Color(0xFFE6F1EC),
              ),
            )
          else
            Tooltip(
              message: 'Envoyer le reçu sur WhatsApp',
              child: OutlinedButton.icon(
                onPressed: () => _showWhatsAppReceipt(resident, payment),
                icon: const Icon(Icons.chat_rounded, size: 16),
                label: const Text('WhatsApp'),
                style: OutlinedButton.styleFrom(
                  foregroundColor: _green,
                  minimumSize: const Size(0, 44),
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  side: const BorderSide(color: Color(0xFFD8E5DC)),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _totalBanner({
    required String label,
    required double amount,
    required IconData icon,
    required Color color,
  }) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(17),
        child: Row(
          children: [
            Container(
              width: 46,
              height: 46,
              decoration: BoxDecoration(
                color: const Color(0xFFE9EEFF),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(icon, color: color),
            ),
            const SizedBox(width: 13),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: const TextStyle(color: _muted, fontSize: 11),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    _money(amount),
                    style: const TextStyle(
                      color: _navy,
                      fontSize: 20,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ],
              ),
            ),
            Text(_month, style: const TextStyle(color: _muted, fontSize: 10)),
          ],
        ),
      ),
    );
  }

  Widget _transparencyNote() {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFFEAF5F2),
        borderRadius: BorderRadius.circular(16),
      ),
      child: const Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.verified_user_outlined, color: _green, size: 18),
          SizedBox(width: 10),
          Expanded(
            child: Text(
              'Chaque dépense et chaque confirmation sont suivies pour faciliter la transparence entre copropriétaires.',
              style: TextStyle(color: _navy, fontSize: 11, height: 1.5),
            ),
          ),
        ],
      ),
    );
  }

  Widget _avatar(String name) {
    final initials = name
        .split(' ')
        .take(2)
        .map((part) => part.isNotEmpty ? part[0] : '')
        .join()
        .toUpperCase();
    return CircleAvatar(
      radius: 21,
      backgroundColor: const Color(0xFFE9EEFF),
      child: Text(
        initials,
        style: const TextStyle(
          color: _blue,
          fontSize: 11,
          fontWeight: FontWeight.w800,
        ),
      ),
    );
  }

  void _showQuickActions() {
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      backgroundColor: Colors.white,
      builder: (context) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Que souhaitez-vous faire ?',
                style: TextStyle(
                  color: _navy,
                  fontSize: 20,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 15),
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const CircleAvatar(
                  backgroundColor: Color(0xFFE9EEFF),
                  child: Icon(Icons.payments_outlined, color: _blue),
                ),
                title: const Text('Saisir un paiement'),
                subtitle: const Text('Choisir un appartement et le montant'),
                onTap: () {
                  Navigator.pop(context);
                  _showResidentPicker();
                },
              ),
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const CircleAvatar(
                  backgroundColor: Color(0xFFE3F5EF),
                  child: Icon(Icons.add_business_outlined, color: _green),
                ),
                title: const Text('Ajouter une charge'),
                subtitle: const Text('Enregistrer une dépense de la résidence'),
                onTap: () {
                  Navigator.pop(context);
                  _showExpenseDialog();
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showResidentPicker() {
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      backgroundColor: Colors.white,
      builder: (context) => SafeArea(
        child: ListView(
          shrinkWrap: true,
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 18),
          children: [
            const Padding(
              padding: EdgeInsets.fromLTRB(4, 4, 4, 12),
              child: Text(
                'Choisir un appartement',
                style: TextStyle(
                  color: _navy,
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
            for (final resident in _residents)
              ListTile(
                leading: _avatar(resident.name),
                title: Text(resident.name),
                subtitle: Text('Appartement ${resident.number}'),
                trailing: const Icon(Icons.chevron_right_rounded),
                onTap: () {
                  Navigator.pop(context);
                  _showPaymentDialog(resident);
                },
              ),
          ],
        ),
      ),
    );
  }

  Future<void> _showPaymentDialog(_Resident resident) async {
    var amountText = '';
    final amount = await showDialog<double>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text('Paiement · appartement ${resident.number}'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              resident.name,
              style: const TextStyle(color: _muted, fontSize: 13),
            ),
            const SizedBox(height: 16),
            TextField(
              autofocus: true,
              onChanged: (value) => amountText = value,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              decoration: const InputDecoration(
                labelText: 'Montant reçu',
                suffixText: 'DH',
              ),
            ),
            const SizedBox(height: 10),
            Text(
              'Période : $_month ${DateTime.now().year}',
              style: const TextStyle(color: _muted, fontSize: 11),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Annuler'),
          ),
          FilledButton(
            onPressed: () {
              final parsed = double.tryParse(
                amountText.trim().replaceAll(',', '.'),
              );
              if (parsed == null || parsed <= 0) {
                ScaffoldMessenger.of(dialogContext).showSnackBar(
                  const SnackBar(content: Text('Saisissez un montant valide.')),
                );
                return;
              }
              Navigator.pop(dialogContext, parsed);
            },
            child: const Text('Confirmer le paiement'),
          ),
        ],
      ),
    );
    if (amount == null || !mounted) return;
    final payment = _Payment(
      residentNumber: resident.number,
      amount: amount,
      date: DateTime.now(),
      status: _PaymentStatus.confirmed,
    );
    setState(() {
      _payments.insert(0, payment);
      _updateResidentStatus(resident.number, _PaymentStatus.confirmed);
    });
    await _showWhatsAppReceipt(resident, payment);
  }

  Future<void> _showWhatsAppReceipt(
    _Resident resident,
    _Payment payment,
  ) async {
    final message = _receiptMessage(resident, payment);
    await showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Reçu prêt pour WhatsApp'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Destinataire : ${resident.name} · ${resident.phone}',
                style: const TextStyle(
                  color: _muted,
                  fontSize: 12,
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 12),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xFFF5F7FB),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: SelectableText(
                  message,
                  style: const TextStyle(
                    color: _navy,
                    fontSize: 12,
                    height: 1.5,
                  ),
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                'Le message n’est pas envoyé automatiquement. Vérifiez le reçu, puis appuyez sur « Envoyer » dans WhatsApp.',
                style: TextStyle(color: _muted, fontSize: 11, height: 1.45),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Fermer'),
          ),
          FilledButton.icon(
            onPressed: () async {
              Navigator.pop(dialogContext);
              await _launchWhatsAppReceipt(resident, message);
            },
            icon: const Icon(Icons.chat_rounded),
            label: const Text('Ouvrir WhatsApp'),
            style: FilledButton.styleFrom(backgroundColor: _green),
          ),
        ],
      ),
    );
  }

  String _receiptMessage(_Resident resident, _Payment payment) {
    return 'LOTISSEMENT LOUBNA\n'
        'REÇU DE PAIEMENT CONFIRMÉ\n\n'
        'Bonjour ${resident.name},\n'
        'Le syndic confirme la réception de votre paiement.\n\n'
        'Appartement : ${resident.number}\n'
        'Montant : ${_money(payment.amount)}\n'
        'Période : $_month ${payment.date.year}\n'
        'Date de confirmation : ${_formatDate(payment.date)} ${payment.date.year}\n\n'
        'Merci.';
  }

  Future<void> _launchWhatsAppReceipt(
    _Resident resident,
    String message,
  ) async {
    final phone = _moroccanWhatsAppPhone(resident.phone);
    if (phone == null) {
      _showMessage('Le numéro WhatsApp du résident est invalide.');
      return;
    }

    final uri = Uri.https('wa.me', '/$phone', {'text': message});
    final launched = await launchUrl(uri, mode: LaunchMode.externalApplication);
    if (!launched && mounted) {
      _showMessage('Impossible d’ouvrir WhatsApp sur cet appareil.');
    }
  }

  String? _moroccanWhatsAppPhone(String phone) {
    final digits = phone.replaceAll(RegExp(r'\D'), '');
    if (digits.length == 10 && digits.startsWith('0')) {
      return '212${digits.substring(1)}';
    }
    if (digits.length == 12 && digits.startsWith('212')) {
      return digits;
    }
    return null;
  }

  Future<void> _showExpenseDialog() async {
    var titleText = '';
    var amountText = '';
    final result = await showDialog<(String, double)>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Ajouter une dépense'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              autofocus: true,
              onChanged: (value) => titleText = value,
              textCapitalization: TextCapitalization.sentences,
              decoration: const InputDecoration(labelText: 'Libellé'),
            ),
            const SizedBox(height: 12),
            TextField(
              onChanged: (value) => amountText = value,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              decoration: const InputDecoration(
                labelText: 'Montant',
                suffixText: 'DH',
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Annuler'),
          ),
          FilledButton(
            onPressed: () {
              final parsed = double.tryParse(
                amountText.trim().replaceAll(',', '.'),
              );
              if (titleText.trim().isEmpty || parsed == null || parsed <= 0) {
                ScaffoldMessenger.of(dialogContext).showSnackBar(
                  const SnackBar(
                    content: Text('Saisissez un libellé et un montant valide.'),
                  ),
                );
                return;
              }
              Navigator.pop(dialogContext, (titleText.trim(), parsed));
            },
            child: const Text('Ajouter'),
          ),
        ],
      ),
    );
    if (result == null || !mounted) return;
    final (title, amount) = result;
    setState(() {
      _expenses.add(
        _Expense(
          title: title,
          category: 'Besoin ponctuel',
          amount: amount,
          date: DateTime.now(),
          isCustom: true,
        ),
      );
    });
    _showMessage('Dépense ajoutée aux charges de la résidence.');
  }

  void _updateResidentStatus(String number, _PaymentStatus status) {
    final index = _residents.indexWhere(
      (resident) => resident.number == number,
    );
    if (index >= 0) {
      _residents[index] = _residents[index].copyWith(status: status);
    }
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  _Resident _residentByNumber(String number) =>
      _residents.firstWhere((resident) => resident.number == number);
}

class _StatusChip extends StatelessWidget {
  const _StatusChip({required this.label, required this.color});

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: color,
          fontSize: 9,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState({
    required this.icon,
    required this.title,
    required this.message,
  });

  final IconData icon;
  final String title;
  final String message;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Row(
          children: [
            Icon(icon, color: _muted, size: 25),
            const SizedBox(width: 13),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      color: _navy,
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    message,
                    style: const TextStyle(color: _muted, fontSize: 11),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StatusDetails {
  const _StatusDetails({
    required this.label,
    required this.color,
    required this.background,
    required this.icon,
  });

  final String label;
  final Color color;
  final Color background;
  final IconData icon;
}

_StatusDetails _statusDetails(_PaymentStatus status) {
  switch (status) {
    case _PaymentStatus.none:
      return const _StatusDetails(
        label: 'Non réglé',
        color: Color(0xFF718096),
        background: Color(0xFFF0F3F8),
        icon: Icons.schedule_rounded,
      );
    case _PaymentStatus.confirmed:
      return const _StatusDetails(
        label: 'Confirmé',
        color: _green,
        background: Color(0xFFE3F5EF),
        icon: Icons.check_circle_outline_rounded,
      );
  }
}

IconData _expenseIcon(String category) {
  switch (category) {
    case 'Eau':
      return Icons.water_drop_outlined;
    case 'Électricité':
      return Icons.bolt_rounded;
    case 'Nettoyage':
      return Icons.cleaning_services_outlined;
    case 'Fournitures':
      return Icons.inventory_2_outlined;
    default:
      return Icons.construction_outlined;
  }
}

String _money(double amount) {
  final formatted = amount == amount.roundToDouble()
      ? amount.toStringAsFixed(0)
      : amount.toStringAsFixed(2);
  return '$formatted DH';
}

String _frenchMonth(int month) => const [
  'Janvier',
  'Février',
  'Mars',
  'Avril',
  'Mai',
  'Juin',
  'Juillet',
  'Août',
  'Septembre',
  'Octobre',
  'Novembre',
  'Décembre',
][month - 1];

String _timeGreeting() {
  final hour = DateTime.now().hour;
  if (hour < 12) return 'Bonjour';
  if (hour < 18) return 'Bon après-midi';
  return 'Bonsoir';
}

String _formatDate(DateTime date) =>
    '${date.day.toString().padLeft(2, '0')} ${_frenchMonth(date.month)}';
