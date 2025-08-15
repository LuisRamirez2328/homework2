import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Teteo-Dex Menu',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF1a1a2e),
        splashColor: Colors.white24,
        highlightColor: Colors.white10,
      ),
      home: const TeteoDexMenu(),
    );
  }
}

class TeteoDexMenu extends StatefulWidget {
  const TeteoDexMenu({super.key});

  @override
  State<TeteoDexMenu> createState() => _TeteoDexMenuState();
}

class _TeteoDexMenuState extends State<TeteoDexMenu>
    with SingleTickerProviderStateMixin {
  String? selectedOption;
  late AnimationController _floatController;

  @override
  void initState() {
    super.initState();
    _floatController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _floatController.dispose();
    super.dispose();
  }

  void handleMenuClick(String option) {
    setState(() {
      selectedOption = option;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Abriste: $option')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final floatAnimation =
    Tween<Offset>(begin: Offset.zero, end: const Offset(0, -0.03))
        .animate(
      CurvedAnimation(parent: _floatController, curve: Curves.easeInOut),
    );

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 32),
              SlideTransition(
                position: floatAnimation,
                child: Column(
                  children: [
                    Stack(
                      clipBehavior: Clip.none,
                      children: [
                        Text(
                          'TETEO-DEX',
                          style: TextStyle(
                            fontSize: 32,
                            fontWeight: FontWeight.bold,
                            foreground: Paint()
                              ..shader = LinearGradient(
                                colors: [Colors.purpleAccent, Colors.purple],
                              ).createShader(
                                  const Rect.fromLTWH(0, 0, 200, 70)),
                          ),
                        ),
                        Positioned(
                          top: 5,
                          right: -35,
                          child: Icon(
                            Icons.emoji_events,
                            color: Colors.amber,
                            size: 32,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      'Tu colección de cartas definitiva',
                      style: TextStyle(color: Colors.white70),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 40),

              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white12,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: Colors.white24),
                ),
                child: Column(
                  children: [
                    TeteoButton(
                      icon: Icons.play_arrow,
                      title: 'JUGAR',
                      description: 'Inicia una nueva partida',
                      gradient: const [Color(0xFF8A82F7), Color(0xFF5A4DFF)],
                      primary: true,
                      onTap: () => handleMenuClick('JUGAR'),
                    ),
                    const SizedBox(height: 12),
                    TeteoButton(
                      icon: Icons.menu_book,
                      title: 'COLECCIÓN',
                      description: 'Explora tus cartas',
                      gradient: const [Color(0xFF2C2C2E), Color(0xFF2C2C2E)],
                      onTap: () => handleMenuClick('COLECCIÓN'),
                    ),
                    const SizedBox(height: 12),
                    TeteoButton(
                      icon: Icons.shopping_bag,
                      title: 'TIENDA',
                      description: 'Compra nuevos paquetes',
                      gradient: const [Color(0xFF2C2C2E), Color(0xFF2C2C2E)],
                      onTap: () => handleMenuClick('TIENDA'),
                    ),
                    const SizedBox(height: 12),
                    TeteoButton(
                      icon: Icons.person,
                      title: 'PERFIL',
                      description: 'Tu progreso y estadísticas',
                      gradient: const [Color(0xFF2C2C2E), Color(0xFF2C2C2E)],
                      onTap: () => handleMenuClick('PERFIL'),
                    ),
                    const SizedBox(height: 12),
                    TeteoButton(
                      icon: Icons.settings,
                      title: 'AJUSTES',
                      description: 'Configuración del juego',
                      gradient: const [Color(0xFF2C2C2E), Color(0xFF2C2C2E)],
                      onTap: () => handleMenuClick('AJUSTES'),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 12),

              if (selectedOption != null)
                Text(
                  'Última acción: $selectedOption',
                  style: const TextStyle(color: Colors.white70),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class TeteoButton extends StatefulWidget {
  final IconData icon;
  final String title;
  final String description;
  final List<Color> gradient;
  final bool primary;
  final VoidCallback onTap;

  const TeteoButton({
    super.key,
    required this.icon,
    required this.title,
    required this.description,
    required this.gradient,
    required this.onTap,
    this.primary = false,
  });

  @override
  State<TeteoButton> createState() => _TeteoButtonState();
}

class _TeteoButtonState extends State<TeteoButton>
    with SingleTickerProviderStateMixin {
  double _scale = 1.0;

  void _onTapDown(TapDownDetails _) => setState(() => _scale = 0.97);
  void _onTapUp(TapUpDetails _) => setState(() => _scale = 1.0);
  void _onTapCancel() => setState(() => _scale = 1.0);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: _onTapDown,
      onTapUp: _onTapUp,
      onTapCancel: _onTapCancel,
      onTap: widget.onTap,
      child: AnimatedScale(
        scale: _scale,
        duration: const Duration(milliseconds: 120),
        child: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            gradient: LinearGradient(colors: widget.gradient),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Colors.white24),
            boxShadow: widget.primary
                ? [
              BoxShadow(
                color: widget.gradient.last.withOpacity(0.6),
                blurRadius: 16,
                spreadRadius: 1,
              ),
            ]
                : null,
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  gradient: LinearGradient(colors: widget.gradient),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: Colors.white24),
                  boxShadow: widget.primary
                      ? [
                    BoxShadow(
                      color: widget.gradient.last.withOpacity(0.6),
                      blurRadius: 16,
                      spreadRadius: 1,
                    ),
                  ]
                      : null,
                ),
                child: Icon(widget.icon, color: Colors.white, size: 24),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.title,
                      style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 16),
                    ),
                    Text(
                      widget.description,
                      style:
                      const TextStyle(color: Colors.white70, fontSize: 12),
                    ),
                  ],
                ),
              ),
              if (widget.primary)
                const Icon(Icons.auto_awesome, color: Colors.amber, size: 20),
            ],
          ),
        ),
      ),
    );
  }
}
