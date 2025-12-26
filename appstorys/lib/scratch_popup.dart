import 'package:flutter/material.dart';
import 'package:scratcher/scratcher.dart';

class ScratchPopup extends StatefulWidget {
  const ScratchPopup({super.key});

  @override
  State<ScratchPopup> createState() => _ScratchPopupState();
}

class _ScratchPopupState extends State<ScratchPopup> {
  bool scratched = false;

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      child: Stack(
        alignment: Alignment.topCenter,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 36),
            child: scratched ? _afterScratch() : _beforeScratch(),
          ),
          _closeButton(context),
        ],
      ),
    );
  }

  Widget _closeButton(BuildContext context) {
    return CircleAvatar(
      backgroundColor: Colors.black54,
      child: IconButton(
        icon: const Icon(Icons.close, color: Colors.white),
        onPressed: () => Navigator.pop(context),
      ),
    );
  }

  // ---------------- BEFORE SCRATCH ----------------
  Widget _beforeScratch() {
    return Scratcher(
      brushSize: 35,
      threshold: 45,
      color: const Color(0xFF64B5F6),
      onThreshold: () {
        setState(() => scratched = true);
      },
      child: Container(
        height: 240,
        width: 240,
        decoration: BoxDecoration(
          color: const Color(0xFF42A5F5),
          borderRadius: BorderRadius.circular(28),
        ),
        child: Stack(
          children: [
            // fake confetti dots
            Positioned.fill(
              child: CustomPaint(painter: _ConfettiPainter()),
            ),
            Center(
              child: Container(
                height: 100,
                width: 100,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: Color(0xFF1565C0),
                ),
                child: const Center(
                  child: Icon(
                    Icons.confirmation_number,
                    color: Colors.white,
                    size: 42,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ---------------- AFTER SCRATCH ----------------
  Widget _afterScratch() {
    return Container(
      width: 320,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.black,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // coupon box
          Container(
            height: 90,
            width: 90,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [
                Text(
                  '\$10',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Icon(Icons.card_giftcard, color: Colors.orange),
              ],
            ),
          ),
          const SizedBox(height: 10),

          const Text(
            'APPSTORYS10',
            style: TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 6),
          const Text(
            'Offer from AppStorys',
            style: TextStyle(color: Colors.white, fontSize: 15),
          ),

          const SizedBox(height: 4),
          const Text(
            'Cashback on mobile and recharge',
            style: TextStyle(color: Colors.white70, fontSize: 13),
            textAlign: TextAlign.center,
          ),

          const SizedBox(height: 16),

          // CLAIM BUTTON (adjusted)
          SizedBox(
            width: double.infinity,
            height: 46,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF2196F3),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              onPressed: () {},
              child: const Text(
                'Claim offer now',
                style: TextStyle(fontSize: 15),
              ),
            ),
          ),

          const SizedBox(height: 8),

          TextButton(
            onPressed: _showTerms,
            child: const Text(
              'Terms & Conditions',
              style: TextStyle(color: Colors.white70),
            ),
          ),
        ],
      ),
    );
  }

  // ---------------- TERMS & CONDITIONS ----------------
  void _showTerms() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (_) => const Padding(
        padding: EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Eligibility',
                  style:
                      TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              SizedBox(height: 6),
              Text(
                'Only users who meet the campaign criteria (as defined by the brand/platform) are eligible to participate in the Scratch Card program.',
              ),
              SizedBox(height: 12),

              Text('Non-Transferable & One-Time Use',
                  style:
                      TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              SizedBox(height: 6),
              Text(
                'Each scratch card reward is unique, valid for a single use, and cannot be transferred, exchanged, or redeemed for cash unless explicitly stated.',
              ),
              SizedBox(height: 12),

              Text('Fraud Prevention',
                  style:
                      TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              SizedBox(height: 6),
              Text(
                'Any misuse, duplication, unauthorized distribution, or suspicious activity related to the scratch card will result in immediate disqualification and potential blocking of the user account.',
              ),
              SizedBox(height: 12),

              Text('Validity & Expiry',
                  style:
                      TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              SizedBox(height: 6),
              Text(
                'All scratch card rewards must be redeemed within the specified validity period mentioned on the reward. Expired rewards will not be honored.',
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ---------------- CONFETTI PAINTER ----------------
class _ConfettiPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = Colors.white.withOpacity(0.3);
    for (int i = 0; i < 25; i++) {
      canvas.drawCircle(
        Offset(
          (size.width * i / 25) % size.width,
          (size.height * (i * 7) / 25) % size.height,
        ),
        2.5,
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
