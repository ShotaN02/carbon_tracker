import 'package:flutter/material.dart';

import '../../core/colors.dart';
import '../../widgets/app_shell.dart';
import '../auth/login_screen.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() =>
      _OnboardingScreenState();
}

class _OnboardingScreenState
    extends State<OnboardingScreen> {

  final controller = PageController();

  int index = 0;

  final pages = const [
    (
      'Track emissions clearly',
      'Monitor transport, food, shopping and energy emissions in a simple visual dashboard.',
      Icons.public
    ),
    (
      'Know your top driver',
      'Identify which lifestyle category produces the highest carbon footprint each month.',
      Icons.bar_chart
    ),
    (
      'Build greener habits',
      'Add activities, review your progress and choose low-carbon alternatives.',
      Icons.eco
    ),
  ];

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: AppShell(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(
              24,
              20,
              24,
              24,
            ),
            child: Column(
              children: [

                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: goLogin,
                    child: const Text('Skip'),
                  ),
                ),

                Expanded(
                  child: PageView.builder(
                    controller: controller,
                    itemCount: pages.length,
                    onPageChanged: (v) {
                      setState(() {
                        index = v;
                      });
                    },
                    itemBuilder: (_, i) {
                      return Column(
                        mainAxisAlignment:
                            MainAxisAlignment.center,
                        children: [

                          Container(
                            width: 170,
                            height: 170,
                            decoration: BoxDecoration(
                              color: AppColors.soft,
                              borderRadius:
                                  BorderRadius.circular(48),
                            ),
                            child: Icon(
                              pages[i].$3,
                              size: 92,
                              color: AppColors.blue,
                            ),
                          ),

                          const SizedBox(height: 34),

                          Text(
                            pages[i].$1,
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontSize: 30,
                              fontWeight: FontWeight.w900,
                              height: 1.05,
                            ),
                          ),

                          const SizedBox(height: 14),

                          Text(
                            pages[i].$2,
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontSize: 16,
                              color: AppColors.muted,
                              height: 1.45,
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                ),

                Row(
                  mainAxisAlignment:
                      MainAxisAlignment.center,
                  children: List.generate(
                    3,
                    (i) => AnimatedContainer(
                      duration: const Duration(
                        milliseconds: 250,
                      ),
                      margin: const EdgeInsets.all(4),
                      width: index == i ? 26 : 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: index == i
                            ? AppColors.blue
                            : AppColors.soft,
                        borderRadius:
                            BorderRadius.circular(99),
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 22),

                SizedBox(
                  width: double.infinity,
                  height: 54,
                  child: FilledButton(
                    onPressed: next,
                    child: Text(
                      index == 2
                          ? 'Get Started'
                          : 'Next',
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void next() {
    if (index == 2) {
      goLogin();
    } else {
      controller.nextPage(
        duration: const Duration(
          milliseconds: 280,
        ),
        curve: Curves.easeOut,
      );
    }
  }

  void goLogin() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => const LoginScreen(),
      ),
    );
  }
}