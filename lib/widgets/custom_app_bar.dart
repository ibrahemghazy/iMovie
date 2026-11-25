import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:iMovie/constant.dart';
import 'package:iMovie/widgets/custom_search_icon.dart';

class CustomAppBar extends StatelessWidget {
  const CustomAppBar({super.key, this.onChanged});
  final void Function(String)? onChanged;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(
        top: 30,
        left: 5,
        right: 10,
        bottom: 20,
      ),
      child: Row(
        // mainAxisAlignment:
        //     MainAxisAlignment.spaceBetween,
        children: [
          Image.asset(
            'assets/logo.JPG',
            width: 30,
          ),
          SizedBox(width: 2),
          Text(
            "Movie App",
            style: GoogleFonts.poppins(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: kColor,
            ),
          ),
          Spacer(),
          CustomSearchIcon(onChanged: onChanged),
        ],
      ),
    );
  }
}
