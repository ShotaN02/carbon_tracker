import 'dart:math' as math;
import 'package:flutter/material.dart';

void main() {
  runApp(const CarbonTrackerApp());
}

class CarbonTrackerApp extends StatelessWidget {
  const CarbonTrackerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Carbon Footprint Tracker',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: AppColors.bg,
        fontFamily: 'Roboto',
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.blue,
        ),
      ),
      home: const OnboardingScreen(),
    );
  }
}

class AppColors {
  static const bg = Color(0xFFFBF9F7);
  static const ink = Color(0xFF0B0B0B);
  static const muted = Color(0xFF77736F);

  static const blue = Color(0xFF0300B8);
  static const orange = Color(0xFFFF7A36);
  static const purple = Color(0xFFE988FF);
  static const yellow = Color(0xFFFFC315);
  static const grey = Color(0xFF8F9CA3);

  static const soft = Color(0xFFEDEBE7);
  static const green = Color(0xFFB9E585);
}

class AppShell extends StatelessWidget {
  final Widget child;

  const AppShell({
    super.key,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(
          maxWidth: 430,
        ),
        child: child,
      ),
    );
  }
}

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

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AuthScreen(
      title: 'Welcome back',
      button: 'Login',
      showName: false,
      switchText: 'Create new account',
      onSwitch: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => const RegisterScreen(),
          ),
        );
      },
    );
  }
}

class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AuthScreen(
      title: 'Create account',
      button: 'Register',
      showName: true,
      switchText: 'I already have an account',
      onSwitch: () {
        Navigator.pop(context);
      },
    );
  }
}

class AuthScreen extends StatelessWidget {
  final String title;
  final String button;
  final String switchText;
  final bool showName;
  final VoidCallback onSwitch;

