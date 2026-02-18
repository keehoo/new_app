// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:new_app/main.dart';

void main() {
  testWidgets('Some Random Tests', (WidgetTester tester) async {



  });
}


class Boat {

  int? person1W = 0;
  int? person2W = 0;

  Boat(this.person1W, this.person2W);

  bool hasEmptySeat() {
    return person1W == null || person2W == null;
  }

}

class Solution {
  int numRescueBoats(List<int> people, int limit) {

    List<Boat> boats = [];

    for (int i = 0; i < people.length; i++) {

      final personWeight = people[i];
      final remainingWeight = limit - personWeight;


      Boat? boat = boats.firstWhere((boat) => boat.hasEmptySeat());

      if (boat == null) {
        boats.add(Boat(personWeight, null));
      } else {
        if ((boat.person1W ?? 0) - limit <= personWeight) {
          boat.person1W = personWeight;
        } else if
        ((boat.person2W ?? 0) - limit <= personWeight){
          boat.person2W = personWeight;
        } else {
          //no op
        }
      }

    }
    return (boats ?? []).length;
  }
}