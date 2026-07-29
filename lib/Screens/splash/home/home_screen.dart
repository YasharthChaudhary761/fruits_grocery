import 'package:e_grocery_store/Screens/splash/profile/profile_page.dart';
import 'package:e_grocery_store/components/bottam_navbar.dart';
import 'package:flutter/material.dart';

import '../cart/cart_page.dart';
import '../shop/shop_page.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selectedIndex=0;
  @override
  Widget build(BuildContext context) {


    void navigateBottomBar(int index)
    {
      setState(() {
        selectedIndex=index;
      });
    }

    final List<Widget> pages=[
      // home page
      // const HomePage(),
      // Shop page
      const ShopPage(),
      // cart page
      const CartPage(),
      // profile page
      // const ProfilePage(),
    ];


    return Scaffold(
      backgroundColor: Color(0xFFFFF3CD),
      bottomNavigationBar: MyBottamNavBar(
        onTabChange: (index)=>navigateBottomBar(index),
      ),
      
      appBar: AppBar(
        backgroundColor: Colors.transparent,

        leading:Builder(builder: (context){
          return IconButton(
              onPressed: (){
                Scaffold.of(context).openDrawer();
              },
              icon: Icon(Icons.menu),
          );
         }
        )
      ),

      drawer: Drawer(
        backgroundColor: Colors.teal.shade900,
        child: Column(
          children: [
            DrawerHeader(
                child: Image.asset("assets/images/grocery-cart.png"),
            ),
            Padding(padding: const EdgeInsets.symmetric(horizontal: 25.0),
              child: Divider(
                color: Colors.green,
              ),
            ),
            // logo
            // other pages
            const Padding(padding: const EdgeInsets.only(left: 20),
              child: ListTile(
                leading: Icon(
                    Icons.home,
                    color: Colors.white,
                    size: 30
                ),
                title: Text(
                    "Home",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                  ),
                ),
              ),
            ),

            const Padding(padding: const EdgeInsets.only(left: 20),
              child: ListTile(
                leading: Icon(
                  Icons.settings,
                  color: Colors.white,
                    size: 30
                ),
                title: Text(
                  "Settings",
                  style: TextStyle(
                      color: Colors.white,
                    fontSize: 20,
                  ),
                ),
              ),
            ),
            // const SizedBox(height: 500,),

            const Padding(padding: const EdgeInsets.only(left: 20),
              child: ListTile(
                leading: Icon(
                  Icons.logout,
                  color: Colors.white,
                  size: 30,
                ),
                title: Text(
                  "Logout",
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                  ),
                ),
              ),
            )
          ],
        ),
      ),

      body: pages[selectedIndex],
    );
  }
}
