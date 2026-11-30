import 'package:flutter/material.dart';

const fitnessGreen = Color(0xff19bf58);

class FitnessImage extends StatelessWidget {
  const FitnessImage(this.url, {super.key, this.asset});

  final String url;
  final String? asset;

  @override
  Widget build(BuildContext context) {
    final local = asset;
    return local == null
        ? Image.network(
            url,
            fit: BoxFit.cover,
            errorBuilder: (_, _, _) => const ColoredBox(
              color: Color(0xff252b32),
              child: Center(
                child: Icon(Icons.fitness_center, color: Colors.white54),
              ),
            ),
          )
        : Image.asset('assets/images/$local', fit: BoxFit.cover);
  }
}

class PhotoCard extends StatelessWidget {
  const PhotoCard({
    super.key,
    required this.url,
    this.asset,
    required this.child,
  });

  final String url;
  final String? asset;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: const Color(0xff17191e),
      borderRadius: BorderRadius.circular(14),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        fit: StackFit.expand,
        children: [
          FitnessImage(url, asset: asset),
          const DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Color(0x28000000), Color(0xe6000000)],
              ),
            ),
          ),
          child,
        ],
      ),
    );
  }
}

class SectionTitle extends StatelessWidget {
  const SectionTitle(this.title, {super.key});

  final String title;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(top: 22, bottom: 10),
    child: Text(title, style: Theme.of(context).textTheme.titleLarge),
  );
}