  const AuthScreen({
    super.key,
    required this.title,
    required this.button,
    required this.showName,
    required this.switchText,
    required this.onSwitch,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: AppShell(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 30),

                const Icon(
                  Icons.public,
                  size: 58,
                  color: AppColors.blue,
                ),

                const SizedBox(height: 22),

                Text(
                  title.toUpperCase(),
                  style: const TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.w900,
                    letterSpacing: -.5,
                  ),
                ),

                const SizedBox(height: 8),

                const Text(
                  'Carbon Footprint Tracker helps users understand and reduce daily CO₂e emissions.',
                  style: TextStyle(
                    color: AppColors.muted,
                    height: 1.45,
                  ),
                ),

                const SizedBox(height: 28),

                if (showName) ...[
                  const _Field(
                    label: 'Full name',
                    icon: Icons.person_outline,
                  ),
                  const SizedBox(height: 14),
                ],

                const _Field(
                  label: 'Email address',
                  icon: Icons.email_outlined,
                ),

                const SizedBox(height: 14),

                const _Field(
                  label: 'Password',
                  icon: Icons.lock_outline,
                  obscure: true,
                ),

                const SizedBox(height: 24),

                SizedBox(
                  width: double.infinity,
                  height: 54,
                  child: FilledButton(
                    onPressed: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const HomeScreen(),
                        ),
                      );
                    },
                    child: Text(button),
                  ),
                ),

                Center(
                  child: TextButton(
                    onPressed: onSwitch,
                    child: Text(switchText),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _Field extends StatelessWidget {
  final String label;
  final IconData icon;
  final bool obscure;

  const _Field({
    required this.label,
    required this.icon,
    this.obscure = false,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      obscureText: obscure,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon),
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 16,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selected = 0;

  final screens = const [
    DashboardScreen(),
    CategoryScreen(),
    TransactionsScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: AppShell(
          child: screens[selected],
        ),
      ),

      bottomNavigationBar: NavigationBar(
        selectedIndex: selected,

        onDestinationSelected: (value) {
          setState(() {
            selected = value;
          });
        },

        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Home',
          ),

          NavigationDestination(
            icon: Icon(Icons.pie_chart_outline),
            selectedIcon: Icon(Icons.pie_chart),
            label: 'Explore',
          ),

          NavigationDestination(
            icon: Icon(Icons.receipt_long_outlined),
            selectedIcon: Icon(Icons.receipt_long),
            label: 'Log',
          ),

          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(22, 18, 22, 18),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Header(title: 'COMMONS'),

          const SizedBox(height: 22),

          const Center(
            child: Text(
              'Welcome back, Luna.\nToday is Wednesday, Oct 25.',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 16,
                height: 1.25,
              ),
            ),
          ),

          const SizedBox(height: 14),

          const Center(
            child: EarthBadge(size: 76),
          ),

          const SizedBox(height: 24),

          const SmallCaps('EMISSIONS THIS MONTH'),

          Row(
            children: [
              const Text(
                '1,080',
                style: TextStyle(
                  fontSize: 40,
                  fontWeight: FontWeight.w900,
                  color: AppColors.blue,
                  height: .95,
                ),
              ),

              const SizedBox(width: 5),

              const Text(
                'KG',
                style: TextStyle(
                  fontWeight: FontWeight.w900,
                  color: AppColors.blue,
                ),
              ),

              const SizedBox(width: 4),

              const Icon(
                Icons.info_outline,
                size: 16,
                color: AppColors.blue,
              ),

              const Spacer(),

              _Pill(
                text: '↓ 20% FROM LAST MONTH',
                color: AppColors.green,
              ),
            ],
          ),

          const Text(
            '\$1,234 SPENT',
            style: TextStyle(
              fontWeight: FontWeight.w900,
              fontSize: 13,
            ),
          ),

          const SizedBox(height: 8),

          SizedBox(
            height: 185,
            width: double.infinity,
            child: CustomPaint(
              painter: LineGraphPainter(),
            ),
          ),

          const SizedBox(height: 14),

          Container(
            padding: const EdgeInsets.all(18),

            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(18),

              boxShadow: [
                BoxShadow(
                  color: Colors.black.withAlpha(15),
                  blurRadius: 16,
                  offset: const Offset(0, 8),
                ),
              ],
            ),

            child: Row(
              children: [
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SmallCaps('YOUR TOP CARBON DRIVER'),

                      SizedBox(height: 8),

                      Text(
                        'Last week, the largest contributor to your emissions was Food & Drink.',
                        style: TextStyle(height: 1.3),
                      ),

                      SizedBox(height: 14),

                      Text(
                        'SEE YOUR FOOD & DRINK BREAKDOWN →',
                        style: TextStyle(
                          color: AppColors.muted,
                          fontWeight: FontWeight.w800,
                          fontSize: 11,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(width: 12),

                Stack(
                  clipBehavior: Clip.none,
                  children: [
                    const CategoryIcon(
                      icon: Icons.restaurant,
                      color: AppColors.orange,
                    ),

                    Positioned(
                      right: -8,
                      top: -8,

                      child: Container(
                        width: 22,
                        height: 22,
                        alignment: Alignment.center,

                        decoration: const BoxDecoration(
                          color: Colors.black,
                          shape: BoxShape.circle,
                        ),

                        child: const Text(
                          '5',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 11,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class CategoryScreen extends StatelessWidget {
  const CategoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(22, 18, 22, 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Header(title: 'EMISSIONS BY CATEGORY'),
          const SizedBox(height: 22),

          // Top controls
          Row(
            children: [
              Expanded(
                child: _Pill(
                  text: '📅  OCTOBER 2023',
                  color: AppColors.soft,
                  tall: true,
                ),
              ),
              const SizedBox(width: 10),
              const _SquareButton(icon: Icons.chevron_left),
              const SizedBox(width: 6),
              const _SquareButton(icon: Icons.chevron_right),
            ],
          ),

          const SizedBox(height: 24),

          // Emissions title
          const SmallCaps('EMISSIONS ⓘ'),

          Row(
            children: [
              const Text(
                '1,080',
                style: TextStyle(
                  fontSize: 36,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(width: 6),

              const Text(
                'KG',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w900,
                ),
              ),

              const Spacer(),

              const EarthBadge(size: 64),
            ],
          ),

          const SizedBox(height: 16),

          // Bar graph
          SizedBox(
            height: 170,
            child: CustomPaint(
              painter: BarGraphPainter(),
              child: Container(),
            ),
          ),

          const SizedBox(height: 14),

          // Category filters
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              _Chip(text: 'ALL'),

              CategoryIcon(
                icon: Icons.restaurant,
                color: AppColors.orange,
              ),

              CategoryIcon(
                icon: Icons.public,
                color: AppColors.grey,
              ),

              CategoryIcon(
                icon: Icons.shopping_bag,
                color: AppColors.purple,
              ),

              CategoryIcon(
                icon: Icons.lightbulb,
                color: AppColors.yellow,
              ),
            ],
          ),

          const SizedBox(height: 28),

          const Divider(
            thickness: 2,
            color: Colors.black,
          ),

          const SmallCaps('DETAILED BREAKDOWN'),

          const SizedBox(height: 22),

          const Center(
            child: DonutTotal(),
          ),
        ],
      ),
    );
  }
}

class TransactionsScreen extends StatelessWidget {
  const TransactionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,

      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.blue,
        foregroundColor: Colors.white,
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const CreateEditActivityScreen(),
            ),
          );
        },
        child: const Icon(Icons.add, size: 34),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(22, 18, 22, 18),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Header(title: 'TRANSACTIONS'),

            const SizedBox(height: 26),

            // Filters
            Row(
              children: [
                _Pill(
                  text: '▦ CATEGORY⌄',
                  color: Colors.white,
                ),

                const SizedBox(width: 8),

                _Pill(
                  text: '↕ SORT⌄',
                  color: Colors.white,
                ),
              ],
            ),

            const SizedBox(height: 20),

            const Divider(
              thickness: 2,
              color: Colors.black,
            ),

            // October 22
            const SmallCaps('OCTOBER 22'),

            const SizedBox(height: 8),

            const TransactionTile(
              icon: Icons.shopping_bag,
              color: AppColors.purple,
              title: 'POSHMARK',
              sub: 'Secondhand & Thrift',
              kg: '0 KG',
              money: '\$100',
            ),

            const TransactionTile(
              icon: Icons.public,
              color: AppColors.grey,
              title: 'UBER',
              sub: 'Taxis, Rideshare, & Car Service',
              kg: '10 KG',
              money: '\$60',
              tip:
                  'GREAT JOB, YOU RODE GREEN!\n'
                  'Your cut the footprint of this ride by 50% '
                  'by choosing a green option.',
            ),

            const TransactionTile(
              icon: Icons.restaurant,
              color: AppColors.orange,
              title: 'STARBUCKS',
              sub: 'Coffee, Teas, Cafes, & Bakeries',
              kg: '2 KG',
              money: '\$12',
            ),

            const Divider(
              thickness: 2,
              color: Colors.black,
            ),

            // October 20
            const SmallCaps('OCTOBER 20'),

            const SizedBox(height: 8),

            const TransactionTile(
              icon: Icons.shopping_bag,
              color: AppColors.purple,
              title: 'H&M',
              sub: 'Clothing',
              kg: '30 KG',
              money: '\$120',
              tip:
                  'BUY BETTER, EARN REWARDS\n'
                  'Next time you shop for Clothing, '
                  'try a sustainable brand.',
            ),
          ],
        ),
      ),
    );
  }
}

