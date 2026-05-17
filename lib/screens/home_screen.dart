import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/cheltuiala.dart';
import '../widgets/cheltuiala_card.dart';
import 'add_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  List<Cheltuiala> cheltuieli = [];
  bool seIncarca = true;

  late TabController _tabController;

  DateTime lunaSelectata =
  DateTime(DateTime.now().year, DateTime.now().month);

  String? ziSelectata; // ⭐ NEW

  static const List<String> numeLuni = [
    'Ianuarie',
    'Februarie',
    'Martie',
    'Aprilie',
    'Mai',
    'Iunie',
    'Iulie',
    'August',
    'Septembrie',
    'Octombrie',
    'Noiembrie',
    'Decembrie'
  ];

  static const Map<String, Color> culoriCategorii = {
    'Mâncare': Colors.orange,
    'Transport': Colors.blue,
    'Utilități': Colors.purple,
    'Altele': Colors.teal,
  };

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    incarcaDate();
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  // ================= STORAGE =================

  Future<void> incarcaDate() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonString = prefs.getString('cheltuieli');

    if (jsonString != null) {
      final List list = jsonDecode(jsonString);
      cheltuieli = list.map((e) => Cheltuiala.fromJson(e)).toList();
    }

    setState(() => seIncarca = false);
  }

  Future<void> salveazaDate() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      'cheltuieli',
      jsonEncode(cheltuieli.map((e) => e.toJson()).toList()),
    );
  }

  // ================= SAPTAMANA =================

  DateTime inceputSaptamana(DateTime d) =>
      DateTime(d.year, d.month, d.day - (d.weekday - 1));

  DateTime sfarsitSaptamana(DateTime d) =>
      inceputSaptamana(d).add(const Duration(days: 6));

  List<Cheltuiala> get cheltuieliSaptamana {
    final start = inceputSaptamana(DateTime.now());
    final end = sfarsitSaptamana(DateTime.now());

    List<Cheltuiala> lista = cheltuieli.where((c) {
      return !c.data.isBefore(start) &&
          !c.data.isAfter(end.add(const Duration(days: 1)));
    }).toList()
      ..sort((a, b) => b.data.compareTo(a.data));

    if (ziSelectata == null) return lista;

    return lista.where((c) {
      switch (c.data.weekday) {
        case 1:
          return ziSelectata == 'L';
        case 2:
          return ziSelectata == 'M';
        case 3:
          return ziSelectata == 'Mi';
        case 4:
          return ziSelectata == 'J';
        case 5:
          return ziSelectata == 'V';
        case 6:
          return ziSelectata == 'S';
        case 7:
          return ziSelectata == 'D';
      }
      return false;
    }).toList();
  }

  double get totalSaptamana =>
      cheltuieliSaptamana.fold(0, (s, c) => s + c.suma);

  Map<String, double> get totalPeZile {
    Map<String, double> zile = {
      'L': 0,
      'M': 0,
      'Mi': 0,
      'J': 0,
      'V': 0,
      'S': 0,
      'D': 0,
    };

    for (var c in cheltuieliSaptamana) {
      switch (c.data.weekday) {
        case 1:
          zile['L'] = zile['L']! + c.suma;
          break;
        case 2:
          zile['M'] = zile['M']! + c.suma;
          break;
        case 3:
          zile['Mi'] = zile['Mi']! + c.suma;
          break;
        case 4:
          zile['J'] = zile['J']! + c.suma;
          break;
        case 5:
          zile['V'] = zile['V']! + c.suma;
          break;
        case 6:
          zile['S'] = zile['S']! + c.suma;
          break;
        case 7:
          zile['D'] = zile['D']! + c.suma;
          break;
      }
    }

    return zile;
  }

  // ================= LUNA =================

  List<Cheltuiala> get cheltuieliLuna {
    return cheltuieli.where((c) {
      return c.data.year == lunaSelectata.year &&
          c.data.month == lunaSelectata.month;
    }).toList()
      ..sort((a, b) => b.data.compareTo(a.data));
  }

  double get totalLuna =>
      cheltuieliLuna.fold(0, (s, c) => s + c.suma);

  // ================= NAVIGARE =================

  void lunaAnterioara() {
    setState(() {
      lunaSelectata =
          DateTime(lunaSelectata.year, lunaSelectata.month - 1);
    });
  }

  void lunaUrmatoare() {
    final now = DateTime(DateTime.now().year, DateTime.now().month);

    if (lunaSelectata.isBefore(now)) {
      setState(() {
        lunaSelectata =
            DateTime(lunaSelectata.year, lunaSelectata.month + 1);
      });
    }
  }

  Future<void> deschideAdaugare() async {
    final noua = await Navigator.push<Cheltuiala>(
      context,
      MaterialPageRoute(builder: (_) => AddScreen()),
    );

    if (noua != null) {
      setState(() => cheltuieli.add(noua));
      await salveazaDate();
    }
  }

  Future<void> stergeCheltuiala(Cheltuiala c) async {
    setState(() => cheltuieli.remove(c));
    await salveazaDate();
  }

  // ================= UI =================

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,

      appBar: AppBar(
        elevation: 0,
        centerTitle: true,
        title: const Text(
          'Tracker Cheltuieli',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            letterSpacing: 1.2,
          ),
        ),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: Colors.white,
          labelColor: Colors.white,
          unselectedLabelColor: Colors.white70,
          tabs: const [
            Tab(icon: Icon(Icons.bar_chart), text: 'Săptămânal'),
            Tab(icon: Icon(Icons.calendar_month), text: 'Lunar'),
          ],
        ),
      ),

      floatingActionButton: FloatingActionButton.extended(
        onPressed: deschideAdaugare,
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.add),
        label: const Text('Adaugă'),
      ),

      body: seIncarca
          ? const Center(child: CircularProgressIndicator())
          : TabBarView(
        controller: _tabController,
        children: [
          _tabSaptamanal(),
          _tabLunar(),
        ],
      ),
    );
  }

  // ================= TAB SAPTAMANAL =================

  Widget _tabSaptamanal() {
    double maxVal = totalPeZile.values.fold(0, (a, b) => a > b ? a : b);

    return Column(
      children: [
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(18),
          decoration: const BoxDecoration(
            color: Colors.deepPurple,
            borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(22),
              bottomRight: Radius.circular(22),
            ),
          ),
          child: Column(
            children: [
              const Text(
                'Total săptămână',
                style: TextStyle(color: Colors.white70, fontSize: 15),
              ),
              const SizedBox(height: 6),
              Text(
                '${totalSaptamana.toStringAsFixed(2)} RON',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 20),

        Container(
          margin: const EdgeInsets.symmetric(horizontal: 14),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(18),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: totalPeZile.entries.map((e) {
              double procent = maxVal == 0 ? 0 : e.value / maxVal;

              return GestureDetector(
                onTap: () {
                  setState(() {
                    ziSelectata = ziSelectata == e.key ? null : e.key;
                  });
                },
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Text(e.value.toStringAsFixed(0),
                        style: const TextStyle(fontSize: 11)),
                    const SizedBox(height: 5),
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      width: 26,
                      height: 120 * procent,
                      decoration: BoxDecoration(
                        color: ziSelectata == e.key
                            ? Colors.orange
                            : Colors.deepPurple,
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      e.key,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: ziSelectata == e.key
                            ? Colors.orange
                            : Colors.black,
                      ),
                    ),
                  ],
                ),
              );
            }).toList(),
          ),
        ),

        const SizedBox(height: 15),

        Expanded(
          child: cheltuieliSaptamana.isEmpty
              ? const Center(child: Text('Nu există cheltuieli'))
              : ListView.builder(
            itemCount: cheltuieliSaptamana.length,
            itemBuilder: (context, index) {
              final c = cheltuieliSaptamana[index];
              return CheltuialaCard(
                cheltuiala: c,
                onDelete: () => stergeCheltuiala(c),
                onTap: () {},
              );
            },
          ),
        ),
      ],
    );
  }

  // ================= TAB LUNAR =================

  Widget _tabLunar() {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(18),
          decoration: const BoxDecoration(
            color: Colors.deepPurple,
            borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(22),
              bottomRight: Radius.circular(22),
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              IconButton(
                  onPressed: lunaAnterioara,
                  icon: const Icon(Icons.chevron_left, color: Colors.white)),
              Column(
                children: [
                  Text(
                    '${numeLuni[lunaSelectata.month - 1]} ${lunaSelectata.year}',
                    style: const TextStyle(color: Colors.white70),
                  ),
                  Text(
                    '${totalLuna.toStringAsFixed(2)} RON',
                    style: const TextStyle(
                        color: Colors.white,
                        fontSize: 28,
                        fontWeight: FontWeight.bold),
                  ),
                ],
              ),
              IconButton(
                  onPressed: lunaUrmatoare,
                  icon:
                  const Icon(Icons.chevron_right, color: Colors.white)),
            ],
          ),
        ),

        Expanded(
          child: cheltuieliLuna.isEmpty
              ? const Center(child: Text('Nu există cheltuieli'))
              : ListView.builder(
            itemCount: cheltuieliLuna.length,
            itemBuilder: (context, index) {
              final c = cheltuieliLuna[index];
              return CheltuialaCard(
                cheltuiala: c,
                onDelete: () => stergeCheltuiala(c),
                onTap: () {},
              );
            },
          ),
        ),
      ],
    );
  }
}