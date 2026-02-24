import 'package:flutter/material.dart';

class CategoryItem extends StatelessWidget {
  final String text;
  final bool selected;
  final VoidCallback onTap;

  const CategoryItem({
    super.key,
    required this.text,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 10),
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          height: 39,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          decoration: BoxDecoration(
            color: selected
                ? const Color(0xff1D61E7).withOpacity(0.1)
                : Colors.white,
            borderRadius: BorderRadius.circular(25),
            border: Border.all(
              color: selected
                  ? const Color(0xff1D61E7)
                  : const Color(0xffC6C6C6),
            ),
          ),
          alignment: Alignment.center,
          child: Text(
            text,
            style: TextStyle(
              color: selected
                  ? const Color(0xff1D61E7)
                  : const Color(0xff2F3542),
              fontSize: 12,
              fontWeight: FontWeight.w400,
            ),
          ),
        ),
      ),
    );
  }
}
