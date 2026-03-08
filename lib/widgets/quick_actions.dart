import 'package:flutter/material.dart';
import '../widgets/colors.dart';
import 'custom_icon.dart';
import 'custom_text.dart';

class QuickActions extends StatelessWidget {
  const QuickActions({super.key});

  Widget action(IconData icon, String label) {
    return Column(
      children: [

        Container(
          padding: const EdgeInsets.all(15),
          decoration: const BoxDecoration(
            color: AppColors.primary,
            shape: BoxShape.circle,
          ),

          child: CustomIcon(
            icon: icon,
            color: Colors.white,
          ),
        ),

        const SizedBox(height: 8),

        CustomText(text: label, size: 14)

      ],
    );
  }

  @override
  Widget build(BuildContext context) {

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),

      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [

          action(Icons.receipt_long, "Bills"),

          action(Icons.payment, "Pay"),

          action(Icons.report_problem, "Report"),

          action(Icons.person, "Profile"),

        ],
      ),
    );
  }
}