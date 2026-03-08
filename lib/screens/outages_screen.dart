import 'package:flutter/material.dart';

class OutagesScreen extends StatelessWidget {
  const OutagesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF2F5F8),
      appBar: AppBar(
        title: const Text(
            "Service Outages", style: TextStyle(fontWeight: FontWeight.bold,
            color: Colors.white)),
        backgroundColor: const Color(0xff0057B8),
        elevation: 0,
        centerTitle: true,
      ),
      body: Column(
        children: [
          _buildStatusBanner(),
          _buildSearchBar(),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              children: [
                _buildSectionTitle("ACTIVE ADVISORIES"),
                _outageCard(
                  "Scheduled Maintenance",
                  "San Pablo City, Laguna",
                  "Restoration: 5:00 PM Today",
                  Icons.build_circle_outlined,
                  Colors.blue,
                ),
                _outageCard(
                  "Unscheduled Outage",
                  "Calamba City, Laguna",
                  "Status: Technical Team On-site",
                  Icons.warning_amber_rounded,
                  Colors.orange,
                ),
                _outageCard(
                  "Maintenance Work",
                  "Batangas City",
                  "Restoration: Completed",
                  Icons.check_circle_outline,
                  Colors.green,
                ),
                const SizedBox(height: 30),
                _buildReportButton(context),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// 1. TOP STATUS BANNER
  Widget _buildStatusBanner() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: const BoxDecoration(
        color: Color(0xff0057B8),
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(25)),
      ),
      child: Container(
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.1),
          borderRadius: BorderRadius.circular(15),
        ),
        child: Row(
          children: const [
            Icon(Icons.gpp_good, color: Colors.greenAccent, size: 30),
            SizedBox(width: 15),
            Expanded(
              child: Text(
                "Your area (San Pablo) is currently stable. No outages detected.",
                style: TextStyle(color: Colors.white,
                    fontSize: 13,
                    fontWeight: FontWeight.w500),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// 2. SEARCH BAR
  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: TextField(
        decoration: InputDecoration(
          hintText: "Search your city or street...",
          prefixIcon: const Icon(Icons.search, color: Color(0xff0057B8)),
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }

  /// 3. OUTAGE ADVISORY CARD
  Widget _outageCard(String title, String area, String status, IconData icon,
      Color color) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 10)
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color, size: 30),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(
                    fontWeight: FontWeight.bold, fontSize: 16)),
                const SizedBox(height: 5),
                Text(area,
                    style: TextStyle(color: Colors.grey[600], fontSize: 13)),
                const SizedBox(height: 8),
                Text(status, style: TextStyle(
                    color: color, fontWeight: FontWeight.bold, fontSize: 12)),
              ],
            ),
          ),
          const Icon(Icons.chevron_right, color: Colors.grey),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15, left: 5),
      child: Text(
        title,
        style: const TextStyle(color: Colors.grey,
            fontWeight: FontWeight.bold,
            fontSize: 12,
            letterSpacing: 1.1),
      ),
    );
  }

  /// 4. UPDATED REPORT BUTTON
  Widget _buildReportButton(BuildContext context) {
    return ElevatedButton.icon(
      onPressed: () => _showSuccessModal(context), // Now triggers the modal
      icon: const Icon(Icons.bolt),
      label: const Text(
          "REPORT A BROWNOUT", style: TextStyle(fontWeight: FontWeight.bold)),
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xffFF8200),
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(vertical: 15),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }

  /// 5. SUCCESS MODAL
  void _showSuccessModal(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20)),
          child: Padding(
            padding: const EdgeInsets.all(25),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const CircleAvatar(
                  radius: 40,
                  backgroundColor: Color(0xffE8F5E9),
                  child: Icon(
                      Icons.check_circle, color: Colors.green, size: 50),
                ),
                const SizedBox(height: 20),
                const Text(
                  "Report Submitted!",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 10),
                const Text(
                  "We have received your report for San Pablo City. Our technical team has been notified. We apologize for any inconvenience caused.",
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.grey, fontSize: 14),
                ),
                const SizedBox(height: 25),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xff0057B8),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10)),
                      padding: const EdgeInsets.symmetric(vertical: 15),
                    ),
                    onPressed: () => Navigator.pop(context),
                    child: const Text("OKAY", style: TextStyle(
                        color: Colors.white, fontWeight: FontWeight.bold)),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}