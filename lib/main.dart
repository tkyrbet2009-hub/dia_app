import 'package:flutter/material.dart';

void main() {
  runApp(const DiaCloneApp());
}

class DiaCloneApp extends StatelessWidget {
  const DiaCloneApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Дія Clone',
      theme: ThemeData(
        fontFamily: 'Roboto', 
        scaffoldBackgroundColor: const Color(0xFFF3F5F9),
      ),
      home: const MainScreen(),
    );
  }
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;

  final List<Widget> _pages = [
    const FeedScreen(),
    const DocumentsScreen(),
    const DiaAiScreen(),
    const Center(child: Text('Сервіси (в розробці)', style: TextStyle(fontSize: 20))),
    const Center(child: Text('Меню (в розробці)', style: TextStyle(fontSize: 20))),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.black,
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.grey,
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.menu_book_outlined), label: 'Стрічка'),
          BottomNavigationBarItem(icon: Icon(Icons.folder_outlined), label: 'Документи'),
          BottomNavigationBarItem(icon: Icon(Icons.auto_awesome), label: 'Дія.AI'),
          BottomNavigationBarItem(icon: Icon(Icons.bolt), label: 'Сервіси'),
          BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: 'Меню'),
        ],
      ),
    );
  }
}

// ================= СТРІЧКА =================
class FeedScreen extends StatelessWidget {
  const FeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFFBDE3F5), Color(0xFFE0F2E9)],
        ),
      ),
      child: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16.0),
          children: [
            const Text(
              'Привіт, Тімур 👋',
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            const Text('Нові повідомлення', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Замовлені послуги', style: TextStyle(color: Colors.grey)),
                  SizedBox(height: 8),
                  Text('Вітаємо! Ви можете отримати грант на навчання. Для цього перейдіть у ...', style: TextStyle(fontSize: 16)),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(color: const Color(0xFFE8F0F8), borderRadius: BorderRadius.circular(16)),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Незламність', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                      SizedBox(height: 8),
                      Text('Мапа укриттів, Пунктів незламності та\nвідділень Power Banking.'),
                    ],
                  ),
                  CircleAvatar(backgroundColor: Colors.black, child: Icon(Icons.arrow_forward, color: Colors.white)),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildIconButton(Icons.qr_code_scanner, 'Дія\nСканер'),
                _buildIconButton(Icons.shield, 'Військові\nоблігації'),
                _buildIconButton(Icons.person_off, 'Відсутній\nзв\'язок'),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildIconButton(IconData icon, String label) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(color: Colors.black, borderRadius: BorderRadius.circular(16)),
          child: Icon(icon, color: Colors.white, size: 30),
        ),
        const SizedBox(height: 8),
        Text(label, textAlign: TextAlign.center, style: const TextStyle(fontSize: 12)),
      ],
    );
  }
}

// ================= ДОКУМЕНТИ =================
class DocumentsScreen extends StatelessWidget {
  const DocumentsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFFD3C5F3), Color(0xFFE0F2E9), Color(0xFFF9F3D9)],
        ),
      ),
      child: SafeArea(
        child: PageView(
          controller: PageController(viewportFraction: 0.9),
          children: [
            _buildDocumentCard(
              title: 'Паспорт громадянина\nУкраїни',
              name: 'КУРБЕТ\nТІМУР\nОЛЕКСАНДРОВИЧ',
              extraInfo: 'Дата народження:\n19.03.2009\n\nНомер:\n2387342832',
              hasPhoto: true,
            ),
            _buildDocumentCard(
              title: 'Картка платника\nподатків',
              name: 'КУРБЕТ\nТІМУР\nОЛЕКСАНДРОВИЧ',
              extraInfo: 'РНОКПП\n\n3989010997\n\nДата народження:\n19.03.2009',
              hasPhoto: false,
            ),
            _buildDocumentCard(
              title: 'Студентський\nквиток',
              name: 'КУРБЕТ\nТІМУР\nОЛЕКСАНДРОВИЧ',
              extraInfo: 'Номер:\nКВ15704502\n\nДійсний до:\n30.06.2030\n\nФорма навчання:\nденна',
              hasPhoto: true,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDocumentCard({required String title, required String name, required String extraInfo, required bool hasPhoto}) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 40),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.6),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                const SizedBox(height: 20),
                if (hasPhoto)
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 100,
                        height: 130,
                        decoration: BoxDecoration(
                          color: Colors.grey[300],
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Center(child: Icon(Icons.person, size: 50, color: Colors.grey)),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Text(extraInfo, style: const TextStyle(fontSize: 14, height: 1.4)),
                      ),
                    ],
                  )
                else
                  Text(extraInfo, style: const TextStyle(fontSize: 16, height: 1.4)),
              ],
            ),
          ),
          const Spacer(),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 24),
            color: const Color(0xFFA8E6A3),
            child: const Text(
              'о 18:02 | 28.11.2026 • Документ оновлено',
              style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(24.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  name,
                  style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, height: 1.2),
                ),
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: const BoxDecoration(
                    color: Colors.black,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.more_horiz, color: Colors.white, size: 24),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ================= ДІЯ.AI =================
class DiaAiScreen extends StatelessWidget {
  const DiaAiScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      child: const Center(
        child: Text(
          'КОПІЯ',
          style: TextStyle(fontSize: 80, fontWeight: FontWeight.bold, color: Colors.grey),
        ),
      ),
    );
  }
}
