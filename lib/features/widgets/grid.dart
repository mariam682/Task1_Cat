import 'package:flutter/material.dart';
import 'design_card.dart';

class DesignerGrid extends StatelessWidget {
  const DesignerGrid({super.key});

  final List<Map<String, dynamic>> designers = const [
    {"image": "assets/images/image1.png"},
    {"image": "assets/images/image2.png"},
    {"image": "assets/images/image3.png"},
    {"image": "assets/images/image4.png"},
    {"image": "assets/images/image5.png"},
    {"image": "assets/images/image6.png"},
  ];

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: designers.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        childAspectRatio: 0.65,
      ),
      itemBuilder: (context, index) {
        final designer = designers[index];
        return DesignerCardWidget(imagePath: designer['image']);
      },
    );
  }
}
