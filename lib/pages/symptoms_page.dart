import 'package:flutter/material.dart';

class SymptomsPage extends StatelessWidget {
  const SymptomsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Peach Tree Symptoms")),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildSymptomSection(
            "1. Brown Rot (Fruit Rot)",
            """
• Flowers dry up and turn brown  
• Sticky gum comes out from twigs  
• Soft brown spots appear on fruits  
• A gray-brown mold grows on infected fruits  
""",
          ),
          _buildSymptomSection(
            "2. Powdery Mildew (White Powder Disease)",
            """
• White powder appears on leaves, buds, and fruits  
• Leaves may curl or twist  
• Fruits lose shine and look dull  
""",
          ),
          _buildSymptomSection(
            "3. Shot Hole Disease (Leaf Hole Disease)",
            """
• Leaves get dark spots which fall out and make holes  
• Fruits may get brown or purple spots  
• Sticky gum may come out from buds or branches  
""",
          ),
          _buildSymptomSection(
            "4. Healthy Tree (No Disease)",
            """
• Green, shiny leaves  
• Clean, smooth, and healthy fruits  
• No signs of spots, bugs, or damage  
""",
          ),
        ],
      ),
    );
  }

  Widget _buildSymptomSection(String title, String symptoms) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 10),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 3,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title,
                style:
                const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            Text(symptoms, style: const TextStyle(fontSize: 15)),
          ],
        ),
      ),
    );
  }
}
