import 'package:barcode_scanner/scanbot_barcode_sdk.dart';
import 'package:flutter/material.dart';

class ScannerWithCameraSwitch extends StatefulWidget {
  const ScannerWithCameraSwitch({super.key});

  @override
  State<ScannerWithCameraSwitch> createState() =>
      _ScannerWithCameraSwitchState();
}

class _ScannerWithCameraSwitchState extends State<ScannerWithCameraSwitch> {
  CameraModule cameraModule = CameraModule.BACK;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BarcodeScannerCamera(
        configuration: BarcodeCameraConfiguration(
          scannerConfiguration: BarcodeClassicScannerConfiguration(),
          cameraModule: cameraModule,
        ),
        barcodeListener: (barcodeItems) async {
          // Handle barcode scanning results
          debugPrint(barcodeItems.toString());
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => setState(() {
          cameraModule = cameraModule == CameraModule.BACK
              ? CameraModule.FRONT
              : CameraModule.BACK;
        }),
        child: const Icon(Icons.cameraswitch),
      ),
    );
  }
}
