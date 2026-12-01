import 'package:barcode_scanner/scanbot_barcode_sdk.dart';
import 'package:flutter/material.dart';

Widget buildScannerInLayout() {
  return Column(
    children: [
      const Text('Scan the code on the package'),
      // The scanner takes the size that its parent gives it
      SizedBox(
        height: 300,
        child: BarcodeScannerCamera(
          configuration: BarcodeCameraConfiguration(
            scannerConfiguration: BarcodeClassicScannerConfiguration(),
          ),
          barcodeListener: (barcodeItems) async {
            // Handle barcode scanning results
            debugPrint(barcodeItems.toString());
          },
        ),
      ),
    ],
  );
}
