import 'package:flutter/material.dart';

class FitnessPage extends StatelessWidget {
  const FitnessPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: SafeArea(
        child: Column(
          children: [

            //poza de sus

            SizedBox(
              height: 300,
              width: double.infinity,

              child: Stack(
                children: [

                  Positioned.fill(
                    child: Image.asset(
                      'assets/images/mid_city_gym.jpg',
                      fit: BoxFit.cover,
                    ),
                  ),

                  // BUTON BACK

                  Positioned(
                    top: 15,
                    left: 15,

                    child: GestureDetector(
                      onTap: () {
                        Navigator.pop(context);
                      },

                      child: Container(
                        width: 45,
                        height: 45,

                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.85),
                          shape: BoxShape.circle,
                        ),

                        child: const Icon(
                          Icons.arrow_back,
                          color: Colors.black,
                        ),
                      ),
                    ),
                  ),

                  // BUTON MORE

                  Positioned(
                    top: 15,
                    right: 15,

                    child: Container(
                      width: 45,
                      height: 45,

                      decoration: BoxDecoration(
                        color: Colors.black.withOpacity(0.25),
                        shape: BoxShape.circle,
                      ),

                      child: const Icon(
                        Icons.more_vert,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // continut

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(
                  20,
                  20,
                  20,
                  30,
                ),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [

                    //ratingul cu 4.5

                    Row(
                      children: const [

                        Icon(
                          Icons.star,
                          color: Color(0xFFFFB52E),
                          size: 18,
                        ),

                        SizedBox(width: 5),

                        Text(
                          '4.5',
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        SizedBox(width: 4),

                        Text(
                          '(1,232 reviews)',
                          style: TextStyle(
                            fontSize: 13,
                            color: Color(0xFF999999),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 10),

                    //titlu

                    const Text(
                      'Mid City Gym Training',
                      style: TextStyle(
                        fontSize: 23,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF111111),
                      ),
                    ),

                    const SizedBox(height: 7),

                    // locatie

                    const Text(
                      'California, New York',
                      style: TextStyle(
                        fontSize: 13,
                        color: Color(0xFF999999),
                      ),
                    ),

                    const SizedBox(height: 16),

                    // LINE

                    Container(
                      height: 1,
                      width: double.infinity,
                      color: const Color(0xFFE5E5E5),
                    ),

                    const SizedBox(height: 16),

                    // descriere

                    const Text(
                      'Lorem ipsum dolor sit amet consectetur. '
                          'Blandit vitae augue eros laoreet quam '
                          'sollicitudin. Duis non eu habitant vel nisl '
                          'neque et amet tellus...',
                      style: TextStyle(
                        fontSize: 14,
                        color: Color(0xFF888888),
                        height: 1.6,
                      ),
                    ),

                    const SizedBox(height: 3),

                    const Text(
                      'Read more',
                      style: TextStyle(
                        fontSize: 13,
                        color: Color(0xFF20C768),
                        fontWeight: FontWeight.w500,
                      ),
                    ),

                    const SizedBox(height: 22),

                    // partea cu amenities

                    const Text(
                      'Amenities',
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF222222),
                      ),
                    ),

                    const SizedBox(height: 12),

                    Row(
                      children: [

                        Expanded(
                          child: _amenity(
                            icon: Icons.shower_outlined,
                            text: 'Showers',
                          ),
                        ),

                        const SizedBox(width: 10),

                        Expanded(
                          child: _amenity(
                            icon: Icons.door_sliding_outlined,
                            text: 'Lockers',
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 10),

                    Row(
                      children: [

                        Expanded(
                          child: _amenity(
                            icon: Icons.fitness_center,
                            text: 'Gym Equipment',
                          ),
                        ),

                        const SizedBox(width: 10),

                        Expanded(
                          child: _amenity(
                            icon: Icons.wifi,
                            text: 'Free Wi-Fi',
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            // butonul cu reserv

            Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(
                20,
                12,
                20,
                15,
              ),

              decoration: BoxDecoration(
                color: Colors.white,

                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.08),
                    blurRadius: 10,
                    offset: const Offset(0, -3),
                  ),
                ],
              ),

              child: Row(
                children: [

                  // PRICE

                  Expanded(
                    child: Column(
                      crossAxisAlignment:
                      CrossAxisAlignment.start,

                      children: const [

                        Text(
                          'Total',
                          style: TextStyle(
                            fontSize: 12,
                            color: Color(0xFF999999),
                          ),
                        ),

                        SizedBox(height: 4),

                        Text(
                          '\$69.00 /week',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF111111),
                          ),
                        ),
                      ],
                    ),
                  ),

                  // RESERVE BUTTON

                  SizedBox(
                    width: 135,
                    height: 50,

                    child: ElevatedButton(
                      onPressed: () {

                        // AICI PUTEM ADAUGA
                        // ACȚIUNEA PENTRU RESERVE

                      },

                      style: ElevatedButton.styleFrom(
                        backgroundColor:
                        const Color(0xFF20C768),

                        foregroundColor: Colors.white,

                        elevation: 0,

                        shape: RoundedRectangleBorder(
                          borderRadius:
                          BorderRadius.circular(10),
                        ),
                      ),

                      child: const Text(
                        'Reserve',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  //amenity

  static Widget _amenity({
    required IconData icon,
    required String text,
  }) {
    return Container(
      height: 50,

      padding: const EdgeInsets.symmetric(
        horizontal: 12,
      ),

      decoration: BoxDecoration(
        color: const Color(0xFFF7F8FA),

        border: Border.all(
          color: const Color(0xFFE1E3E6),
        ),

        borderRadius: BorderRadius.circular(8),
      ),

      child: Row(
        children: [

          Icon(
            icon,
            size: 20,
            color: const Color(0xFF888888),
          ),

          const SizedBox(width: 8),

          Expanded(
            child: Text(
              text,

              style: const TextStyle(
                color: Color(0xFF888888),
                fontSize: 12,
              ),
            ),
          ),
        ],
      ),
    );
  }
}