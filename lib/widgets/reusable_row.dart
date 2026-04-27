import 'package:covid_tracker/constants/app_constnts.dart';
import 'package:flutter/material.dart';

class ReusableRow extends StatelessWidget {
  final String title, value;
  ReusableRow({Key? key, required this.title, required this.value})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 10, right: 10, top: 10, bottom: 05),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Text(title),
              Spacer(),
              Text(value),
            ],
          ),
          SizedBox(height: 5),
          Divider(
            color: AppConstants.color1,
            thickness: 1,
          ),
        ],
      ),
    );
  }
}
