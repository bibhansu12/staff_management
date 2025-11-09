import 'package:flutter/material.dart';

class AdminLiveMapPage extends StatelessWidget {
  const AdminLiveMapPage({super.key});
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        margin: const EdgeInsets.all(16),
        height: 300,
        width: double.infinity,
        decoration: BoxDecoration(
          color: Colors.blueGrey.shade50,
          border: Border.all(color: Colors.blueGrey.shade200),
          borderRadius: BorderRadius.circular(12),
        ),
        alignment: Alignment.center,
        child: const Text('Map placeholder\n(we’ll plug Google Maps later)', textAlign: TextAlign.center),
      ),
    );
  }
}