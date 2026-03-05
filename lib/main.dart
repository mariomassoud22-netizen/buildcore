import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';

void main() => runApp(const BuildCoreApp());

class BuildCoreApp extends StatelessWidget {
  const BuildCoreApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'BuildCore',
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF0F172A),
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFF2563EB),
          surface: Color(0xFF1E293B),
          background: Color(0xFF0F172A),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: const Color(0xFF1E293B),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide.none,
          ),
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
        ),
      ),
      home: const HomeScreen(),
    );
  }
}

/* ===========================
   HOME
   =========================== */

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text("BuildCore"),
        backgroundColor: Colors.transparent,
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(18, 18, 18, 24),
        children: [
          const SizedBox(height: 6),
          const Text(
            "BuildCore",
            style: TextStyle(fontSize: 30, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 6),
          const Text(
            "Construction Pricing",
            style: TextStyle(color: Colors.white70),
          ),
          const SizedBox(height: 14),

          // Locked tabs (for later)
          _LockedTabsRow(cs: cs),
          const SizedBox(height: 18),

          const Text(
            "Modules",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 10),

          _ModuleCard(
            title: "Aluminum",
            subtitle: "Open",
            icon: Icons.crop_square_rounded,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const BuildCoreWorkspace()),
              );
            },
          ),
          const SizedBox(height: 12),
          const _ModuleCard(
            title: "Wood",
            subtitle: "Coming soon",
            icon: Icons.carpenter_rounded,
            disabled: true,
          ),
          const SizedBox(height: 12),
          const _ModuleCard(
            title: "Tiles",
            subtitle: "Coming soon",
            icon: Icons.grid_view_rounded,
            disabled: true,
          ),
          const SizedBox(height: 12),
          const _ModuleCard(
            title: "Electrical",
            subtitle: "Coming soon",
            icon: Icons.electrical_services_rounded,
            disabled: true,
          ),
          const SizedBox(height: 12),
          const _ModuleCard(
            title: "Steel",
            subtitle: "Coming soon",
            icon: Icons.construction_rounded,
            disabled: true,
          ),
          const SizedBox(height: 12),
          const _ModuleCard(
            title: "Concrete Wall",
            subtitle: "Coming soon",
            icon: Icons.view_quilt_rounded,
            disabled: true,
          ),
        ],
      ),
    );
  }
}

class _LockedTabsRow extends StatelessWidget {
  final ColorScheme cs;
  const _LockedTabsRow({required this.cs});

  Widget _tab(String label) {
    return Expanded(
      child: Opacity(
        opacity: 0.55,
        child: Container(
          height: 44,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: cs.surface,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: Colors.white10),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.lock_rounded, size: 16, color: Colors.white30),
              const SizedBox(width: 6),
              Text(label, style: const TextStyle(color: Colors.white70)),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        _tab("Home"),
        const SizedBox(width: 10),
        _tab("Villas"),
        const SizedBox(width: 10),
        _tab("Construction"),
      ],
    );
  }
}

class _ModuleCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final VoidCallback? onTap;
  final bool disabled;

  const _ModuleCard({
    required this.title,
    required this.subtitle,
    required this.icon,
    this.onTap,
    this.disabled = false,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return Opacity(
      opacity: disabled ? 0.55 : 1,
      child: InkWell(
        onTap: disabled ? null : onTap,
        borderRadius: BorderRadius.circular(18),
        child: Ink(
          decoration: BoxDecoration(
            color: cs.surface,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: Colors.white10),
          ),
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Row(
              children: [
                Icon(icon, color: Colors.white),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(title,
                          style: const TextStyle(
                              fontSize: 17, fontWeight: FontWeight.w700)),
                      const SizedBox(height: 4),
                      Text(subtitle,
                          style: const TextStyle(color: Colors.white70)),
                    ],
                  ),
                ),
                if (disabled)
                  const Icon(Icons.lock_rounded, color: Colors.white24)
                else
                  const Icon(Icons.chevron_right_rounded,
                      color: Colors.white54),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/* ===========================
   WORKSPACE
   =========================== */

class BuildCoreWorkspace extends StatelessWidget {
  const BuildCoreWorkspace({super.key});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Aluminum Quote"),
        backgroundColor: Colors.transparent,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Container(
          decoration: BoxDecoration(
            color: cs.surface,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: Colors.white10),
          ),
          padding: const EdgeInsets.all(16),
          child: const AluminumDetailsPanel(),
        ),
      ),
    );
  }
}

