import 'package:flutter/material.dart';
import 'package:muslim_app/model/model_compnent.dart';
class Item extends StatelessWidget {
  final ModelItem modelItem;

  const Item({super.key, required this.modelItem});

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    return GestureDetector(
      onTap: modelItem.onTap,
      child: Container(
        width: screenWidth * 0.95,
        height: screenHeight * 0.1,
        child: Row(
          children: [
            Stack(
              alignment: Alignment.center,
              children: [
                Image.asset("assets/images/star_image.png",
                  height: screenHeight * 0.1,
                  width: screenWidth * 0.2,
                 ),
                Text(modelItem.numText.toString()
                ),
              ],
            ),

            Text(modelItem.Entext,
              style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.bold,
                fontSize: screenWidth * 0.04,
              ),

            ),
            Spacer(flex: 1),
            Text(modelItem.Artext,
              style: TextStyle(
                color: Color(0xFF672CBC),
                fontWeight: FontWeight.bold,
                fontSize: screenWidth * 0.05,
              ),

            ),
            SizedBox(width: screenWidth * 0.038),
          ],
        ),

      ),
    );
  }
}