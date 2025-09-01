import 'package:flutter/material.dart';
import 'package:multi_counter/models/counter_item.dart';
import 'package:multi_counter/widgets/counter_widget.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';

class CounterPage extends StatefulWidget {
  const CounterPage({super.key});

  @override
  State<CounterPage> createState() => _CounterPageState();
}

class _CounterPageState extends State<CounterPage> {
  final TextEditingController mainTitleController = TextEditingController();
  final TextEditingController columnTitleController = TextEditingController();
  List<CounterItem> counters = [CounterItem()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: SizedBox(
            width: 700,
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: TextField(
                        controller: mainTitleController,
                        decoration: const InputDecoration(
                          hintText: 'Título geral',
                          border: InputBorder.none,
                        ),
                        style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                      ),
                    ),
                    IconButton(
                      onPressed: generatePdf,
                      icon: const Icon(Icons.picture_as_pdf),
                      tooltip: 'Gerar PDF',
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Expanded(
                  child: ReorderableListView(
                    proxyDecorator: (child, index, animation) =>
                        Material(color: Colors.transparent, child: child),
                    onReorder: (oldIndex, newIndex) {
                      setState(() {
                        if (newIndex > oldIndex) newIndex -= 1;
                        final item = counters.removeAt(oldIndex);
                        counters.insert(newIndex, item);
                      });
                    },
                    children: [
                      for (int i = 0; i < counters.length; i++)
                        CounterWidget(
                          key: ValueKey(counters[i]),
                          counter: counters[i],
                          index: i,
                          totalCount: counters.length,
                          onRemove: () {
                            setState(() {
                              counters.removeAt(i);
                            });
                          },
                        ),
                    ],
                  ),
                ),
                TextButton.icon(
                  onPressed: () {
                    setState(() {
                      counters.add(CounterItem());
                    });
                  },
                  icon: const Icon(Icons.add_circle_outline, size: 24),
                  label: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: const Text('Adicionar contador', style: TextStyle(fontSize: 16)),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void generatePdf() async {
    final pdf = pw.Document();

    pdf.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        build: (context) => [
          pw.Text(
            mainTitleController.text,
            style: pw.TextStyle(fontSize: 26, fontWeight: pw.FontWeight.bold),
          ),
          pw.SizedBox(height: 12),
          pw.Text(
            columnTitleController.text,
            style: pw.TextStyle(fontSize: 20, fontWeight: pw.FontWeight.bold),
          ),
          pw.SizedBox(height: 16),
          ...counters.map(
            (c) => pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                pw.Row(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                    pw.Expanded(
                      child: pw.Text(
                        c.title,
                        style: const pw.TextStyle(fontSize: 16),
                        softWrap: true,
                      ),
                    ),
                    pw.SizedBox(width: 8),
                    pw.Text('${c.count}', style: const pw.TextStyle(fontSize: 16)),
                  ],
                ),

                if (c.notes.isNotEmpty)
                  pw.Text(
                    'Obs: ${c.notes}',
                    style: const pw.TextStyle(fontSize: 12, color: PdfColors.grey700),
                  ),
                if (c.image != null)
                  pw.Padding(
                    padding: const pw.EdgeInsets.only(top: 8),
                    child: pw.Image(
                      pw.MemoryImage(c.image!),
                      width: 60,
                      height: 60,
                      fit: pw.BoxFit.contain,
                    ),
                  ),

                pw.Divider(),
              ],
            ),
          ),
        ],
      ),
    );

    await Printing.layoutPdf(onLayout: (format) async => pdf.save());
  }
}
