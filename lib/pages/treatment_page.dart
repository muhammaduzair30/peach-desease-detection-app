import 'package:flutter/material.dart';

class TreatmentPage extends StatelessWidget {
  const TreatmentPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildDiseaseSection(
            "1. Brown Rot (Fruit Rot)",
            symptoms: """
• Flowers dry up and turn brown
• Sticky gum comes out from twigs
• Soft brown spots appear on fruits
• A gray-brown mold grows on infected fruits
""",
            treatment: """
• Cut and throw away infected flowers, fruits, and branches
• Trim trees properly to let air pass through
• Pick up any fruits that fall to the ground
• Remove old, dried-up fruits hanging on the tree
""",
            sprays: """
• Thiophanate-methyl
• Propiconazole
• Difenoconazole
""",
            region: "Khyber Pakhtunkhwa: Chitral, Swat, Shangla, Buner, Dir",
          ),
          _buildDiseaseSection(
            "2. Powdery Mildew (White Powder Disease)",
            symptoms: """
• White powder appears on leaves, buds, and fruits
• Leaves may curl or twist
• Fruits lose shine and look dull
""",
            treatment: """
• Remove infected parts of the plant
• Keep enough space between trees for fresh air
• Don't splash water on leaves while watering
""",
            sprays: """
• Sulfur spray
• Copper-based spray
• Dithane M-45
""",
            region: "Punjab regions",
          ),
          _buildDiseaseSection(
            "3. Shot Hole Disease (Leaf Hole Disease)",
            symptoms: """
• Leaves get dark spots which fall out and make holes
• Fruits may get brown or purple spots
• Sticky gum may come out from buds or branches
""",
            treatment: """
• Spray Bordeaux mixture before rainy season
• Cut and remove infected branches
• Don't water plants from above (no overhead watering)
""",
            sprays: """
• Bordeaux mixture
• Copper sprays
""",
            region: "Peach areas of Khyber Pakhtunkhwa",
          ),
          _buildDiseaseSection(
            "4. Healthy Tree (No Disease)",
            symptoms: """
• Green, shiny leaves
• Clean, smooth, and healthy fruits
• No signs of spots, bugs, or damage
""",
            treatment: """
• Give proper water and fertilizer
• Trim branches on time
• Keep the area around trees clean
• Use protective spray to prevent disease
""",
            sprays: """
• Use general protective sprays (sulfur or copper-based)
""",
            region: "In clean, well-managed orchards",
          ),
          _buildTipsSection(),
        ],
      ),
    );
  }

  Widget _buildDiseaseSection(
    String title, {
    required String symptoms,
    required String treatment,
    required String sprays,
    required String region,
  }) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 10),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title,
                style:
                    const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            _buildSubSection("What you see (Symptoms):", symptoms),
            _buildSubSection("What to do (Treatment):", treatment),
            _buildSubSection("Sprays/Medicines:", sprays),
            _buildSubSection("Where it's common:", region),
          ],
        ),
      ),
    );
  }

  Widget _buildSubSection(String heading, String content) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(heading,
              style:
                  const TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
          const SizedBox(height: 4),
          Text(content, style: const TextStyle(fontSize: 15)),
        ],
      ),
    );
  }

  Widget _buildTipsSection() {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 20),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 3,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Text("Extra Tips for All Farmers",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            SizedBox(height: 10),
            Text("""
• Always spray before rainy season
• Clean the orchard regularly
• Keep diseased trees away from healthy ones
• Don’t water too much or too little
• Ask local agri-experts if unsure
""", style: TextStyle(fontSize: 15)),
          ],
        ),
      ),
    );
  }
}
