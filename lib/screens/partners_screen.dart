import 'package:flutter/material.dart';

class PartnersScreen extends StatelessWidget {
  const PartnersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF2F5F8),
      appBar: AppBar(
        title: const Text("Payment Partners", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
        backgroundColor: const Color(0xff0057B8),
        elevation: 0,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSectionTitle("ONLINE & E-WALLETS"),
            _buildPartnerGrid([
              _partnerItem(context, "GCash", Icons.account_balance_wallet, Colors.blue, isWallet: true),
              _partnerItem(context, "Maya", Icons.wallet, Colors.green, isWallet: true),
              _partnerItem(context, "ShopeePay", Icons.shopping_bag, Colors.orange, isWallet: true),
              _partnerItem(context, "GrabPay", Icons.directions_car, Colors.greenAccent, isWallet: true),
            ]),
            const SizedBox(height: 30),
            _buildSectionTitle("OVER-THE-COUNTER"),
            _buildLocationList([
              _locationTile("Bayad Center", "Available in 3,000+ locations", Icons.storefront),
              _locationTile("7-Eleven (CLiQQ)", "Pay via kiosks nationwide", Icons.seven_mp),
              _locationTile("SM Business Center", "Available in SM Malls", Icons.business),
              _locationTile("Cebuana Lhuillier", "Instant payment posting", Icons.money),
            ]),
            const SizedBox(height: 30),
            _buildSectionTitle("BANKING PARTNERS"),
            _buildPartnerGrid([
              _partnerItem(context, "BDO", Icons.account_balance, Colors.blue.shade900),
              _partnerItem(context, "BPI", Icons.account_balance, Colors.red),
              _partnerItem(context, "Metrobank", Icons.account_balance, Colors.blue),
              _partnerItem(context, "UnionBank", Icons.account_balance, Colors.orange.shade800),
            ]),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  /// 1. MODAL LOGIC: BANK LOGIN FLOW
  void _showBankLogin(BuildContext context, String bankName) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text("Login to $bankName", style: const TextStyle(fontWeight: FontWeight.bold)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const TextField(decoration: InputDecoration(labelText: "Account Number ")),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: const Color(0xff0057B8)),
                onPressed: () {
                  Navigator.pop(context); // Close login
                  _showSuccess(context);  // Show success
                },
                child: const Text("PAY NOW", style: TextStyle(color: Colors.white)),
              ),
            )
          ],
        ),
      ),
    );
  }

  /// 2. MODAL LOGIC: QR GENERATOR FLOW
  void _showQRGenerator(BuildContext context, String walletName) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text("Pay via $walletName", style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
            const SizedBox(height: 20),
            const Icon(Icons.qr_code_2, size: 200, color: Colors.black),
            const SizedBox(height: 10),
            const Text("Scan this QR code using your app to pay.", textAlign: TextAlign.center),
            const SizedBox(height: 20),
            TextButton(onPressed: () => Navigator.pop(context), child: const Text("CANCEL"))
          ],
        ),
      ),
    );
  }

  /// 3. SHARED SUCCESS MODAL
  void _showSuccess(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.check_circle, color: Colors.green, size: 60),
            const SizedBox(height: 20),
            const Text("Payment Successful!", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
            const SizedBox(height: 10),
            const Text("Thank you! Your payment is being processed.", textAlign: TextAlign.center),
            const SizedBox(height: 20),
            ElevatedButton(onPressed: () => Navigator.pop(context), child: const Text("CLOSE"))
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15, left: 5),
      child: Text(title, style: const TextStyle(color: Colors.grey, fontWeight: FontWeight.bold, fontSize: 12)),
    );
  }

  Widget _buildPartnerGrid(List<Widget> children) {
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 2,
      childAspectRatio: 2.5,
      mainAxisSpacing: 12,
      crossAxisSpacing: 12,
      children: children,
    );
  }

  /// UPDATED ITEM WITH ONTAP LOGIC
  Widget _partnerItem(BuildContext context, String name, IconData icon, Color color, {bool isWallet = false}) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        onTap: () => isWallet ? _showQRGenerator(context, name) : _showBankLogin(context, name),
        borderRadius: BorderRadius.circular(12),
        child: Container(
          decoration: BoxDecoration(
            border: Border.all(color: Colors.black.withOpacity(0.05)),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, color: color, size: 20),
              const SizedBox(width: 10),
              Text(name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLocationList(List<Widget> children) {
    return Container(
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(15)),
      child: Column(children: children),
    );
  }

  Widget _locationTile(String title, String sub, IconData icon) {
    return ListTile(
      leading: CircleAvatar(backgroundColor: const Color(0xffF2F5F8), child: Icon(icon, color: const Color(0xff0057B8))),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
      subtitle: Text(sub),
      onTap: () {},
    );
  }
}