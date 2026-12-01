import 'package:barcode_scanner/scanbot_barcode_sdk.dart';
import 'package:flutter/material.dart';

class PauseScanning extends StatefulWidget {
  const PauseScanning({super.key});

  @override
  State<PauseScanning> createState() => _PauseScanningState();
}

class _PauseScanningState extends State<PauseScanning> {
  bool paused = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BarcodeScannerCamera(
        // A new configuration object applies the change
        configuration: BarcodeCameraConfiguration(
          scannerConfiguration: BarcodeClassicScannerConfiguration(),
          detectionEnabled: !paused,
        ),
        barcodeListener: (barcodeItems) async {
          setState(() => paused = true);
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => setState(() => paused = false),
        child: const Icon(Icons.play_arrow),
      ),
    );
  }
}
