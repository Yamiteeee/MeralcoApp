import 'package:flutter/material.dart';
import '../widgets/colors.dart';
import 'custom_button.dart';
import 'custom_text.dart';

class BillCard extends StatelessWidget {

  const BillCard({super.key});

  @override
  Widget build(BuildContext context) {

    return Container(

      margin: const EdgeInsets.symmetric(horizontal: 20),

      padding: const EdgeInsets.all(20),

      decoration: BoxDecoration(
          color: AppColors.card,
          borderRadius: BorderRadius.circular(15),
          boxShadow: const [
            BoxShadow(
              blurRadius: 8,
              color: Colors.black12,
            )
          ]
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          const CustomText(
            text: "Service ID",
            size: 14,
            color: Colors.grey,
          ),

          const CustomText(
            text: "1234 5678 901",
            weight: FontWeight.bold,
            size: 18,
          ),

          const SizedBox(height: 15),

          const CustomText(
            text: "Current Bill",
            color: Colors.grey,
          ),

          const CustomText(
            text: "₱ 3,450.25",
            size: 32,
            weight: FontWeight.bold,
          ),

          const SizedBox(height: 10),

          const CustomText(
            text: "Due Date: April 20",
            color: Colors.red,
          ),

          const SizedBox(height: 20),

          CustomButton(
            text: "Pay Bill",
            onPressed: (){
              ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Pay Bill Clicked"))
              );
            },
          )

        ],
      ),
    );
  }
}