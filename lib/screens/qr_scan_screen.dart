import 'package:flutter/material.dart';
import '../routes/app_routes.dart';
import 'payment_success_screen.dart';

/// A mock QR-scanning screen. There's no real camera plugin wired up
/// here (this is a student project with no backend) — instead we show
/// a dark placeholder "camera preview" with a scan frame overlay, and
/// tapping anywhere inside the frame simulates a successful scan.
class QrScanScreen extends StatelessWidget {
  const QrScanScreen({super.key});

  void _simulateScan(BuildContext context) {
    Navigator.of(context).pushNamed(
      AppRoutes.paymentSuccess,
      arguments: const PaymentSuccessArgs(
        style: PaymentSuccessStyle.plain,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Stack(
          children: [
            // Placeholder for the live camera feed.
            Positioned.fill(
              child: Container(color: const Color(0xFF15161B)),
            ),
            // Top bar: flash + gallery icons.
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _iconButton(Icons.bolt_outlined, () {}),
                  const Text('QR scan', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600)),
                  _iconButton(Icons.photo_library_outlined, () {}),
                ],
              ),
            ),
            // The scan frame in the center. Tapping it simulates a scan.
            Center(
              child: GestureDetector(
                onTap: () => _simulateScan(context),
                child: Container(
                  width: 240,
                  height: 240,
                  decoration: BoxDecoration(
                    border: Border.all(color: const Color(0xFFB3333E), width: 3),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Center(
                    child: Icon(Icons.qr_code_2_rounded, color: Colors.white24, size: 120),
                  ),
                ),
              ),
            ),
            Positioned(
              bottom: 40,
              left: 24,
              right: 24,
              child: Text(
                'Line up the QR code to scan (tap the frame to simulate)',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.white.withOpacity(0.7), fontSize: 13),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _iconButton(IconData icon, VoidCallback onTap) {
    return Container(
      width: 40,
      height: 40,
      decoration: const BoxDecoration(color: Colors.white24, shape: BoxShape.circle),
      child: IconButton(
        icon: Icon(icon, color: Colors.white, size: 20),
        onPressed: onTap,
      ),
    );
  }
}
