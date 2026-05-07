import 'package:flutter/material.dart';
import 'university_fact_card.dart';

class OverviewTab extends StatelessWidget {
  const OverviewTab({super.key});
  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'عن الجامعة',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Color(0xFF004D40),
            ),
          ),
          SizedBox(height: 12),
          Text(
            'من أعرق وأهم الجامعات المصرية والعربية، مؤسسة تعليمية وبحثية ضخمة تتميز بتقديم برامج أكاديمية شاملة في مختلف التخصصات العلمية والأدبية، ولها تاريخ حافل في تخريج قادة ومفكرين وعلماء.',
            style: TextStyle(color: Colors.black87, height: 1.6, fontSize: 15),
          ),
          SizedBox(height: 28),
          Text(
            'أرقام وحقائق',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Color(0xFF004D40),
            ),
          ),
          SizedBox(height: 16),
          Row(
            children: [
              FactCard(icon: Icons.emoji_events_outlined, title: 'التصنيف العالمي', value: '350 - 400'),
              SizedBox(width: 12),
              FactCard(icon: Icons.calendar_today_outlined, title: 'سنة التأسيس', value: '1908'),
              SizedBox(width: 12),
              FactCard(icon: Icons.people_outline, title: 'عدد الطلاب', value: '260,000'),
            ],
          ),
        ],
      ),
    );
  }
}
