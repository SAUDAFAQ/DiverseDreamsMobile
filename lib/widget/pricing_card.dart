import 'package:flutter/material.dart';

class PricingCard extends StatelessWidget {
  final String plan;
  final String price;
  final List<String> features;
  final VoidCallback onPressed;

  const PricingCard({
    super.key,
    required this.plan,
    required this.price,
    required this.features,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(8.0),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: <Widget>[
            Text(plan,
                style:
                    const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            Text(price,
                style:
                    const TextStyle(fontSize: 20, fontWeight: FontWeight.w400)),
            const SizedBox(height: 10),
            ...features.map((feature) => ListTile(
                  leading: feature.contains('Not Available')
                      ? const Icon(Icons.close, color: Colors.red)
                      : const Icon(Icons.check, color: Colors.green),
                  title: Text(feature),
                )),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: onPressed,
              child: const Text('Get Started'),
            ),
          ],
        ),
      ),
    );
  }
}

class PricingCard2 extends StatelessWidget {
  final String plan;
  final String price;
  final List<String> features;
  final VoidCallback onPressed;

  const PricingCard2({
    super.key,
    required this.plan,
    required this.price,
    required this.features,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(8.0),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: <Widget>[
            Text(plan,
                style:
                    const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            Text(price,
                style:
                    const TextStyle(fontSize: 20, fontWeight: FontWeight.w400)),
            const SizedBox(height: 10),
            ...features.map((feature) => ListTile(
                  leading: feature.contains('Not Available')
                      ? const Icon(Icons.close, color: Colors.red)
                      : const Icon(Icons.check, color: Colors.green),
                  title: Text(feature),
                )),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: onPressed,
              child: const Text('Get Started'),
            ),
          ],
        ),
      ),
    );
  }
}
