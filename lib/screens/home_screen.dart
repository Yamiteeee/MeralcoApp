import 'package:flutter/material.dart';
import 'outages_screen.dart';
import 'bills_screen.dart';
import 'calculator_screen.dart';
import 'partners_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _slideAnimation;

  @override
  void initState() {
    super.initState();
    // 1. Controller for the Header Animation
    _controller = AnimationController(
      duration: const Duration(seconds: 3),
      vsync: this,
    )..repeat();

    // 2. Horizontal slide from left (-1.0) to right (2.0)
    _slideAnimation = Tween<double>(begin: -1.0, end: 2.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOutSine),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  /// --- PAYMENT FLOW LOGIC ---

  void _showPaymentConfirmation(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return Container(
          padding: const EdgeInsets.all(25),
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(width: 40, height: 4, decoration: BoxDecoration(color: Colors.grey[300], borderRadius: BorderRadius.circular(10))),
              const SizedBox(height: 25),
              const Text("Payment Summary", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              const SizedBox(height: 30),
              _summaryRow("Current Bill", "₱ 3,450.25"),
              _summaryRow("Service Fee", "₱ 0.00"),
              const Divider(height: 40),
              _summaryRow("Total Amount", "₱ 3,450.25", isTotal: true),
              const SizedBox(height: 40),
              _actionButton("CONFIRM AND PAY", const Color(0xff0057B8), Colors.white, () {
                Navigator.pop(context);
                _showSuccessDialog(context);
              }),
              const SizedBox(height: 10),
            ],
          ),
        );
      },
    );
  }

  void _showSuccessDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: 20),
            const Icon(Icons.check_circle, color: Colors.green, size: 80),
            const SizedBox(height: 25),
            const Text("Payment Successful!", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            const Text("Your payment for ₱ 3,450.25 has been processed.", textAlign: TextAlign.center, style: TextStyle(color: Colors.grey)),
            const SizedBox(height: 30),
            TextButton(onPressed: () => Navigator.pop(context), child: const Text("BACK TO HOME", style: TextStyle(fontWeight: FontWeight.bold))),
          ],
        ),
      ),
    );
  }

  Widget _summaryRow(String label, String value, {bool isTotal = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: TextStyle(color: isTotal ? Colors.black : Colors.grey, fontSize: isTotal ? 18 : 16, fontWeight: isTotal ? FontWeight.bold : FontWeight.normal)),
        Text(value, style: TextStyle(color: isTotal ? const Color(0xff0057B8) : Colors.black, fontSize: isTotal ? 22 : 16, fontWeight: FontWeight.bold)),
      ],
    );
  }

  /// --- UI BUILDERS ---

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF2F5F8),
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildSlidingHeader(),
            _buildBillCard(context),
            _buildQuickActions(context),
            _buildServiceDetails(),
            _buildUsageSection(),
            _buildPromoCarousel(),
            _buildOutageTeaser(context),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildSlidingHeader() {
    return Container(
      width: double.infinity,
      height: 230,
      color: const Color(0xff0057B8),
      child: Stack(
        children: [
          AnimatedBuilder(
            animation: _slideAnimation,
            builder: (context, child) {
              return Positioned(
                left: MediaQuery.of(context).size.width * _slideAnimation.value,
                top: 0, bottom: 0,
                child: Container(
                  width: 150,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Colors.white.withOpacity(0.0), Colors.white.withOpacity(0.15), Colors.white.withOpacity(0.0)],
                    ),
                  ),
                ),
              );
            },
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(25, 70, 25, 0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text("Good Morning,", style: TextStyle(color: Colors.white70, fontSize: 16)),
                    Text("KIM DE VERA", style: TextStyle(color: Colors.white, fontSize: 26, fontWeight: FontWeight.bold)),
                  ],
                ),
                const CircleAvatar(radius: 25, backgroundColor: Colors.white24, child: Icon(Icons.notifications_none, color: Colors.white, size: 28))
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBillCard(BuildContext context) {
    return Transform.translate(
      offset: const Offset(0, -40),
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 20),
        padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 40),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 20, offset: const Offset(0, 10))],
        ),
        child: Column(
          children: [
            const Text("TOTAL AMOUNT DUE", style: TextStyle(color: Colors.grey, fontSize: 14, fontWeight: FontWeight.bold)),
            const SizedBox(height: 15),
            const Text("₱ 3,450.25", style: TextStyle(fontSize: 48, fontWeight: FontWeight.w900, color: Color(0xff0057B8))),
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              decoration: BoxDecoration(color: Colors.red[50], borderRadius: BorderRadius.circular(8)),
              child: const Text("DUE DATE: APRIL 20, 2026", style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold)),
            ),
            const SizedBox(height: 40),
            _actionButton("PAY NOW", const Color(0xffFF8200), Colors.white, () => _showPaymentConfirmation(context)),
            const SizedBox(height: 12),
            _actionButton("VIEW BILL PDF", const Color(0xff0057B8), Colors.white, () {}, icon: Icons.file_download_outlined),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickActions(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _actionIcon(context, Icons.map_outlined, "Outages", const OutagesScreen()),
          _actionIcon(context, Icons.history, "History", const BillsScreen()),
          _actionIcon(context, Icons.calculate_outlined, "Calculator", const CalculatorScreen()),
          _actionIcon(context, Icons.storefront, "Partners", const PartnersScreen()),
        ],
      ),
    );
  }

  Widget _actionIcon(BuildContext context, IconData icon, String label, Widget target) {
    return Column(
      children: [
        InkWell(
          onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => target)),
          borderRadius: BorderRadius.circular(50),
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(color: Colors.white, shape: BoxShape.circle, border: Border.all(color: Colors.grey.shade200)),
            child: Icon(icon, color: const Color(0xff0057B8), size: 28),
          ),
        ),
        const SizedBox(height: 10),
        Text(label, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600)),
      ],
    );
  }

  Widget _buildPromoCarousel() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 25, vertical: 15),
          child: Text("PROMOS & UPDATES", style: TextStyle(color: Colors.grey, fontWeight: FontWeight.bold, fontSize: 12)),
        ),
        SizedBox(
          height: 160,
          child: ListView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 20),
            children: [
              _promoItem("Go Paperless!", "Receive bills via email.", "https://images.unsplash.com/photo-1473341304170-971dccb5ac1e?q=80&w=500"),
              _promoItem("Solar for Home", "Reduce your monthly bill.", "https://images.unsplash.com/photo-1509391366360-2e959784a276?q=80&w=500"),
            ],
          ),
        ),
      ],
    );
  }

  Widget _promoItem(String title, String sub, String imageUrl) {
    return Container(
      width: 280, margin: const EdgeInsets.only(right: 15),
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(20), image: DecorationImage(image: NetworkImage(imageUrl), fit: BoxFit.cover)),
      child: Container(
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(20), gradient: LinearGradient(colors: [Colors.black.withOpacity(0.7), Colors.transparent])),
        padding: const EdgeInsets.all(20),
        child: Column(mainAxisAlignment: MainAxisAlignment.center, crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18)),
          const SizedBox(height: 5),
          Text(sub, style: const TextStyle(color: Colors.white70, fontSize: 12)),
        ]),
      ),
    );
  }

  Widget _buildServiceDetails() => Container(
    width: double.infinity, margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 15), padding: const EdgeInsets.all(20),
    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(15)),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: const [
      Text("SERVICE DETAILS", style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.grey)),
      SizedBox(height: 15),
      Text("Residential - General Service", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
      Text("SIN: 123456789012", style: TextStyle(color: Colors.grey)),
    ]),
  );

  Widget _buildUsageSection() => Container(
    margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10), padding: const EdgeInsets.all(20),
    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(15)),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: const [
      Text("Consumption Trend", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
      SizedBox(height: 10),
      Text("Your March consumption is 12% higher.", style: TextStyle(color: Colors.grey, fontSize: 13)),
    ]),
  );

  Widget _buildOutageTeaser(BuildContext context) => InkWell(
    onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const OutagesScreen())),
    child: Container(
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 15), padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(color: const Color(0xff003D82), borderRadius: BorderRadius.circular(15)),
      child: Row(children: const [
        Icon(Icons.bolt, color: Colors.orange, size: 40),
        SizedBox(width: 15),
        Expanded(child: Text("Outage Map\nCheck interruptions here.", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold))),
        Icon(Icons.arrow_forward_ios, color: Colors.white, size: 16),
      ]),
    ),
  );

  Widget _actionButton(String label, Color bg, Color text, VoidCallback press, {IconData? icon}) {
    return SizedBox(
      width: double.infinity, height: 55,
      child: ElevatedButton.icon(
        onPressed: press,
        icon: icon != null ? Icon(icon, color: text) : const SizedBox.shrink(),
        label: Text(label, style: TextStyle(color: text, fontWeight: FontWeight.bold, fontSize: 16)),
        style: ElevatedButton.styleFrom(backgroundColor: bg, elevation: 0, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
      ),
    );
  }
}