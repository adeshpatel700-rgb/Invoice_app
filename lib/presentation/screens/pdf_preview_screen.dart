import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:printing/printing.dart';

import '../../core/constants/app_constants.dart';
import '../controllers/pdf_preview_controller.dart';

class PdfPreviewScreen extends GetView<PdfPreviewController> {
  const PdfPreviewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Obx(() {
          final String? num = controller.invoiceNumber.value;
          return Text(num != null ? 'PDF – $num' : 'PDF Preview');
        }),
        actions: <Widget>[
          Obx(() {
            if (controller.pdfBytes.value == null) {
              return const SizedBox();
            }
            return Row(
              children: <Widget>[
                IconButton(
                  onPressed: controller.downloadPdf,
                  icon: const Icon(Icons.download_outlined),
                  tooltip: 'Download',
                ),
                IconButton(
                  onPressed: controller.sharePdf,
                  icon: const Icon(Icons.share_outlined),
                  tooltip: 'Share',
                ),
              ],
            );
          }),
        ],
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }
        final bytes = controller.pdfBytes.value;
        if (bytes == null) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(AppConstants.spacing16),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  const Icon(Icons.picture_as_pdf_outlined, size: 64),
                  const SizedBox(height: AppConstants.spacing12),
                  const Text('Unable to render PDF'),
                  const SizedBox(height: AppConstants.spacing8),
                  Text(
                    controller.errorMessage.value.isEmpty
                        ? 'Try again or reopen this screen.'
                        : controller.errorMessage.value,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: AppConstants.spacing16),
                  ElevatedButton.icon(
                    onPressed: controller.loadPdf,
                    icon: const Icon(Icons.refresh),
                    label: const Text('Retry'),
                  ),
                ],
              ),
            ),
          );
        }

        return Column(
          children: <Widget>[
            Expanded(
              child: PdfPreview(
                canDebug: false,
                canChangePageFormat: false,
                canChangeOrientation: false,
                build: (format) async => bytes,
              ),
            ),
          ],
        );
      }),
    );
  }
}
