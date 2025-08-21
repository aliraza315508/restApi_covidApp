import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:restapi_covid_app/Services/app_url.dart';

import '../Models/world_state_model.dart';

class StateServices{
  Future<WorldStateModel> fetchWorldStatesApi ()async{
    final response = await http.get
      (Uri.parse(AppUrl.worldStatesApi));

    if(response.statusCode == 200){
      var data = jsonDecode(response.body);
      return WorldStateModel.fromJson(data) ;
    }
    else{
      throw Exception("Error") ;
    }
  }


  Future<List<dynamic>> countriesListApi ()async{
    final response = await http.get
      (Uri.parse(AppUrl.countriesList));

    if(response.statusCode == 200){
      var data = jsonDecode(response.body);
      return data ;
    }
    else{
      throw Exception("Error") ;
    }
  }

}