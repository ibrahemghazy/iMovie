import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

Color kColor = Color(0xFFA27439);
final apiKey = dotenv.env['TMDB_API_KEY'] ?? '';
