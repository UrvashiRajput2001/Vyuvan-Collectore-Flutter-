import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:vyuvan_collector/app/components/values/colors.dart';

class LoanEmiCard extends StatelessWidget {
  final String name;
  final String loanId;
  final String amount;
  final String startDate;
  final String duration;
  final String frequency;


   LoanEmiCard({
    required this.name,
    required this.loanId,
    required this.amount,
    required this.startDate,
    required this.duration,
     required this.frequency
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: cardSecColor,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.only(top: 5), // Add top padding to prevent overlap with status badge
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Left icon
            const CircleAvatar(
              radius: 22,
              backgroundColor: circleColor,
              backgroundImage: AssetImage("assets/images/personal_loan.png"), // replace with your asset
            ),
            const SizedBox(width: 12),
            // Text content
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Top row title and amount
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                       Text(
                       name,
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
                      ),
                      Text(
                        amount,
                        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
                      ),
                    ],
                  ),
                  Divider(height: 1,color: greencolor,),
                  const SizedBox(height: 6),
                  Text(
                    loanId,
                    style: const TextStyle(color: Colors.white70, fontSize: 13),
                  ),
                  Text(
                    "Active on $duration of $frequency",
                    style: const TextStyle(color: Colors.white70, fontSize: 13),
                  ),

                ],
              ),
            )
          ],
        ),
      ),
    );
  }



}