class CreateEditActivityScreen extends StatelessWidget {
  const CreateEditActivityScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Create / Edit Activity'),
      ),

      body: AppShell(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(22),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'ADD CARBON ACTIVITY',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w900,
                ),
              ),

              const SizedBox(height: 20),

              DropdownButtonFormField(
                initialValue: 'Transport',
                items: [
                  'Transport',
                  'Food & Drink',
                  'Shopping',
                  'Energy',
                  'Waste',
                ]
                    .map(
                      (e) => DropdownMenuItem(
                        value: e,
                        child: Text(e),
                      ),
                    )
                    .toList(),
                onChanged: (_) {},
                decoration: input(
                  'Category',
                  Icons.category_outlined,
                ),
              ),

              const SizedBox(height: 14),

              TextField(
                decoration: input(
                  'Activity name',
                  Icons.edit_outlined,
                ),
              ),

              const SizedBox(height: 14),

              TextField(
                keyboardType: TextInputType.number,
                decoration: input(
                  'Amount / distance / usage',
                  Icons.straighten,
                ),
              ),

              const SizedBox(height: 14),

              TextField(
                keyboardType: TextInputType.number,
                decoration: input(
                  'Estimated CO₂e kg',
                  Icons.cloud_outlined,
                ),
              ),

              const SizedBox(height: 24),

              SizedBox(
                width: double.infinity,
                height: 54,
                child: FilledButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: const Text('Save Activity'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  InputDecoration input(String label, IconData icon) {
    return InputDecoration(
      labelText: label,
      prefixIcon: Icon(icon),
      filled: true,
      fillColor: Colors.white,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(18),
        borderSide: BorderSide.none,
      ),
    );
  }
}

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text(
        'Profile: Luna\n'
        'Goal: reduce monthly footprint by 20%',
        textAlign: TextAlign.center,
        style: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

class Header extends StatelessWidget {
  final String title;

  const Header({
    super.key,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Icon(
          Icons.notifications_none,
          size: 24,
        ),

        Expanded(
          child: Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontWeight: FontWeight.w900,
              letterSpacing: -.2,
            ),
          ),
        ),

        const Icon(
          Icons.person_pin,
          size: 24,
        ),
      ],
    );
  }
}

