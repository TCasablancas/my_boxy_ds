import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:my_boxy_ds/components/labels/mb_price_product_detail.dart';

void main() {
  final cases = <double, (String, String)>{
    0.5: ('0', ',50'),
    999.9: ('999', ',90'),
    999.999: ('1.000', ',00'),
    1107.5: ('1.107', ',50'),
    12345: ('12.345', ',00'),
    123456.78: ('123.456', ',78'),
    1234567.89: ('1.234.567', ',89'),
  };

  for (final MapEntry(key: price, value: (integer, cents)) in cases.entries) {
    testWidgets('$price sai como $integer$cents', (tester) async {
      await tester.pumpWidget(MaterialApp(home: Scaffold(body: MBPriceProductDetail(price: price))));

      expect(find.text(integer), findsOneWidget);
      expect(find.text(cents), findsOneWidget);
    });
  }
}
