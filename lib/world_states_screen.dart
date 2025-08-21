import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:pie_chart/pie_chart.dart';
import 'package:restapi_covid_app/Models/world_state_model.dart';
import 'package:restapi_covid_app/Services/state_services.dart';
import 'package:restapi_covid_app/countries_list.dart';

class WorldStatesScreen extends StatefulWidget {
  const WorldStatesScreen({super.key});

  @override
  State<WorldStatesScreen> createState() => _WorldStatesScreenState();
}

class _WorldStatesScreenState extends State<WorldStatesScreen>
    with TickerProviderStateMixin{

  StateServices stateServices = StateServices() ;

  late final AnimationController _controller =
  AnimationController(
      duration: const Duration(seconds: 3),
      vsync: this)..repeat() ;

  @override
  void dispose()
  {
    super.dispose() ;
    _controller.dispose() ;
}

final colorList = <Color> [
  const Color(0xff4285F4),
  const Color(0xff1aa260),
  const Color(0xffde5246),
] ;

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      backgroundColor: Colors.grey.shade900,
           body: SafeArea(
               child: Padding
                 (padding: EdgeInsets.all(15.0) ,
           child: Column(
             children: [
               SizedBox(
                 height: MediaQuery.of(context).size.height * 0.01 ,),
             FutureBuilder(
                 future: stateServices.fetchWorldStatesApi(),
                 builder:
                     (context , AsyncSnapshot snapshot){
                   if(!snapshot.hasData){
                     return Expanded(
                       flex: 1,
                       child: SpinKitFadingCircle(
                             color: Colors.white,
                         size: 50.0,
                         controller: _controller,
                       ),
                     ) ;
                   }
                   else{
                     return Column(
                       children: [
                         PieChart(
                           dataMap:  {
                             "Total" :
                             double.parse(snapshot.data!.cases!.toString()),
                             "Recovered" :
                         double.parse(snapshot.data!.recovered!.toString()),
                             "Deaths" :
                             double.parse(snapshot.data!.deaths!.toString()),
                           } ,
                           chartValuesOptions: const ChartValuesOptions(
                             showChartValuesInPercentage: true ,
                           ),
                           chartRadius: MediaQuery.of(context).size.width/3.2,
                           legendOptions: const LegendOptions(
                               legendPosition: LegendPosition.left ,
                               legendTextStyle: TextStyle(
                                   color: Colors.white
                               )
                           ),
                           animationDuration: const Duration(milliseconds: 1200),
                           chartType: ChartType.ring,
                           colorList: colorList,
                         )  ,

                         SizedBox(height:
                         MediaQuery.of(context).size.height*0.08,) ,

                         reusableRow( 'Total Cases', snapshot.data!.cases.toString()),
                         reusableRow( 'Deaths',  snapshot.data!.deaths.toString()),
                         reusableRow( 'Recovered' , snapshot.data!.recovered.toString()),
                         reusableRow( 'Active',  snapshot.data!.active.toString()),
                         reusableRow( 'Critical',  snapshot.data!.critical.toString()),
                         reusableRow( 'Today Deaths',  snapshot.data!.todayDeaths.toString()),
                         reusableRow('Today Recovered',  snapshot.data!.todayRecovered.toString()),
                       ],
                     ) ;
                   }
             }) ,


               SizedBox(height:
               MediaQuery.of(context).size.height*0.07,) ,
               buttonWidget("Track Countries") ,


             ],
           ),
               ) ,
           ),
    );
  }

  Widget reusableRow(String title , String value){
    return  Container(
      padding: EdgeInsets.all(8),
      height: 50,
      decoration: BoxDecoration(
color: Colors.grey.shade800,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(title , style: TextStyle(
              color: Colors.white
            ),) ,
            Text(value.toString() ,style: TextStyle(
                color: Colors.white
            ),) ,
        ],
      ),
    );
  }

  Widget buttonWidget(String value){
    return Container(
      width: MediaQuery.of(context).size.width,
      height: MediaQuery.of(context).size.height *0.05,
      decoration: BoxDecoration(
        color : Color(0xff1aa260) ,
        borderRadius: BorderRadius.circular(10) ,
      ),
      child: Center(
       child: TextButton(
         child: Text(value , style: TextStyle(color: Colors.white),),
         onPressed: (){
           Navigator.push(context, MaterialPageRoute(builder: (context) => CountriesList())) ;
         },
       ),
      ),
    ) ;
  }

}
