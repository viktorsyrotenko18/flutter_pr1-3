import 'package:flutter/material.dart';

void main() => runApp(
    const MaterialApp(debugShowCheckedModeBanner: false, home: TravelScreen()));

class TravelScreen extends StatelessWidget {
  const TravelScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5), // Світло-сірий фон
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 1. Верхній синій блок
          Container(
            padding: const EdgeInsets.fromLTRB(20, 60, 20, 30),
            decoration: const BoxDecoration(
              color: Color(0xFF1A237E), // Темно-синій
              borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(30),
                  bottomRight: Radius.circular(30)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text("Where do you want to travel?",
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 28,
                        fontWeight: FontWeight.bold)),
                const SizedBox(height: 25),
                Row(
                  children: [
                    Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(15)),
                        child:
                            const Icon(Icons.grid_view, color: Colors.white)),
                    const SizedBox(width: 15),
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 15),
                        height: 50,
                        decoration: BoxDecoration(
                            color: Colors.blue[300],
                            borderRadius:
                                BorderRadius.circular(15)), // Блакитний пошук
                        child: const TextField(
                            decoration: InputDecoration(
                                hintText: "Select Destination",
                                hintStyle: TextStyle(color: Colors.white),
                                border: InputBorder.none,
                                suffixIcon: Icon(Icons.keyboard_arrow_down,
                                    color: Colors.white))),
                      ),
                    ),
                    const SizedBox(width: 15),
                    Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(15)),
                        child:
                            const Icon(Icons.search, color: Color(0xFF1A237E))),
                  ],
                ),
              ],
            ),
          ),

          // 2. Блок "Best Deals"
          const Padding(
              padding: EdgeInsets.all(20),
              child: Text("Best Deals",
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold))),
          SizedBox(
            height: 160,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 10),
              children: [
                _buildDealCard("El Cairo", "Egypt", "260"),
                _buildDealCard("London", "England", "330"),
              ],
            ),
          ),

          // 3. Блок "Popular Destinations"
          const Padding(
              padding: EdgeInsets.all(20),
              child: Text("Popular Destinations",
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold))),
          Expanded(
            child: GridView.count(
              crossAxisCount: 2,
              padding: const EdgeInsets.symmetric(horizontal: 20),
              mainAxisSpacing: 15,
              crossAxisSpacing: 15,
              children: [
                _buildPopularCard("Cancun", "Mexico"),
                _buildPopularCard("Santorini", "Greece"),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.black,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: ''),
          BottomNavigationBarItem(icon: Icon(Icons.explore), label: ''),
          BottomNavigationBarItem(icon: Icon(Icons.favorite), label: ''),
          BottomNavigationBarItem(icon: Icon(Icons.settings), label: ''),
        ],
      ),
    );
  }

  // Картка з ціною
  Widget _buildDealCard(String title, String sub, String price) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Container(
        width: 160,
        padding: const EdgeInsets.all(15),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(title,
              style:
                  const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          Text(sub, style: const TextStyle(color: Colors.grey)),
          const Spacer(),
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            const Text("More",
                style:
                    TextStyle(color: Colors.blue, fontWeight: FontWeight.bold)),
            Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                    color: Colors.blue,
                    borderRadius: BorderRadius.circular(10)),
                child: Text("\$$price",
                    style: const TextStyle(
                        color: Colors.white, fontWeight: FontWeight.bold))),
          ]),
        ]),
      ),
    );
  }

  // Картка популярних місць
  Widget _buildPopularCard(String title, String sub) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Column(children: [
        const Expanded(
            child: Icon(Icons.landscape, size: 60, color: Colors.grey)),
        Padding(
            padding: const EdgeInsets.only(bottom: 15),
            child: Column(children: [
              Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
              Text(sub, style: const TextStyle(color: Colors.grey))
            ])),
      ]),
    );
  }
}

