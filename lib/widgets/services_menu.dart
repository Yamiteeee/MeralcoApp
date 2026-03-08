import 'package:flutter/material.dart';
import '../widgets/colors.dart';
import 'custom_icon.dart';
import 'custom_text.dart';

class ServicesMenu extends StatelessWidget {

  const ServicesMenu({super.key});

  Widget item(IconData icon,String label){

    return Column(
      children: [

        Container(
          padding: const EdgeInsets.all(15),
          decoration: BoxDecoration(
            color: AppColors.secondary,
            borderRadius: BorderRadius.circular(12),
          ),

          child: CustomIcon(
            icon: icon,
            color: Colors.white,
          ),
        ),

        const SizedBox(height:8),

        CustomText(text: label)

      ],
    );
  }

  @override
  Widget build(BuildContext context) {

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal:20),

      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [

          item(Icons.flash_on,"Usage"),
          item(Icons.payment,"Pay"),
          item(Icons.warning,"Outage"),
          item(Icons.support_agent,"Support"),

        ],
      ),
    );
  }
}