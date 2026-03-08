import 'package:flutter/material.dart';

class BillsScreen extends StatelessWidget {
  const BillsScreen({super.key});

  final List<Map<String, String>> bills = const [
    {
      "month": "April 2026",
      "amount": "₱ 3,450.25",
      "status": "Paid",
      "datePaid": "Apr 18, 2026",
      "sin": "123456789012",
    },
    {
      "month": "March 2026",
      "amount": "₱ 3,200.00",
      "status": "Paid",
      "datePaid": "Mar 15, 2026",
      "sin": "123456789012",
    },
    {
      "month": "February 2026",
      "amount": "₱ 2,900.00",
      "status": "Paid",
      "datePaid": "Feb 19, 2026",
      "sin": "123456789012",
    },
    {
      "month": "January 2026",
      "amount": "₱ 3,100.00",
      "status": "Paid",
      "datePaid": "Jan 12, 2026",
      "sin": "123456789012",
    },
    {
      "month": "December 2025",
      "amount": "₱ 4,100.00",
      "status": "Paid",
      "datePaid": "Dec 14, 2025",
      "sin": "123456789012",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF2F5F8),
      appBar: AppBar(
        title: const Text(
          "Bills & Payments",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color(0xff0057B8),
        elevation: 0,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildHistoryHeader(),
            // Using a Column with mapping instead of ListView.builder
            // inside SingleChildScrollView to avoid layout conflicts.
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 40),
              child: Column(
                children: bills.map((bill) => _buildBillHistoryCard(bill)).toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHistoryHeader() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(25),
      decoration: const BoxDecoration(
        color: Color(0xff0057B8),
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(30)),
      ),
      child: Column(
        children: const [
          Text(
            "Current Outstanding Balance",
            style: TextStyle(color: Colors.white70, fontSize: 14),
          ),
          SizedBox(height: 10),
          Text(
            "₱ 0.00",
            style: TextStyle(color: Colors.white, fontSize: 36, fontWeight: FontWeight.w900),
          ),
          SizedBox(height: 10),
          Text(
            "All bills are currently settled. Thank you!",
            style: TextStyle(color: Colors.white54, fontSize: 12),
          ),
          SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _buildBillHistoryCard(Map<String, String> bill) {
    // Safely extract values with null-aware operators ??
    final String month = bill["month"] ?? "Unknown Month";
    final String sin = bill["sin"] ?? "N/A";
    final String amount = bill["amount"] ?? "₱ 0.00";
    final String datePaid = bill["datePaid"] ?? "N/A";
    final bool isPaid = (bill["status"] ?? "") == "Paid";

    return Container(
      margin: const EdgeInsets.only(top: 15),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xffF8F9FA),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.grey.withOpacity(0.1)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    month,
                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: Color(0xff003D82)),
                  ),
                  const SizedBox(height: 4),
                  Text("SIN: $sin", style: const TextStyle(color: Colors.grey, fontSize: 12)),
                ],
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  color: isPaid ? Colors.green.withOpacity(0.1) : Colors.red.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  isPaid ? "PAID" : "UNPAID",
                  style: TextStyle(
                      color: isPaid ? Colors.green : Colors.red,
                      fontWeight: FontWeight.bold,
                      fontSize: 12
                  ),
                ),
              ),
            ],
          ),
          const Divider(height: 30),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("Amount Paid", style: TextStyle(color: Colors.grey, fontSize: 12)),
                  Text(amount, style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 18)),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  const Text("Payment Date", style: TextStyle(color: Colors.grey, fontSize: 12)),
                  Text(datePaid, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
                ],
              ),
            ],
          ),
          const SizedBox(height: 15),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.receipt_outlined, size: 18),
              label: const Text("VIEW RECEIPT"),
              style: OutlinedButton.styleFrom(
                foregroundColor: const Color(0xff0057B8),
                side: const BorderSide(color: Color(0xff0057B8)),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
              ),
            ),
          )
        ],
      ),
    );
  }
}