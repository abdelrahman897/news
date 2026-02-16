import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:news/model/artical_data_model.dart';
import 'package:news/model/source_data_model.dart';
import 'package:news/services/network_handler/api_constants.dart';
import 'package:news/services/network_handler/end_points.dart';

class NetworkHandler {
  static Future<List<SourceData>> getAllSources(String categoryId,{String language = 'en' }) async {
    try {
      Map<String, dynamic> queryParamrters = {
        "apiKey": ApiConstants.apiKey,
        "category": categoryId,
        "language": language
      };
      final response = await http.get(
        Uri.https(ApiConstants.baseUrl, EndPoints.allSources, queryParamrters),
        /*   Uri.parse(
        "https://newsapi.org/v2/top-headlines/sources?category=business&apiKey=14ecddd533204bb38fda670348067607",
      ),
       */
      );
      if (response.statusCode == 200) {
        var dataSource = jsonDecode(response.body);
        SourceDataModel sourceDataModel = SourceDataModel.fromJson(dataSource);
        return sourceDataModel.sources;
      } else {
        throw Exception("Some Thing Wrong");
      }
    } catch (error) {
      throw Exception("Some Thing Wrong");
    }
  }

  static Future<List<ArticalDataModel>> getAllArticals({
    required String sourceId,
    required int page,
    String language = 'en',
  }) async {
    Map<String, dynamic> queryParameters = {
      'apiKey': ApiConstants.apiKey,
      'sources': sourceId,
      'page': '$page',
      'language': language,
      'pageSize': '10',
    };

    try {
      final response = await http.get(
        Uri.https(ApiConstants.baseUrl, EndPoints.allArticals, queryParameters),
      );
      List<ArticalDataModel> articalsList = [];
      if (response.statusCode == 200) {
        var dataArticals = jsonDecode(response.body);
        for (var artical in dataArticals['articles']) {
          ArticalDataModel articalDataModel = ArticalDataModel.fromJson(
            artical,
          );
          articalsList.add(articalDataModel);
        }
        return articalsList;
      } else {
        var errorBody = jsonDecode(response.body);
        throw Exception(errorBody['message'] ?? "Failed to load sources");
      }
    } catch (error) {
      debugPrint("Articles API Error: $error"); 
      rethrow;
    }
  }

  static Future<List<ArticalDataModel>> searchOfArticals({
    required String textSearch,
    required int page,
    String language = 'en',
  }) async {
    Map<String, dynamic> queryParameters = {
      'apiKey': ApiConstants.apiKey,
      'q': textSearch,
      'page': '$page',
      'language': language,
      'pageSize': '10',
    };
    try {
      final response = await http.get(
        Uri.https(ApiConstants.baseUrl, EndPoints.allArticals, queryParameters),
      );
      List<ArticalDataModel> articalesList = [];
      if (response.statusCode == 200) {
        var articales = jsonDecode(response.body);
        for (var artical in articales['articles']) {
          ArticalDataModel articalDataModel = ArticalDataModel.fromJson(
            artical,
          );
          articalesList.add(articalDataModel);
        }
        return articalesList;
      } else {
        var errorBody = jsonDecode(response.body);
        String errorMessage = errorBody['message'] ?? "Unknown API Error";
        throw Exception(errorMessage);
      }
    } catch (error) {
      debugPrint("Articles API Error: $error"); 
      rethrow;
    }
  }
}
