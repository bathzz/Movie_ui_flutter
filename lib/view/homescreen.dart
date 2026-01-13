import 'package:flutter/material.dart';
import 'package:movie/model/colors.dart';
import 'package:movie/view/detailscreen.dart';

class HomeScreen extends StatefulWidget {
  HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedCategory = 0;
  int _selectedBottomNav = 0;
  int _currentBanner = 0;

  PageController _pageController = PageController();

  void _onItemTapped(int index) {
    setState(() => _selectedBottomNav = index);
  }

  final _lstImagesMovies = [
    'https://media.themoviedb.org/t/p/w220_and_h330_face/uWpG7GqfKGQqX4YMAo3nv5OrglV.jpg',
    'https://media.themoviedb.org/t/p/w220_and_h330_face/tEv842Nd5uMSavURG4aQO1pNtst.jpg',
    'https://media.themoviedb.org/t/p/w220_and_h330_face/pv5WNnLUo7mpT8k901Lo8UovrqI.jpg',
  ];

  final _listMovies = [
    'https://media.themoviedb.org/t/p/w220_and_h330_face/4S2gS1mECZ5wDRBVAZE6KWmJHI3.jpg',
    'https://media.themoviedb.org/t/p/w220_and_h330_face/pGNBYEae87H8iLRF3AoztonnZkp.jpg',
    'https://media.themoviedb.org/t/p/w220_and_h330_face/mBcu8d6x6zB1el3MPNl7cZQEQ31.jpg',
    'https://media.themoviedb.org/t/p/w220_and_h330_face/wobVTa99eW0ht6c1rNNzLkazPtR.jpg',
    'https://media.themoviedb.org/t/p/w220_and_h330_face/jvxV9A8IcgeCqnagkfCsHSg4y5J.jpg',
    'https://media.themoviedb.org/t/p/w220_and_h330_face/evbguUd1BwExQgXMjG9n9AHMQpN.jpg',
  ];

  final _lstCategories = [
    'All',
    'Action',
    'Comedy',
    'Romance',
    'Sci-fi',
    'Drama',
    'Horror'
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundcolor,
      body: SingleChildScrollView(
        child: Column(
          children: [
            // ------------------- Banner Slider -------------------
            SizedBox(
              height: MediaQuery.of(context).size.height * 0.40,
              child: Stack(
                alignment: Alignment.bottomCenter,
                children: [
                  PageView.builder(
                    controller: _pageController,
                    itemCount: _lstImagesMovies.length,
                    onPageChanged: (index) {
                      setState(() => _currentBanner = index);
                    },
                    itemBuilder: (context, index) {
                      return Image.network(
                        _lstImagesMovies[index],
                        fit: BoxFit.cover,
                        width: double.infinity,
                      );
                    },
                  ),

                  // ---> Indicator 
                  Positioned(
                    bottom: 10,
                    child: Row(
                      children: List.generate(
                        _lstImagesMovies.length,
                        (index) => AnimatedContainer(
                          duration: Duration(milliseconds: 300),
                          margin: EdgeInsets.symmetric(horizontal: 4),
                          width: _currentBanner == index ? 12 : 8,
                          height: _currentBanner == index ? 12 : 8,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: _currentBanner == index
                                ? Colors.white
                                : Colors.white38,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // ------------------- Categories -------------------
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Categories",
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 20,
                      color: Colors.white,
                    ),
                  ),
                  SizedBox(height: 10),
                  SizedBox(
                    height: 35,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: _lstCategories.length,
                      itemBuilder: (context, index) {
                        bool isSelected = _selectedCategory == index;

                        return GestureDetector(
                          onTap: () {
                            setState(() => _selectedCategory = index);
                          },
                          child: Container(
                            margin: const EdgeInsets.only(right: 10),
                            padding:
                                const EdgeInsets.symmetric(horizontal: 18),
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(20),
                              color:
                                  isSelected ? Colors.white : buttoncolor,
                            ),
                            child: Text(
                              _lstCategories[index],
                              style: TextStyle(
                                color: isSelected
                                    ? buttoncolor
                                    : Colors.white,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),

                  SizedBox(height: 25),

                  // ------------------- Most Popular -------------------
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Most Popular',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Text(
                        'See all',
                        style: TextStyle(color: Colors.white70),
                      )
                    ],
                  ),

                  SizedBox(height: 15),

                  SizedBox(
                    height: 200,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: _listMovies.length,
                      itemBuilder: (context, index) {
                        final mv = _listMovies[index];
                        return GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) =>
                                    DetailScreen(imgUrl: mv),
                              ),
                            );
                          },
                          child: Container(
                            margin: EdgeInsets.only(right: 10),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(12),
                              child: Image.network(
                                mv,
                                width: 150,
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),

                  SizedBox(height: 25),

                  // ------------------- Latest Movies -------------------
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Latest Movies',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Text(
                        'See all',
                        style: TextStyle(color: Colors.white70),
                      )
                    ],
                  ),

                  SizedBox(height: 15),

                  SizedBox(
                    height: 200,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: _listMovies.length,
                      itemBuilder: (context, index) {
                        final mv = _listMovies[index];
                        return Container(
                          margin: EdgeInsets.only(right: 10),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: Image.network(
                              mv,
                              width: 150,
                              fit: BoxFit.cover,
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),

      // ------------------- Bottom Navigation -------------------
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: const Color.fromARGB(255, 26, 22, 55),
        currentIndex: _selectedBottomNav,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.white70,
        onTap: _onItemTapped,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: "Search"),
          BottomNavigationBarItem(icon: Icon(Icons.bookmark), label: "Saved"),
          BottomNavigationBarItem(icon: Icon(Icons.download), label: "Downloads"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        ],
      ),
    );
  }
}
