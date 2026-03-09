import 'package:flutter/material.dart';
import '../../domain/entities/prediction_result.dart';

class ClassificationResultPage extends StatelessWidget {
  final PredictionResult prediction;

  const ClassificationResultPage({super.key, required this.prediction});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isHealthy = prediction.predictedClass.toLowerCase() == 'healthy';

    return Scaffold(
      appBar: AppBar(title: const Text('Scan Result')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(32),
              decoration: BoxDecoration(
                color: isHealthy ? Colors.green.withValues(alpha: 0.1) : Colors.red.withValues(alpha: 0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(
                isHealthy ? Icons.check_circle : Icons.warning,
                size: 100,
                color: isHealthy ? Colors.green : Colors.red,
              ),
            ),
            const SizedBox(height: 24),
            Text(
              prediction.predictedClass,
              style: theme.textTheme.headlineLarge?.copyWith(
                color: isHealthy ? Colors.green : Colors.red,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Confidence: ${(prediction.confidence * 100).toStringAsFixed(1)}%',
              style: theme.textTheme.titleMedium,
            ),
            const SizedBox(height: 48),
            _buildRecommendationSection(context, isHealthy),
            const SizedBox(height: 48),
            ElevatedButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Done'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRecommendationSection(BuildContext context, bool isHealthy) {
    if (isHealthy) {
      return const Card(
        child: Padding(
          padding: EdgeInsets.all(16.0),
          child: Column(
            children: [
              Text(
                'Keep it up!',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
              ),
              SizedBox(height: 8),
              Text(
                'Your crops look healthy. Continue regular monitoring and ensure proper watering.',
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      );
    }

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const Text(
              'Action Required',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
            const SizedBox(height: 8),
            const Text(
              'Angular Leaf Spot detected. Consider using recommended fungicides and removing infected leaves.',
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            TextButton(
              onPressed: () {},
              child: const Text('View Detailed Recommendations'),
            ),
          ],
        ),
      ),
    );
  }
}
