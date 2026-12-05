import 'package:flutter/material.dart';
import 'package:responsive_dash_board/widgets/custom_buttom.dart';
import 'package:responsive_dash_board/widgets/title_text_field.dart';

class QuickInvoiceForm extends StatelessWidget {
  const QuickInvoiceForm({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: TitleTextField(
                hint: 'type customer Name',
                title: 'Customer Name',
              ),
            ),
            SizedBox(width: 16),
            Expanded(
              child: TitleTextField(
                hint: 'type customer email',
                title: 'Customer Email',
              ),
            ),
          ],
        ),
        SizedBox(height: 30),
        Row(
          children: [
            Expanded(
              child: TitleTextField(
                hint: 'type customer Name',
                title: 'Customer Name',
              ),
            ),
            SizedBox(width: 16),
            Expanded(
              child: TitleTextField(
                hint: 'type customer email',
                title: 'Customer Email',
              ),
            ),
          ],
        ),
        SizedBox(height: 24),
        Row(
          children: [
            Expanded(
              child: CustomButtom(
                title: 'Send Money',
                backGroundColor: Colors.white,
                textColor: Color(0xff4DB7F2),
              ),
            ),
            SizedBox(width: 24),
            Expanded(child: CustomButtom(title: 'Send Money')),
          ],
        ),
      ],
    );
  }
}
