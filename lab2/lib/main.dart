import 'package:flutter/material.dart';

void main() {
  runApp(const FitnessApp());
}

class FitnessApp extends StatelessWidget {
  const FitnessApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Fitness App',

      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFFF7F7F7),
        fontFamily: 'Arial',
        useMaterial3: true,
      ),

      home: const HomePage(),
    );
  }
}

// ============================================================
// HOME PAGE
// ============================================================

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F7F7),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(
            20,
            15,
            20,
            30,
          ),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [

              // ==================================================
              // HEADER
              // ==================================================

              Row(
                children: [

                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,

                      children: const [

                        Text(
                          'Friday, 20 May',
                          style: TextStyle(
                            fontSize: 13,
                            color: Color(0xFF999999),
                          ),
                        ),

                        SizedBox(height: 5),

                        Text(
                          'Good Morning',
                          style: TextStyle(
                            fontSize: 21,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF111111),
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Notification button

                  Container(
                    width: 45,
                    height: 45,

                    decoration: BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,

                      border: Border.all(
                        color: const Color(0xFFE0E0E0),
                      ),
                    ),

                    child: const Icon(
                      Icons.notifications_none,
                      size: 23,
                      color: Color(0xFF222222),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 22),

              // ==================================================
              // TODAY'S CHALLENGE
              // ==================================================

              Container(
                width: double.infinity,

                padding: const EdgeInsets.all(15),

                decoration: BoxDecoration(
                  color: const Color(0xFF111116),
                  borderRadius: BorderRadius.circular(13),
                ),

                child: Row(
                  children: [

                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,

                        children: const [

                          Text(
                            "Today's Challenge",
                            style: TextStyle(
                              color: Color(0xFF999999),
                              fontSize: 12,
                            ),
                          ),

                          SizedBox(height: 5),

                          Text(
                            'Running',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 17,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),

                    // Progress circle

                    Container(
                      width: 50,
                      height: 50,

                      decoration: BoxDecoration(
                        shape: BoxShape.circle,

                        border: Border.all(
                          color: const Color(0xFF20C768),
                          width: 3,
                        ),
                      ),

                      child: const Center(
                        child: Text(
                          '15/20',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 28),

              // ==================================================
              // FEATURED PLAN
              // ==================================================

              Row(
                mainAxisAlignment:
                MainAxisAlignment.spaceBetween,

                children: const [

                  Text(
                    'Featured Plan',
                    style: TextStyle(
                      fontSize: 19,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF111111),
                    ),
                  ),

                  Text(
                    'See All',
                    style: TextStyle(
                      color: Color(0xFF20C768),
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 12),

              // ==================================================
              // MASSIVE UPPER BODY
              //
              // POZA:
              // assets/images/gym_main.jpg
              // ==================================================

              Container(
                width: double.infinity,
                height: 145,

                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15),
                ),

                child: ClipRRect(
                  borderRadius: BorderRadius.circular(15),

                  child: Stack(
                    children: [

                      // IMAGE

                      Positioned.fill(
                        child: Image.asset(
                          'assets/images/gym_main.jpg',

                          fit: BoxFit.cover,
                        ),
                      ),

                      // Dark overlay

                      Positioned.fill(
                        child: Container(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,

                              colors: [
                                Colors.transparent,
                                Colors.black.withOpacity(0.75),
                              ],
                            ),
                          ),
                        ),
                      ),

                      // Text

                      Positioned(
                        left: 15,
                        bottom: 12,

                        child: Column(
                          crossAxisAlignment:
                          CrossAxisAlignment.start,

                          children: [

                            const Text(
                              'Massive Upper Body',

                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 17,
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            const SizedBox(height: 5),

                            const Text(
                              '💪 5 Week   •   4x/week',

                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 11,
                              ),
                            ),

                            const SizedBox(height: 7),

                            Container(
                              padding:
                              const EdgeInsets.symmetric(
                                horizontal: 13,
                                vertical: 7,
                              ),

                              decoration: BoxDecoration(
                                color:
                                const Color(0xFF20C768),
                                borderRadius:
                                BorderRadius.circular(8),
                              ),

                              child: const Text(
                                'Start Now',

                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 11,
                                  fontWeight:
                                  FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 28),

              // ==================================================
              // WORKOUT PROGRAMS
              // ==================================================

              Row(
                mainAxisAlignment:
                MainAxisAlignment.spaceBetween,

                children: const [

                  Text(
                    'Workout Programs',
                    style: TextStyle(
                      fontSize: 19,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF111111),
                    ),
                  ),

                  Text(
                    'See All',
                    style: TextStyle(
                      color: Color(0xFF20C768),
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 12),

              // ==================================================
              // FILTER BUTTONS
              // ==================================================

              SingleChildScrollView(
                scrollDirection: Axis.horizontal,

                child: Row(
                  children: [

                    _filterButton(
                      'All Type',
                      selected: true,
                    ),

                    _filterButton('Pilates'),

                    _filterButton('Cardio'),

                    _filterButton('Boxing'),

                    _filterButton('Yoga'),
                  ],
                ),
              ),

              const SizedBox(height: 14),

              // ==================================================
              // YOGA + ARM STRENGTHENING
              // ==================================================

              Row(
                crossAxisAlignment:
                CrossAxisAlignment.start,

                children: [

                  // ==================================================
                  // YOGA
                  // POZA:
                  // assets/images/yoga.jpg
                  // ==================================================

                  Expanded(
                    child: _workoutCard(
                      imagePath:
                      'assets/images/yoga.jpg',

                      title: 'Yoga',

                      subtitle:
                      '🔥 210 kcal   •   120 min',
                    ),
                  ),

                  const SizedBox(width: 12),

                  // ==================================================
                  // ARM STRENGTHENING
                  // POZA:
                  // assets/images/arm_strength.jpg
                  // ==================================================

                  Expanded(
                    child: _workoutCard(
                      imagePath:
                      'assets/images/arm_strength.jpg',

                      title: 'Arm\nStrengthening',

                      subtitle:
                      '🔥 210 kcal   •   120 min',

                      showPro: true,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 16),

              // ==================================================
              // MID CITY GYM TRAINING
              //
              // POZA:
              // assets/images/mid_city_gym.jpg
              //
              // ACEST CARD VA FI CLICKABIL
              // ==================================================

              GestureDetector(

                onTap: () {

                  // AICI VOM PUNE NAVIGAREA
                  // SPRE PAGINA A DOUA

                  print(
                    'Mid City Gym Training pressed',
                  );
                },

                child: Container(
                  width: double.infinity,
                  height: 180,

                  decoration: BoxDecoration(
                    borderRadius:
                    BorderRadius.circular(15),
                  ),

                  child: ClipRRect(
                    borderRadius:
                    BorderRadius.circular(15),

                    child: Stack(
                      children: [

                        // IMAGE

                        Positioned.fill(
                          child: Image.asset(
                            'assets/images/mid_city_gym.jpg',

                            fit: BoxFit.cover,
                          ),
                        ),

                        // Dark overlay

                        Positioned.fill(
                          child: Container(
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                begin:
                                Alignment.topCenter,

                                end:
                                Alignment.bottomCenter,

                                colors: [
                                  Colors.transparent,
                                  Colors.black
                                      .withOpacity(0.75),
                                ],
                              ),
                            ),
                          ),
                        ),

                        // TEXT

                        Positioned(
                          left: 15,
                          bottom: 15,

                          child: Column(
                            crossAxisAlignment:
                            CrossAxisAlignment.start,

                            children: const [

                              Text(
                                'Mid City Gym Training',

                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 18,
                                  fontWeight:
                                  FontWeight.bold,
                                ),
                              ),

                              SizedBox(height: 5),

                              Text(
                                'California, New York',

                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 10),
            ],
          ),
        ),
      ),
    );
  }

  // ============================================================
  // FILTER BUTTON
  // ============================================================

  static Widget _filterButton(
      String text, {
        bool selected = false,
      }) {
    return Container(
      margin: const EdgeInsets.only(right: 8),

      padding: const EdgeInsets.symmetric(
        horizontal: 15,
        vertical: 9,
      ),

      decoration: BoxDecoration(
        color: selected
            ? const Color(0xFF20C768)
            : Colors.white,

        borderRadius: BorderRadius.circular(10),

        border: Border.all(
          color: selected
              ? const Color(0xFF20C768)
              : const Color(0xFFDCDCDC),
        ),
      ),

      child: Text(
        text,

        style: TextStyle(
          color: selected
              ? Colors.white
              : const Color(0xFF777777),

          fontSize: 12,

          fontWeight: selected
              ? FontWeight.bold
              : FontWeight.normal,
        ),
      ),
    );
  }

  // ============================================================
  // WORKOUT CARD
  // ============================================================

  static Widget _workoutCard({
    required String imagePath,
    required String title,
    required String subtitle,
    bool showPro = false,
  }) {
    return Container(
      height: 170,

      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
      ),

      child: ClipRRect(
        borderRadius: BorderRadius.circular(15),

        child: Stack(
          children: [

            // IMAGE

            Positioned.fill(
              child: Image.asset(
                imagePath,

                fit: BoxFit.cover,
              ),
            ),

            // DARK OVERLAY

            Positioned.fill(
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,

                    colors: [
                      Colors.transparent,
                      Colors.black.withOpacity(0.8),
                    ],
                  ),
                ),
              ),
            ),

            // PRO LABEL

            if (showPro)
              Positioned(
                top: 10,
                right: 10,

                child: Container(
                  padding:
                  const EdgeInsets.symmetric(
                    horizontal: 7,
                    vertical: 4,
                  ),

                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius:
                    BorderRadius.circular(8),
                  ),

                  child: const Text(
                    '♛ Pro',

                    style: TextStyle(
                      color: Color(0xFF20C768),
                      fontSize: 9,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),

            // TEXT

            Positioned(
              left: 12,
              bottom: 12,

              child: Column(
                crossAxisAlignment:
                CrossAxisAlignment.start,

                children: [

                  Text(
                    title,

                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 5),

                  Text(
                    subtitle,

                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 9,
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
}