/* ===========================
   ALUMINUM PANEL + PDF
   - Prices (per m²):
     Sidem Single 100
     Sidem Double 125
     GX Double only 250
     FX Double only 380
   - Unit price hidden (internal)
   - Grand total hidden (UI)
   - PDF export:
       Free export => totals Locked
       $1 => unlock totals for this PDF
       $25/month => unlimited (demo)
   =========================== */

class MeasureRow {
  final TextEditingController w = TextEditingController();
  final TextEditingController h = TextEditingController();
  int qty = 1;

  void dispose() {
    w.dispose();
    h.dispose();
  }
}

enum _PricingDecision {
  cancel,
  exportLocked, // free
  unlockOnePdf, // $1
  subscribeUnlimited, // $25/month (demo)
}

class AluminumDetailsPanel extends StatefulWidget {
  const AluminumDetailsPanel({super.key});

  @override
  State<AluminumDetailsPanel> createState() => _AluminumDetailsPanelState();
}

class _AluminumDetailsPanelState extends State<AluminumDetailsPanel> {
  String system = "Sidem 2000";
  String glass = "Single";

  // Client fields (shown)
  final TextEditingController clientNameCtrl = TextEditingController();
  final TextEditingController projectCtrl = TextEditingController();

  // Quote meta
  late final String quoteNo;
  late final String quoteDate;

  // Hidden internal unit price ($/m²)
  double _unitPrice = 100;

  // Demo unlimited (session only for now)
  bool _unlimitedUnlocked = false;

  final List<MeasureRow> rows = [
    MeasureRow(),
    MeasureRow(),
    MeasureRow(),
  ];

  bool _singleAllowed(String sys) => sys == "Sidem 2000";

  double _defaultRateFor(String sys, String gt) {
    if (sys == "Sidem 2000") {
      return gt == "Single" ? 100 : 125;
    }
    if (sys == "GX") return 250; // Double only
    if (sys == "FX") return 380; // Double only
    return 0;
  }

  double _parse(String v) => double.tryParse(v.trim()) ?? 0;

  double _rowArea(MeasureRow r) {
    final w = _parse(r.w.text);
    final h = _parse(r.h.text);
    if (w <= 0 || h <= 0 || r.qty <= 0) return 0;
    return (w / 1000) * (h / 1000) * r.qty;
  }

  double _grandTotalInternal() {
    double area = 0;
    for (final r in rows) {
      area += _rowArea(r);
    }
    return area * _unitPrice;
  }

  double _totalArea() {
    double area = 0;
    for (final r in rows) {
      area += _rowArea(r);
    }
    return area;
  }

  void _syncSystemRules() {
    // GX/FX => Double only
    if (!_singleAllowed(system)) {
      glass = "Double";
    }
    _unitPrice = _defaultRateFor(system, glass);
  }

  void addRow() {
    setState(() {
      rows.add(MeasureRow());
    });
  }

  void removeRow(int i) {
    setState(() {
      rows[i].dispose();
      rows.removeAt(i);
      if (rows.isEmpty) rows.add(MeasureRow());
    });
  }

  void _toast(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
  }

  bool _hasAtLeastOneValidRow() {
    for (final r in rows) {
      if (_parse(r.w.text) > 0 && _parse(r.h.text) > 0 && r.qty > 0) return true;
    }
    return false;
  }

  bool _validateInputs() {
    if (clientNameCtrl.text.trim().isEmpty) {
      _toast("Please enter Client Name");
      return false;
    }
    if (!_hasAtLeastOneValidRow()) {
      _toast("Please fill at least 1 valid measurement row");
      return false;
    }
    return true;
  }

