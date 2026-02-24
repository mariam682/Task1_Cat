import 'package:first_week/features/widgets/categories.dart';
import 'package:first_week/features/widgets/grid.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Good Afternoon,🌙",
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w500,
                  color: Color(0xff484A51),
                ),
              ),
              const Text(
                "Mustafa Magdy",
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: Color(0xff1A1D26),
                ),
              ),
              SizedBox(height: 24),
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(30),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 10,
                      offset: Offset(0, 5),
                    ),
                  ],
                ),
                child: TextField(
                  decoration: InputDecoration(
                    hintText: "Search for designers, categories...",
                    prefixIcon: Icon(Icons.search),
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.symmetric(vertical: 15),
                    hintStyle: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w400,
                      color: Color(0xff2F3542),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 35),
              Text(
                "Categories",
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700),
              ),

              SizedBox(height: 16),

              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    CategoryItem(
                      text: 'Industrial Design',
                      selected: false,
                      onTap: () {},
                    ),
                    CategoryItem(
                      text: 'Interior Design',
                      selected: true,
                      onTap: () {},
                    ),
                    CategoryItem(
                      text: 'Graphic Design',
                      selected: false,
                      onTap: () {},
                    ),
                    CategoryItem(
                      text: 'Creative Design',
                      selected: false,
                      onTap: () {},
                    ),
                  ],
                ),
              ),
              SizedBox(height: 34),
              Row(
                children: [
                  Text(
                    "Top-Rated Designers 🖌️",
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: Color(0xff272727),
                    ),
                  ),
                  Spacer(),
                  TextButton(
                    onPressed: () {},
                    child: Text(
                      "View All",
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                        color: Color(0xff1D61E7),
                      ),
                    ),
                  ),
                  Icon(Icons.arrow_forward, size: 12, color: Color(0xff1D61E7)),
                ],
              ),
              Divider(color: Color(0xffEDEDED), thickness: 1),
              DesignerGrid(),
              SizedBox(height: 34),
              Row(
                children: [
                  Text(
                    "Similar designers 🤝",
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: Color(0xff272727),
                    ),
                  ),
                  Spacer(),
                  TextButton(
                    onPressed: () {},
                    child: Text(
                      "View All",
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                        color: Color(0xff1D61E7),
                      ),
                    ),
                  ),
                  Icon(Icons.arrow_forward, size: 12, color: Color(0xff1D61E7)),
                ],
              ),
              Divider(color: Color(0xffEDEDED), thickness: 1),
              SizedBox(height: 16),
              DesignerGrid(),
            ],
          ),
        ),
      ),
    );
  }
}
