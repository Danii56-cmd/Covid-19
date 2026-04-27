import 'package:covid_tracker/widgets/reusable_row.dart';
import 'package:flutter/material.dart';

class DetailsScreen extends StatefulWidget {
  String image;
  String name;
  int totalCases,
      todayCases,
      deaths,
      todayDeaths,
      recovered,
      active,
      critical,
      updated;
  DetailsScreen({
    required this.image,
    required this.name,
    required this.totalCases,
    required this.todayCases,
    required this.deaths,
    required this.todayDeaths,
    required this.recovered,
    required this.active,
    required this.critical,
    required this.updated,
  });

  @override
  State<DetailsScreen> createState() => _DetailsScreenState();
}

class _DetailsScreenState extends State<DetailsScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.name),
        centerTitle: true,
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Stack(
            alignment: Alignment.topCenter,
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 50),
                child: Card(
                  child: Column(
                    children: [
                      SizedBox(height: 50),
                      ReusableRow(
                          title: 'Cases', value: widget.totalCases.toString()),
                      ReusableRow(
                          title: 'Today Cases',
                          value: widget.todayCases.toString()),
                      ReusableRow(
                          title: 'Deaths', value: widget.deaths.toString()),
                      ReusableRow(
                          title: 'Today Deaths',
                          value: widget.todayDeaths.toString()),
                      ReusableRow(
                          title: 'Recovered',
                          value: widget.recovered.toString()),
                      ReusableRow(
                          title: 'Active', value: widget.active.toString()),
                      ReusableRow(
                          title: 'Critical', value: widget.critical.toString()),
                    ],
                  ),
                ),
              ),
              Container(
                height: 100,
                width: 100,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  image: DecorationImage(
                    image: NetworkImage(widget.image),
                  ),
                ),
              )
            ],
          )
        ],
      ),
    );
  }
}
