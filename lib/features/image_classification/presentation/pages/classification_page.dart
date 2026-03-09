import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:angular_leaf_app/shared/localization/app_localizations.dart';
import 'package:go_router/go_router.dart';
import 'package:angular_leaf_app/core/di/injection.dart';
import '../bloc/image_classification_bloc.dart';

class ClassificationPage extends StatefulWidget {
  const ClassificationPage({super.key});

  @override
  State<ClassificationPage> createState() => _ClassificationPageState();
}

class _ClassificationPageState extends State<ClassificationPage> {
  final ImagePicker _picker = ImagePicker();

  Future<void> _onPickImage(ImageSource source, BuildContext context) async {
    final XFile? image = await _picker.pickImage(source: source);
    if (image != null && mounted) {
      if (!context.mounted) return;
      context.read<ImageClassificationBloc>().add(
        ClassifyImageRequested(imagePath: image.path),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return BlocProvider(
      create: (context) => sl<ImageClassificationBloc>(),
      child: Scaffold(
        appBar: AppBar(title: Text(l10n.appTitle)),
        body: BlocListener<ImageClassificationBloc, ImageClassificationState>(
          listener: (context, state) {
            if (state is ImageClassificationSuccess) {
              context.push('/classification-result', extra: state.prediction);
            } else if (state is ImageClassificationFailure) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(state.message)),
              );
            }
          },
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Icon(Icons.eco, size: 100, color: Colors.green),
                const SizedBox(height: 40),
                Text(
                  'Scan your crops',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                const SizedBox(height: 16),
                const Text(
                  'Capture or upload an image of the leaf to detect Angular Leaf Spot.',
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 48),
                BlocBuilder<ImageClassificationBloc, ImageClassificationState>(
                  builder: (context, state) {
                    if (state is ImageClassificationLoading) {
                      return const Center(child: CircularProgressIndicator());
                    }
                    return Column(
                      children: [
                        ElevatedButton.icon(
                          onPressed: () => _onPickImage(ImageSource.camera, context),
                          icon: const Icon(Icons.camera_alt),
                          label: Text(l10n.captureImage),
                          style: ElevatedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 32),
                          ),
                        ),
                        const SizedBox(height: 16),
                        OutlinedButton.icon(
                          onPressed: () => _onPickImage(ImageSource.gallery, context),
                          icon: const Icon(Icons.photo_library),
                          label: Text(l10n.uploadImage),
                          style: OutlinedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 32),
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