class SmallCaps extends StatelessWidget {
  final String text;

  const SmallCaps(
    this.text, {
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: const TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w900,
        letterSpacing: .2,
      ),
    );
  }
}

class _Pill extends StatelessWidget {
  final String text;
  final Color color;
  final bool tall;

  const _Pill({
    required this.text,
    required this.color,
    this.tall = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: 14,
        vertical: tall ? 13 : 8,
      ),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(12),
        border: color == Colors.white
            ? Border.all(color: AppColors.soft)
            : null,
      ),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w900,
        ),
      ),
    );
  }
}

class _SquareButton extends StatelessWidget {
  final IconData icon;

  const _SquareButton({
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 44,
      height: 44,
      decoration: BoxDecoration(
        color: AppColors.soft,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Icon(icon),
    );
  }
}

class _Chip extends StatelessWidget {
  final String text;

  const _Chip({
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 62,
      height: 48,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: AppColors.soft,
          width: 3,
        ),
      ),
      child: Text(
        text,
        style: const TextStyle(
          fontWeight: FontWeight.w900,
        ),
      ),
    );
  }
}

class CategoryIcon extends StatelessWidget {
  final IconData icon;
  final Color color;

  const CategoryIcon({
    super.key,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      radius: 20,
      backgroundColor: color,
      child: Icon(
        icon,
        color: Colors.black,
        size: 22,
      ),
    );
  }
}

class EarthBadge extends StatelessWidget {
  final double size;

  const EarthBadge({
    super.key,
    required this.size,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: RadialGradient(
          colors: [
            Colors.white,
            Colors.grey.shade500,
            Colors.black,
          ],
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha((0.18 * 0xFF).round()),
            blurRadius: 8,
          ),
        ],
      ),
    );
  }
}

class LineGraphPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final gridPaint = Paint()
      ..strokeWidth = 1
      ..color = Colors.black12;

    // Grid lines
    for (int i = 0; i < 4; i++) {
      final y = size.height * (i + 1) / 5;

      canvas.drawLine(
        Offset(0, y),
        Offset(size.width, y),
        gridPaint,
      );
    }

    final data = [
      .70,
      .66,
      .62,
      .55,
      .52,
      .43,
      .40,
      .31,
      .24,
      .28,
      .32,
      .12,
    ];

    // Fill area
    final fillPath = Path()
      ..moveTo(0, size.height * .74);

    for (int i = 0; i < data.length; i++) {
      fillPath.lineTo(
        size.width * i / (data.length - 1),
        size.height * data[i],
      );
    }

    fillPath.lineTo(size.width, size.height);
    fillPath.lineTo(0, size.height);
    fillPath.close();

    canvas.drawPath(
      fillPath,
      Paint()..color = AppColors.blue.withAlpha((0.07 * 0xFF).round()),
    );

    // Line graph
    final linePath = Path();

    for (int i = 0; i < data.length; i++) {
      final point = Offset(
        size.width * i / (data.length - 1),
        size.height * data[i],
      );

      if (i == 0) {
        linePath.moveTo(point.dx, point.dy);
      } else {
        linePath.lineTo(point.dx, point.dy);
      }
    }

    canvas.drawPath(
      linePath,
      Paint()
        ..color = AppColors.blue
        ..strokeWidth = 5
        ..style = PaintingStyle.stroke
        ..strokeCap = StrokeCap.round,
    );

    // Last point
    final lastPoint = Offset(
      size.width,
      size.height * data.last,
    );

    canvas.drawCircle(
      lastPoint,
      9,
      Paint()..color = Colors.white,
    );

    canvas.drawCircle(
      lastPoint,
      6,
      Paint()..color = AppColors.blue,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return false;
  }
}

class BarGraphPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final gridPaint = Paint()
      ..color = Colors.black12
      ..strokeWidth = 1;

    // Grid lines
    for (int i = 0; i < 4; i++) {
      final y = 20 + i * 32.0;

      canvas.drawLine(
        Offset(0, y),
        Offset(size.width, y),
        gridPaint,
      );
    }

    final values = [.92, .78, .72, .55, .46, .30];

    final colors = [
      AppColors.orange,
      AppColors.grey,
      AppColors.purple,
      AppColors.yellow,
    ];

    for (int i = 0; i < 6; i++) {
      double x = 36 + i * (size.width - 60) / 5;
      double base = size.height - 28;

      double total = 96 * values[i];
      double start = base;

      for (final color in colors) {
        final height = total / 4;

        canvas.drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromLTWH(
              x,
              start - height,
              22,
              height - 1,
            ),
            const Radius.circular(3),
          ),
          Paint()..color = color,
        );

        start -= height;
      }

      final label = [
        'MAY',
        'JUN',
        'JUL',
        'AUG',
        'SEPT',
        'OCT',
      ][i];

      final textPainter = TextPainter(
        text: TextSpan(
          text: label,
          style: const TextStyle(
            color: AppColors.muted,
            fontSize: 9,
            fontWeight: FontWeight.w800,
          ),
        ),
        textDirection: TextDirection.ltr,
      )..layout();

      textPainter.paint(
        canvas,
        Offset(x - 2, base + 10),
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return false;
  }
}

class DonutTotal extends StatelessWidget {
  const DonutTotal({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 220,
      height: 220,
      child: Stack(
        alignment: Alignment.center,
        children: [
          CustomPaint(
            size: const Size(210, 210),
            painter: DonutPainter(),
          ),

          const Text(
            '1,080\nKG CO₂E',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 34,
              fontWeight: FontWeight.w900,
              height: 1.0,
            ),
          ),
        ],
      ),
    );
  }
}

class DonutPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;

    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 22
      ..strokeCap = StrokeCap.butt;

    double startAngle = -math.pi / 2;

    final segments = [
      (AppColors.orange, .35),
      (AppColors.purple, .18),
      (AppColors.yellow, .17),
      (AppColors.grey, .30),
    ];

    for (final segment in segments) {
      paint.color = segment.$1;

      canvas.drawArc(
        rect.deflate(20),
        startAngle,
        math.pi * 2 * segment.$2,
        false,
        paint,
      );

      startAngle += math.pi * 2 * segment.$2;
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return false;
  }
}

class TransactionTile extends StatelessWidget {
  final IconData icon;
  final Color color;
  final String title;
  final String sub;
  final String kg;
  final String money;
  final String? tip;

  const TransactionTile({
    super.key,
    required this.icon,
    required this.color,
    required this.title,
    required this.sub,
    required this.kg,
    required this.money,
    this.tip,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: const BoxDecoration(
            border: Border(
              top: BorderSide(
                color: Color(0xFFE2DFDA),
              ),
            ),
          ),

          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CategoryIcon(
                icon: icon,
                color: color,
              ),

              const SizedBox(width: 14),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontWeight: FontWeight.w900,
                      ),
                    ),

                    Text(
                      sub,
                      style: const TextStyle(fontSize: 12),
                    ),

                    if (tip != null) ...[
                      const SizedBox(height: 8),

                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: AppColors.soft,
                          borderRadius: BorderRadius.circular(8),
                        ),

                        child: Row(
                          children: [
                            Expanded(
                              child: Text(
                                tip!,
                                style: const TextStyle(
                                  fontSize: 11,
                                  height: 1.25,
                                ),
                              ),
                            ),

                            const Icon(Icons.chevron_right),
                          ],
                        ),
                      ),
                    ],
                  ],
                ),
              ),

              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    kg,
                    style: const TextStyle(
                      fontWeight: FontWeight.w900,
                    ),
                  ),

                  Text(
                    money,
                    style: const TextStyle(fontSize: 12),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}