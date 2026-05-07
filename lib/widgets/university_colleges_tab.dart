import 'package:flutter/material.dart';
import 'college_item_card.dart';

class CollegesTab extends StatelessWidget {
  const CollegesTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          CollegeCard(
            title: 'كلية الهندسة',
            price: '180,000 EGP',
            icon: Icons.settings_outlined,
            isExpanded: true,
            onTap: () {},
          ),
          const SizedBox(height: 16),
          CollegeCard(
            title: 'كلية إدارة الأعمال',
            price: '140,000 EGP',
            icon: Icons.business_center_outlined,
            onTap: () {},
          ),
          const SizedBox(height: 16),
          CollegeCard(
            title: 'كلية الصيدلة',
            price: '165,000 EGP',
            icon: Icons.science_outlined,
            onTap: () {},
          ),
          const SizedBox(height: 16),
          CollegeCard(
            title: 'كلية الحاسبات والمعلومات',
            price: '120,000 EGP',
            icon: Icons.computer_outlined,
            onTap: () {},
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}
