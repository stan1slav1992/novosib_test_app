import 'package:flutter/material.dart';

class ServersScreen extends StatefulWidget {
  const ServersScreen({super.key});

  @override
  State<ServersScreen> createState() => _ServersScreenState();
}

class _ServersScreenState extends State<ServersScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  String searchQuery = '';

  final List<Map<String, dynamic>> servers = [
    {'country': 'Германия', 'city': 'Берлин', 'ping': 120, 'flag': '🇩🇪'},
    {'country': 'США', 'city': 'Нью-Йорк', 'ping': 110, 'flag': '🇺🇸'},
    {'country': 'Япония', 'city': 'Токио', 'ping': 140, 'flag': '🇯🇵'},
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final filteredServers = servers
        .where(
          (s) =>
              s['city'].toLowerCase().contains(searchQuery.toLowerCase()) ||
              s['country'].toLowerCase().contains(searchQuery.toLowerCase()),
        )
        .toList();

    return Scaffold(
      backgroundColor: const Color(0xFF0E1621),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 🔙 Кнопка назад
            Padding(
              padding: const EdgeInsets.only(left: 8, top: 8),
              child: IconButton(
                icon: const Icon(
                  Icons.arrow_back_ios_new_rounded,
                  color: Colors.white,
                  size: 20,
                ),
                onPressed: () => Navigator.pop(context),
              ),
            ),

            // 🏷 Заголовок
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                'Точки доступа',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                  fontSize: 22,
                ),
              ),
            ),
            const SizedBox(height: 16),

            // 🔹 TabBar (во всю кнопку)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Container(
                height: 44,
                decoration: BoxDecoration(
                  color: const Color(0xFF1C2333),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: TabBar(
                  controller: _tabController,
                  indicator: BoxDecoration(
                    color: const Color(0xFF007AFF),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  labelColor: Colors.white,
                  unselectedLabelColor: Colors.grey,
                  labelStyle: const TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 15,
                  ),
                  indicatorSize: TabBarIndicatorSize.tab, // ✅ ВО ВСЮ КНОПКУ
                  tabs: const [
                    Tab(text: 'Все'),
                    Tab(text: 'Мои'),
                    Tab(text: 'Избранное'),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),

            // 🔍 Поиск
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Container(
                decoration: BoxDecoration(
                  color: const Color(0xFF1C2333),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: TextField(
                  style: const TextStyle(color: Colors.white),
                  onChanged: (value) => setState(() => searchQuery = value),
                  decoration: const InputDecoration(
                    hintText: 'Поиск сервера...',
                    hintStyle: TextStyle(color: Colors.grey),
                    border: InputBorder.none,
                    prefixIcon: Icon(
                      Icons.search,
                      color: Colors.grey,
                      size: 20,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),

            // 🔑 Кнопка
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF007AFF),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                  onPressed: () {},
                  child: const Text(
                    'Добавить ключ',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),

            // 📋 Список
            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: [
                  _buildList(filteredServers),
                  _buildList(filteredServers),
                  _buildList(filteredServers),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildList(List<Map<String, dynamic>> list) {
    if (list.isEmpty) {
      return const Center(
        child: Text('Нет результатов', style: TextStyle(color: Colors.grey)),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      itemCount: list.length,
      itemBuilder: (context, index) {
        final s = list[index];
        return Container(
          margin: const EdgeInsets.only(bottom: 12),
          decoration: BoxDecoration(
            color: const Color(0xFF1C2333),
            borderRadius: BorderRadius.circular(12),
          ),
          child: ListTile(
            leading: Text(s['flag'], style: const TextStyle(fontSize: 24)),
            title: Text(
              '${s['country']} — ${s['city']}',
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w500,
              ),
            ),
            subtitle: Text(
              '${s['ping']} мс',
              style: const TextStyle(color: Colors.grey),
            ),
            trailing: const Icon(Icons.star_border, color: Colors.white70),
          ),
        );
      },
    );
  }
}
