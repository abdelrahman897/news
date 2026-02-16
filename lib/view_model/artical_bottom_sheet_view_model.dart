import 'package:flutter/material.dart';
import 'package:news/model/artical_data_model.dart';
import 'package:url_launcher/url_launcher.dart';

class ArticalBottomSheetViewModel extends ChangeNotifier {
  ArticalDataModel? _selectedArtical;
  ArticalDataModel? get selectedArticle => _selectedArtical;

  void onSelectedArtical(ArticalDataModel artical) {
    _selectedArtical = artical;
    notifyListeners();
  }

  void clearBottomSheet() {
    _selectedArtical = null;
    notifyListeners();
  }

  Future<void> goToArticalDetails(String url) async{
      final Uri urlArtical = Uri.parse(url);
      if(! await launchUrl(urlArtical,mode: LaunchMode.externalApplication)){
        throw Exception("Could not launch $urlArtical");
      }
  }
}
