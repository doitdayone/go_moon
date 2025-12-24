import 'package:flutter/material.dart';

class CustomDropdownButtonClass extends StatelessWidget {
  final List<String> values;
  final double width;
  final String value;
  final ValueChanged<String?> onChanged;

  const CustomDropdownButtonClass({
    super.key,
    required this.values,
    required this.width,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      padding: EdgeInsets.symmetric(horizontal: width * 0.05),
      decoration: BoxDecoration(
        color: const Color.fromRGBO(53, 53, 53, 1),
        borderRadius: BorderRadius.circular(10),
      ),
      child: DropdownButton<String>(
        underline: Container(),
        value: value,
        dropdownColor: const Color.fromRGBO(53, 53, 53, 1),
        style: const TextStyle(color: Colors.white, fontSize: 20),
        borderRadius: BorderRadius.circular(10),
        onChanged: onChanged,
        items: values.map<DropdownMenuItem<String>>((String value) {
          return DropdownMenuItem<String>(value: value, child: Text(value));
        }).toList(),
      ),
    );
  }
}
