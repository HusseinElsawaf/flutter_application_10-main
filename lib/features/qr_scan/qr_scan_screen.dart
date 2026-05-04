import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import '../extra_screens/equation_screen.dart';

class QRScanScreen extends StatefulWidget {
  const QRScanScreen({super.key});

  @override
  State<QRScanScreen> createState() => _QRScanScreenState();
}

class _QRScanScreenState extends State<QRScanScreen>
    with SingleTickerProviderStateMixin {
  bool scanned = false;

  late AnimationController _controller;
  late Animation<double> _scanLine;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat();

    _scanLine = Tween<double>(begin: -1, end: 1).animate(
      CurvedAnimation(parent: _controller, curve: Curves.linear),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onDetect(BarcodeCapture capture) {
    if (scanned) return;

    final Barcode barcode = capture.barcodes.first;
    final String? code = barcode.rawValue;

    if (code != null) {
      setState(() => scanned = true);

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => EquationScreen(equationName: code),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        elevation: 0,
        title: const Text(
          "Scan QR Code",
          style: TextStyle(color: Colors.white),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
      ),

      body: Stack(
        children: [
          /// CAMERA
          MobileScanner(
            onDetect: _onDetect,
          ),

          /// DARK OVERLAY
          Container(
            decoration: BoxDecoration(
              color: Colors.black.withOpacity(0.5),
            ),
          ),

          /// SCAN AREA
          Center(
            child: Container(
              width: 260,
              height: 260,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: Colors.white, width: 2),
              ),
              child: Stack(
                children: [
                  /// SCAN LINE ANIMATION
                  AnimatedBuilder(
                    animation: _scanLine,
                    builder: (context, child) {
                      return Positioned(
                        top: 130 + (_scanLine.value * 120),
                        left: 0,
                        right: 0,
                        child: Container(
                          height: 2,
                          color: Colors.greenAccent,
                        ),
                      );
                    },
                  ),

                  /// CORNER HIGHLIGHTS
                  Positioned(
                    top: 0,
                    left: 0,
                    child: _corner(),
                  ),
                  Positioned(
                    top: 0,
                    right: 0,
                    child: _corner(),
                  ),
                  Positioned(
                    bottom: 0,
                    left: 0,
                    child: _corner(),
                  ),
                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: _corner(),
                  ),
                ],
              ),
            ),
          ),

          /// TEXT
          const Positioned(
            bottom: 80,
            left: 0,
            right: 0,
            child: Column(
              children: [
                Text(
                  "Align QR code inside frame",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                  ),
                ),
                SizedBox(height: 6),
                Text(
                  "Scanning will start automatically",
                  style: TextStyle(
                    color: Colors.white54,
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _corner() {
    return Container(
      width: 30,
      height: 30,
      decoration: const BoxDecoration(
        border: Border(
          top: BorderSide(color: Colors.greenAccent, width: 3),
          left: BorderSide(color: Colors.greenAccent, width: 3),
        ),
      ),
    );
  }
}