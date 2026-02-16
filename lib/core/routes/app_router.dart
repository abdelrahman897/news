import 'package:flutter/material.dart';
import 'package:news/core/routes/pages_route_name.dart';
import 'package:news/view/home/home_layout.dart';
import 'package:news/view/search/search_view.dart';
import 'package:news/view_model/home_view_model.dart';
import 'package:provider/provider.dart';

import '../../view_model/search_view_model.dart';

abstract class AppRouter {
  static Route<dynamic>? onGenerate(RouteSettings settings) {
    switch (settings.name) {
      case PagesRouteName.homeLayout:
        return MaterialPageRoute(
          builder:
              (context) => ChangeNotifierProvider(
                create: (context) => HomeViewModel(),
                child: const HomeLayout(),
              ),
        );
      case PagesRouteName.searchView:
        return MaterialPageRoute(builder: (context) =>  ChangeNotifierProvider(
          create: (context) => SearchViewModel(),
          child: const  SearchView(),
        ),);
      default:
        return MaterialPageRoute(
          builder:
              (context) => ChangeNotifierProvider(
            create: (context) => HomeViewModel(),
            child: const HomeLayout(),
          ),
        );
    }
  }
}