  Future<_PricingDecision> _showPricingPaywall() async {
    if (_unlimitedUnlocked) return _PricingDecision.subscribeUnlimited;

    final res = await showDialog<_PricingDecision>(
      context: context,
      barrierDismissible: true,
      builder: (ctx) {
        return AlertDialog(
          title: const Text("Unlock Pricing"),
          content: const Text(
            "Prices are locked.\n\n"
            "Export a PDF without prices for free, or unlock pricing:\n\n"
            "• \$1 — Unlock prices for this PDF export\n"
            "• \$25/month — Unlimited pricing & unlimited PDF exports",
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx, _PricingDecision.cancel),
              child: const Text("Cancel"),
            ),
            TextButton(
              onPressed: () => Navigator.pop(ctx, _PricingDecision.exportLocked),
              child: const Text("Export Locked (Free)"),
            ),
            TextButton(
              onPressed: () => Navigator.pop(ctx, _PricingDecision.unlockOnePdf),
              child: const Text("Pay \$1"),
            ),
            ElevatedButton(
              onPressed: () =>
                  Navigator.pop(ctx, _PricingDecision.subscribeUnlimited),
              child: const Text("Subscribe \$25/month"),
            ),
          ],
        );
      },
    );

    return res ?? _PricingDecision.cancel;
  }

  Future<void> _exportPdf({required bool showPrices}) async {
    final doc = pw.Document();
    final currency = "USD";
    final fmtMoney = NumberFormat("#,##0.00", "en_US");

    final totalArea = _totalArea();
    final total = _grandTotalInternal();

    final tableData = <List<String>>[];
    for (int i = 0; i < rows.length; i++) {
      final r = rows[i];
      final w = _parse(r.w.text);
      final h = _parse(r.h.text);
      if (w <= 0 || h <= 0 || r.qty <= 0) continue;

      final area = _rowArea(r);
      tableData.add([
        "${i + 1}",
        w.toStringAsFixed(0),
        h.toStringAsFixed(0),
        "${r.qty}",
        area.toStringAsFixed(2),
      ]);
    }

    doc.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.fromLTRB(28, 26, 28, 26),
        build: (context) => [
          // Header
          pw.Row(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
            children: [
              pw.Column(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: [
                  pw.Text(
                    "BuildCore",
                    style: pw.TextStyle(
                      fontSize: 22,
                      fontWeight: pw.FontWeight.bold,
                    ),
                  ),
                  pw.SizedBox(height: 2),
                  pw.Text(
                    "Construction Pricing",
                    style: const pw.TextStyle(fontSize: 11),
                  ),
                ],
              ),
              pw.Column(
                crossAxisAlignment: pw.CrossAxisAlignment.end,
                children: [
                  pw.Text("QUOTE",
                      style: pw.TextStyle(
                          fontSize: 14, fontWeight: pw.FontWeight.bold)),
                  pw.SizedBox(height: 4),
                  pw.Text("Quote No: $quoteNo"),
                  pw.Text("Date: $quoteDate"),
                ],
              ),
            ],
          ),

          pw.SizedBox(height: 16),
          pw.Divider(),

          // Client info
          pw.Row(
            mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
            children: [
              pw.Expanded(
                child: pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                    pw.Text("Client:",
                        style: pw.TextStyle(fontWeight: pw.FontWeight.bold)),
                    pw.Text(clientNameCtrl.text.trim()),
                    if (projectCtrl.text.trim().isNotEmpty) ...[
                      pw.SizedBox(height: 6),
                      pw.Text("Project / Location:",
                          style: pw.TextStyle(fontWeight: pw.FontWeight.bold)),
                      pw.Text(projectCtrl.text.trim()),
                    ],
                  ],
                ),
              ),
              pw.SizedBox(width: 20),
              pw.Expanded(
                child: pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                    pw.Text("Scope:",
                        style: pw.TextStyle(fontWeight: pw.FontWeight.bold)),
                    pw.Text("Aluminum"),
                    pw.SizedBox(height: 6),
                    pw.Text("System:",
                        style: pw.TextStyle(fontWeight: pw.FontWeight.bold)),
                    pw.Text(system),
                    pw.SizedBox(height: 6),
                    pw.Text("Glass:",
                        style: pw.TextStyle(fontWeight: pw.FontWeight.bold)),
                    pw.Text(glass),
                  ],
                ),
              ),
            ],
          ),

          pw.SizedBox(height: 16),

          // Table
          pw.Text("Measurements",
              style: pw.TextStyle(
                  fontSize: 13, fontWeight: pw.FontWeight.bold)),
          pw.SizedBox(height: 8),

          pw.Table.fromTextArray(
            headerStyle: pw.TextStyle(
              fontWeight: pw.FontWeight.bold,
              color: PdfColors.white,
            ),
            headerDecoration: const pw.BoxDecoration(color: PdfColors.black),
            cellAlignment: pw.Alignment.centerLeft,
            headers: const ["#", "Width (mm)", "Height (mm)", "Qty", "Area (m²)"],
            data: tableData,
            border: pw.TableBorder.all(color: PdfColors.grey300),
            cellPadding: const pw.EdgeInsets.symmetric(horizontal: 8, vertical: 6),
            columnWidths: {
              0: const pw.FlexColumnWidth(0.6),
              1: const pw.FlexColumnWidth(1.4),
              2: const pw.FlexColumnWidth(1.4),
              3: const pw.FlexColumnWidth(0.8),
              4: const pw.FlexColumnWidth(1.2),
            },
          ),

          pw.SizedBox(height: 14),
          pw.Divider(),

          // Totals (Locked or shown)
          pw.Row(
            mainAxisAlignment: pw.MainAxisAlignment.end,
            children: [
              pw.Container(
                width: 240,
                padding: const pw.EdgeInsets.all(10),
                decoration: pw.BoxDecoration(
                  border: pw.Border.all(color: PdfColors.grey400),
                  borderRadius: pw.BorderRadius.circular(6),
                ),
                child: pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                    pw.Row(
                      mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                      children: [
                        pw.Text("Total Area:",
                            style:
                                pw.TextStyle(fontWeight: pw.FontWeight.bold)),
                        pw.Text("${totalArea.toStringAsFixed(2)} m²"),
                      ],
                    ),
                    pw.SizedBox(height: 6),
                    pw.Row(
                      mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                      children: [
                        pw.Text("Rate:",
                            style:
                                pw.TextStyle(fontWeight: pw.FontWeight.bold)),
                        pw.Text(showPrices
                            ? "${_unitPrice.toStringAsFixed(0)} $currency/m²"
                            : "Locked"),
                      ],
                    ),
                    pw.SizedBox(height: 8),
                    pw.Divider(),
                    pw.Row(
                      mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                      children: [
                        pw.Text("Grand Total:",
                            style: pw.TextStyle(
                                fontWeight: pw.FontWeight.bold, fontSize: 12)),
                        pw.Text(
                          showPrices
                              ? "${fmtMoney.format(total)} $currency"
                              : "Locked",
                          style: pw.TextStyle(
                              fontWeight: pw.FontWeight.bold, fontSize: 12),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),

          pw.SizedBox(height: 18),

          // Footer note
          pw.Text(
            "Note: This quotation is an estimate based on the provided measurements. Final pricing may vary after site verification.",
            style: const pw.TextStyle(fontSize: 9, color: PdfColors.grey700),
          ),
          pw.SizedBox(height: 10),
          pw.Text(
            "Generated by BuildCore Construction Pricing",
            style: const pw.TextStyle(fontSize: 9, color: PdfColors.grey700),
          ),
        ],
      ),
    );

    final bytes = await doc.save();

    await Printing.sharePdf(
      bytes: bytes,
      filename: "BuildCore_Quote_$quoteNo.pdf",
    );
  }

  Future<void> _onExportPressed() async {
    if (!_validateInputs()) return;

    final decision = await _showPricingPaywall();
    if (decision == _PricingDecision.cancel) return;

    if (decision == _PricingDecision.subscribeUnlimited) {
      setState(() => _unlimitedUnlocked = true); // demo unlock
      await _exportPdf(showPrices: true);
      return;
    }

    if (decision == _PricingDecision.unlockOnePdf) {
      // $1 => show prices for this export only (demo)
      await _exportPdf(showPrices: true);
      return;
    }

    // Free => locked prices
    await _exportPdf(showPrices: false);
  }

  @override
  void initState() {
    super.initState();

    final now = DateTime.now();
    quoteDate = DateFormat("dd MMM yyyy", "en_US").format(now);

    // Quote number format: BC-YYYY-XXXXX (timestamp-based)
    final y = now.year;
    final seq = (now.millisecondsSinceEpoch % 100000).toString().padLeft(5, "0");
    quoteNo = "BC-$y-$seq";

    _syncSystemRules();
  }

  @override
  void dispose() {
    clientNameCtrl.dispose();
    projectCtrl.dispose();
    for (final r in rows) {
      r.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    // keep internal total updated (for pdf)
    _grandTotalInternal();

    return Column(
      children: [
        // Client + meta
        TextField(
          controller: clientNameCtrl,
          decoration: const InputDecoration(
            labelText: "Client Name",
            hintText: "e.g. John Smith",
          ),
        ),
        const SizedBox(height: 10),
        TextField(
          controller: projectCtrl,
          decoration: const InputDecoration(
            labelText: "Project / Location (optional)",
            hintText: "e.g. Beirut - Achrafieh",
          ),
        ),
        const SizedBox(height: 14),

        // System + Glass
        Row(
          children: [
            Expanded(
              child: DropdownButtonFormField<String>(
                value: system,
                decoration: const InputDecoration(labelText: "System"),
                items: const ["Sidem 2000", "GX", "FX"]
                    .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                    .toList(),
                onChanged: (v) {
                  if (v == null) return;
                  setState(() {
                    system = v;
                    _syncSystemRules();
                  });
                },
                dropdownColor: cs.surface,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: DropdownButtonFormField<String>(
                value: _singleAllowed(system) ? glass : "Double",
                decoration: const InputDecoration(labelText: "Glass"),
                items: (_singleAllowed(system)
                        ? const ["Single", "Double"]
                        : const ["Double"])
                    .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                    .toList(),
                onChanged: _singleAllowed(system)
                    ? (v) {
                        if (v == null) return;
                        setState(() {
                          glass = v;
                          _syncSystemRules();
                        });
                      }
                    : null, // disabled for GX/FX
                dropdownColor: cs.surface,
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),

        Expanded(
          child: ListView.builder(
            itemCount: rows.length,
            itemBuilder: (context, i) {
              final r = rows[i];
              return Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: r.w,
                        keyboardType: TextInputType.number,
                        decoration: const InputDecoration(hintText: "W (mm)"),
                        onChanged: (_) => setState(() {}),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: TextField(
                        controller: r.h,
                        keyboardType: TextInputType.number,
                        decoration: const InputDecoration(hintText: "H (mm)"),
                        onChanged: (_) => setState(() {}),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text("${r.qty}",
                        style: const TextStyle(fontWeight: FontWeight.w700)),
                    IconButton(
                      onPressed: () => setState(() => r.qty++),
                      icon: const Icon(Icons.add),
                    ),
                    IconButton(
                      onPressed: () {
                        if (r.qty > 1) setState(() => r.qty--);
                      },
                      icon: const Icon(Icons.remove),
                    ),
                    IconButton(
                      onPressed: () => removeRow(i),
                      icon: const Icon(Icons.delete),
                    ),
                  ],
                ),
              );
            },
          ),
        ),

        const SizedBox(height: 10),

        SizedBox(
          width: double.infinity,
          height: 48,
          child: OutlinedButton(
            onPressed: addRow,
            child: const Text("Add Row",
                style: TextStyle(fontWeight: FontWeight.w800)),
          ),
        ),

        const SizedBox(height: 12),

        // CTA + PDF Export
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: cs.surface,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Colors.white10),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Unlock Pricing",
                style: TextStyle(fontWeight: FontWeight.w900, fontSize: 16),
              ),
              const SizedBox(height: 6),
              const Text(
                "Prices are locked. Export a locked PDF for free, or unlock pricing: \$1 per PDF / \$25 per month unlimited.",
                style: TextStyle(color: Colors.white70),
              ),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                height: 46,
                child: ElevatedButton.icon(
                  onPressed: _onExportPressed,
                  icon: const Icon(Icons.picture_as_pdf_rounded),
                  label: Text(
                    _unlimitedUnlocked ? "Export PDF (Unlimited)" : "Export PDF",
                    style: const TextStyle(fontWeight: FontWeight.w900),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}