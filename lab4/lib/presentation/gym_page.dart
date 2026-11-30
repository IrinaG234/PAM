import 'package:flutter/material.dart';

import '../domain/fitness.dart';
import 'fitness_widgets.dart';

class GymPage extends StatefulWidget {
  const GymPage({super.key, required this.gym});

  final Gym gym;

  @override
  State<GymPage> createState() => _GymPageState();
}

class _GymPageState extends State<GymPage> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    final gym = widget.gym;
    return Scaffold(
      body: SafeArea(
        child: ListView(
          children: [
            SizedBox(
              height: 290,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  FitnessImage(gym.imageUrl, asset: 'mid_city_gym.jpg'),
                  Positioned(
                    top: 12,
                    left: 12,
                    child: IconButton.filled(
                      tooltip: 'Back',
                      onPressed: () => Navigator.pop(context),
                      style: IconButton.styleFrom(
                        backgroundColor: Colors.black54,
                        foregroundColor: Colors.white,
                      ),
                      icon: const Icon(Icons.arrow_back),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(
                        Icons.star,
                        size: 19,
                        color: Color(0xffffb52e),
                      ),
                      const SizedBox(width: 5),
                      Text('${gym.rating} (${gym.reviewCount} reviews)'),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    gym.name,
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                  const SizedBox(height: 5),
                  Text(
                    gym.location,
                    style: const TextStyle(color: Colors.black54),
                  ),
                  const Divider(height: 26),
                  Text(
                    gym.description,
                    maxLines: _expanded ? null : 2,
                    overflow: _expanded ? null : TextOverflow.ellipsis,
                  ),
                  TextButton(
                    onPressed: () => setState(() => _expanded = !_expanded),
                    child: Text(_expanded ? 'Read less' : 'Read more'),
                  ),
                  const SectionTitle('Amenities'),
                  Wrap(
                    spacing: 12,
                    runSpacing: 8,
                    children: [
                      for (final amenity in gym.amenities)
                        Chip(
                          avatar: Icon(switch (amenity.id) {
                            'showers' => Icons.shower_outlined,
                            'lockers' => Icons.lock_outline,
                            _ => Icons.check,
                          }),
                          label: Text(amenity.label),
                        ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(
        minimum: const EdgeInsets.fromLTRB(20, 10, 20, 12),
        child: Row(
          children: [
            Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Total', style: TextStyle(color: Colors.black54)),
                  Text(
                    gym.price,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
            FilledButton(
              style: FilledButton.styleFrom(
                backgroundColor: fitnessGreen,
                foregroundColor: Colors.black,
                minimumSize: const Size(130, 48),
              ),
              onPressed: gym.canReserve
                  ? () => showDialog<void>(
                      context: context,
                      builder: (context) => AlertDialog(
                        title: Text(gym.reserveLabel),
                        content: const Text(
                          'Demo only. No reservation was sent.',
                        ),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.pop(context),
                            child: const Text('Close'),
                          ),
                        ],
                      ),
                    )
                  : null,
              child: Text(gym.reserveLabel),
            ),
          ],
        ),
      ),
    );
  }
}
