import 'package:barcode_scanner/scanbot_barcode_sdk.dart';
// The SDK has its own AspectRatio, so hide the one from Flutter.
import 'package:flutter/material.dart' hide AspectRatio;

class ViewfinderForBarcodeType extends StatefulWidget {
  const ViewfinderForBarcodeType({super.key});

  @override
  State<ViewfinderForBarcodeType> createState() =>
      _ViewfinderForBarcodeTypeState();
}

class _ViewfinderForBarcodeTypeState extends State<ViewfinderForBarcodeType> {
  bool scansTwoD = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BarcodeScannerCamera(
        configuration: BarcodeCameraConfiguration(
          scannerConfiguration: BarcodeClassicScannerConfiguration(),
          finder: FinderConfiguration(
            decoration: BoxDecoration(
              border: Border.all(width: 2, color: Colors.white),
            ),
            // Wide and flat for 1D barcodes, square for 2D codes
            finderAspectRatio: scansTwoD
                ? AspectRatio(width: 1, height: 1)
                : AspectRatio(width: 3, height: 1),
          ),
        ),
        barcodeListener: (barcodeItems) async {
          // Handle barcode scanning results
          debugPrint(barcodeItems.toString());
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => setState(() => scansTwoD = !scansTwoD),
        child: const Icon(Icons.qr_code),
      ),
    );
  }
}
