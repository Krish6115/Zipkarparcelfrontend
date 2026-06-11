import 'package:flutter/material.dart';
import 'package:user_side/core/theme/app_theme.dart';

class FaqScreen extends StatelessWidget {
  const FaqScreen({super.key});

  // Dummy data for FAQs
  final List<Map<String, String>> faqs = const [
    {
      'question': 'How do I track my parcel?',
      'answer':
          'You can track your parcel in real-time from the "Track" tab on the main screen. You will need your tracking ID provided upon order confirmation.'
    },
    {
      'question': 'What items are prohibited?',
      'answer':
          'You cannot send illegal substances, flammable items, explosives, or any items restricted by local law. Please check our detailed guidelines for a full list.'
    },
    {
      'question': 'How is the delivery fee calculated?',
      'answer':
          'The delivery fee is calculated based on the distance between the pickup and delivery locations, the weight of the parcel, and the selected delivery speed.'
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        title: const Text(
          'FAQs',
          style: TextStyle(
            color: AppTheme.secondaryColor,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        backgroundColor: Colors.white,
        elevation: 1,
        iconTheme: const IconThemeData(color: AppTheme.secondaryColor),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16.0),
        itemCount: faqs.length,
        itemBuilder: (context, index) {
          final faq = faqs[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 12.0),
            elevation: 3,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            child: ExpansionTile(
              tilePadding:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              collapsedBackgroundColor: Colors.white,
              backgroundColor: Colors.white,
              title: Text(
                faq['question']!,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: AppTheme.primaryColor,
                  fontSize: 16,
                ),
              ),
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 16.0, vertical: 12.0),
                  child: Text(
                    faq['answer']!,
                    style: const TextStyle(
                      fontSize: 14,
                      color: Colors.black87,
                      height: 1.4,
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
