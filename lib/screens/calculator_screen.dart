import 'package:flutter/material.dart';

class CalculatorScreen extends StatelessWidget {
  const CalculatorScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF2F5F8),
      appBar: AppBar(
        title: const Text("Appliance Calculator", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        backgroundColor: const Color(0xff0057B8),
        elevation: 0,
      ),
      body: Column(
        children: [
          _buildTotalSummary(),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(20),
              children: [
                _buildSectionTitle("COMMON APPLIANCES"),
                _applianceItem(Icons.ac_unit, "Air Conditioner (1.5 HP)", "₱ 12.50 / hr", "Inverter type"),
                _applianceItem(Icons.kitchen, "Refrigerator", "₱ 2.40 / hr", "Always on"),
                _applianceItem(Icons.tv, "Smart TV (50 inch)", "₱ 0.85 / hr", "LED Display"),
                _applianceItem(Icons.iron, "Electric Iron", "₱ 10.20 / hr", "High wattage"),
                _applianceItem(Icons.lightbulb_outline, "LED Bulb (9W)", "₱ 0.10 / hr", "Energy efficient"),
                const SizedBox(height: 20),
                _buildInfoCard(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// 1. TOP SUMMARY CARD
  Widget _buildTotalSummary() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(25),
      decoration: const BoxDecoration(
        color: Color(0xff0057B8),
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(30)),
      ),
      child: Column(
        children: [
          const Text("Estimated Monthly Cost", style: TextStyle(color: Colors.white70, fontSize: 14)),
          const SizedBox(height: 10),
          const Text("₱ 0.00", style: TextStyle(color: Colors.white, fontSize: 40, fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          const Text("Based on ₱11.50 per kWh", style: TextStyle(color: Colors.white54, fontSize: 12)),
        ],
      ),
    );
  }

  /// 2. SECTION TITLE
  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15, left: 5),
      child: Text(
        title,
        style: const TextStyle(color: Colors.grey, fontWeight: FontWeight.bold, fontSize: 12, letterSpacing: 1.1),
      ),
    );
  }

  /// 3. INDIVIDUAL APPLIANCE ROW
  Widget _applianceItem(IconData icon, String name, String rate, String note) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 10)],
      ),
      child: ListTile(
        leading: Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(color: const Color(0xffF2F5F8), borderRadius: BorderRadius.circular(10)),
          child: Icon(icon, color: const Color(0xff0057B8)),
        ),
        title: Text(name, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(note, style: const TextStyle(fontSize: 12)),
        trailing: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(rate, style: const TextStyle(color: Color(0xffFF8200), fontWeight: FontWeight.bold)),
            const Text("est. cost", style: TextStyle(fontSize: 10, color: Colors.grey)),
          ],
        ),
      ),
    );
  }

  /// 4. CALCULATION FORMULA INFO
  Widget _buildInfoCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.blue.withOpacity(0.05),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.blue.withOpacity(0.1)),
      ),
      child: Row(
        children: const [
          Icon(Icons.info_outline, color: Color(0xff0057B8)),
          SizedBox(width: 15),
          Expanded(
            child: Text(
              "Formula: (Wattage / 1000) × Hours Used × Electricity Rate",
              style: TextStyle(fontSize: 12, color: Color(0xff0057B8), fontWeight: FontWeight.w500),
            ),
          ),
        ],
      ),
    );
  }
}