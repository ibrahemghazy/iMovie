import 'package:flutter/material.dart';
import 'package:iMovie/constant.dart';

class CustomSearchIcon extends StatelessWidget {
  const CustomSearchIcon({
    super.key,
    this.onChanged,
  });
  final void Function(String)? onChanged;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 5.0),
      child: Container(
        width: 130,
        height: 30,
        // color: Colors.white.withOpacity(0.1),
        child: TextField(
          onChanged: onChanged,
          textAlign: TextAlign.center,
          decoration: InputDecoration(
            enabledBorder: OutlineInputBorder(
              borderSide: BorderSide(
                color: kColor,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderSide: BorderSide(
                color: const Color(0xFFFFFFFF),
              ),
            ),
            hintText: "Search",
            hintStyle: TextStyle(color: kColor),
            suffixIcon: Icon(
              Icons.search,
              color: kColor,
            ),
            contentPadding: EdgeInsets.symmetric(
              vertical: 3,
            ),
          ),
        ),
      ),
    );
  }
}
