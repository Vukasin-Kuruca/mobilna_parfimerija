import 'package:flutter/foundation.dart';
import 'package:mobilna_parfimerija/models/perfume.dart';


final ValueNotifier<int> rootTabNotifier = ValueNotifier<int>(0);

class SearchPreset {
  const SearchPreset({this.category, this.family});
  final PerfumeCategory? category;
  final String? family;
}


final ValueNotifier<SearchPreset?> searchPreset =
    ValueNotifier<SearchPreset?>(null);