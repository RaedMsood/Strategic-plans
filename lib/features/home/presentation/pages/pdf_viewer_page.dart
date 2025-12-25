import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';

import '../../../../core/widgets/secondary_app_bar_widget.dart';

class PdfViewerPage extends StatelessWidget {
  final String url;
  final String title;

  const PdfViewerPage({
    super.key,
    required this.url,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    if (url.isEmpty || !url.startsWith('http')) {
      return Scaffold(
        appBar: SecondaryAppBarWidget(title: title),
        body: const Center(
          child: Text('رابط الملف غير صالح'),
        ),
      );
    }

    return Scaffold(
      appBar: SecondaryAppBarWidget(title: title),
      body: SfPdfViewer.network(
        url,
        canShowScrollHead: true,
        canShowScrollStatus: true,
      ),
    );
  }
}
