import 'package:flutter/material.dart';

class CountriesList extends StatefulWidget {
  const CountriesList({super.key});

  @override
  State<CountriesList> createState() => _CountriesListState();
}

class _CountriesListState extends State<CountriesList> {
  TextEditingController searchController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.grey.shade900,
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back_rounded,
            color: Colors.white,
          ),
          onPressed: (){
            Navigator.pop(context) ;
          },
        ),
      ),

      body: SafeArea(
        child: Column(
          children: [
            Padding(padding: EdgeInsets.all(8) ,
            child: TextFormField(
              controller: searchController,
              decoration: InputDecoration(
                contentPadding: EdgeInsets.symmetric(horizontal: 20),
                hintText: "Search with Country Name" ,
                hintStyle: TextStyle(
                  color: Colors.grey.shade700
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(50) ,
                  borderSide: BorderSide(width: 3.0) ,
                )
              ),
            ),
            )

          ],
        ),
      ),
    );
  }
}
