import 'package:flutter/material.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121316),
      appBar: AppBar(
        backgroundColor: const Color(0xFF121316),
        elevation: 0,
        title: Row(
          children: [
            // avatar
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: const Color(0xFF2A2C31),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Center(child: Text('🩷', style: TextStyle(fontSize: 18))),
            ),
            const SizedBox(width: 12),
            const Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Stay lit, babe",
                      style: TextStyle(fontWeight: FontWeight.w800, fontSize: 18)),
                  SizedBox(height: 2),
                  Text("Deep Autumn 🍁",
                      style: TextStyle(fontSize: 12, color: Colors.white70)),
                ],
              ),
            ),
          ],
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Color Analysis card
          _BigCard(
            gradient: const [Color(0xFF627CFF), Color(0xFF8AA5FF)],
            title: "Color Analysis",
            subtitle: "Find what color to wear\nbase off your skin tone",
            ctaText: "Let's find out!",
            onTap: () {
              // TODO: hook to questionnaire/selfie flow
            },
          ),
          const SizedBox(height: 12),

          // AI Stylist + Fit Check
          Row(
            children: [
              Expanded(
                child: _SmallCard(
                  bg: const Color(0xFF2A2C31),
                  title: "AI\nStylist",
                  icon: Icons.auto_awesome_outlined,
                  onTap: () {
                    // TODO: go to AI Stylist
                  },
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _SmallCard(
                  bg: const Color(0xFFFFC857),
                  title: "Fit\nCheck",
                  icon: Icons.check_circle_outline,
                  onTap: () {
                    // TODO: go to Fit Check flow
                  },
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),

          const Text("Checked items",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
          const SizedBox(height: 10),

          _CheckedItemCard(
            title: "Check if item suit you,\nstyle it and find similar.",
            badge: "100% suits you",
            onScan: () {
              // TODO: open camera/scanner
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Scan flow coming soon…")),
              );
            },
          ),

          const SizedBox(height: 24),
          const Text("Personal stylist",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
          const SizedBox(height: 100),
        ],
      ),
    );
  }
}

class _BigCard extends StatelessWidget {
  final List<Color> gradient;
  final String title;
  final String subtitle;
  final String ctaText;
  final VoidCallback onTap;

  const _BigCard({
    required this.gradient,
    required this.title,
    required this.subtitle,
    required this.ctaText,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: gradient, begin: Alignment.topLeft, end: Alignment.bottomRight),
        borderRadius: BorderRadius.circular(16),
      ),
      padding: const EdgeInsets.all(16),
      height: 150,
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 20)),
                const SizedBox(height: 6),
                Text(subtitle, style: const TextStyle(color: Colors.white, height: 1.2)),
                const Spacer(),
                ElevatedButton(
                  onPressed: onTap,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: Colors.black,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
                  ),
                  child: Text(ctaText),
                )
              ],
            ),
          ),
          const SizedBox(width: 12),
          Container(
            width: 86,
            height: 86,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(.15),
              borderRadius: BorderRadius.circular(43),
            ),
            child: const Center(child: Icon(Icons.face_retouching_natural_outlined, size: 40)),
          ),
        ],
      ),
    );
  }
}

class _SmallCard extends StatelessWidget {
  final Color bg;
  final String title;
  final IconData icon;
  final VoidCallback onTap;

  const _SmallCard({required this.bg, required this.title, required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: bg,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: SizedBox(
          height: 130,
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(icon, size: 28),
                const Spacer(),
                Text(title,
                    style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800, height: 1.0)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _CheckedItemCard extends StatelessWidget {
  final String title;
  final String badge;
  final VoidCallback onScan;

  const _CheckedItemCard({required this.title, required this.badge, required this.onScan});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(color: const Color(0xFF1E1F22), borderRadius: BorderRadius.circular(16)),
      padding: const EdgeInsets.all(14),
      child: Row(
        children: [
          Container(
            width: 90,
            height: 90,
            decoration: BoxDecoration(color: const Color(0xFF2A2C31), borderRadius: BorderRadius.circular(12)),
            child: const Center(child: Icon(Icons.emoji_people_outlined, size: 40)),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(color: Colors.white70)),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 8,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    ElevatedButton.icon(
                      onPressed: onScan,
                      icon: const Icon(Icons.camera_alt_outlined),
                      label: const Text("Scan Now"),
                      style: ElevatedButton.styleFrom(
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                      decoration: BoxDecoration(
                        color: Colors.green.shade400,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(badge,
                          style: const TextStyle(color: Colors.black, fontWeight: FontWeight.w700)),
                    )
                  ],
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}
