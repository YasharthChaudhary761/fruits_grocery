import 'package:flutter/material.dart';
import 'package:google_nav_bar/google_nav_bar.dart';

class MyBottamNavBar extends StatelessWidget {
  final void Function(int)? onTabChange;

  const MyBottamNavBar({super.key, required this.onTabChange});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        margin: const EdgeInsets.fromLTRB(25, 0, 25, 20),
        padding: const EdgeInsets.symmetric(vertical: 8),
        decoration: BoxDecoration(
          color: Colors.transparent, // Background color of the nav bar container
          borderRadius: BorderRadius.circular(24),
        ),
        child: GNav(
          mainAxisAlignment: MainAxisAlignment.center,
          color: Colors.teal.shade800,
          activeColor: Colors.white,
          tabBackgroundColor: Colors.teal.shade800,
          gap: 8,
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          onTabChange: (value) => onTabChange!(value),
          tabs: const [
            GButton(
              icon: Icons.home,
              text: 'Shop',
            ),
            GButton(
              icon: Icons.shopping_bag_rounded,
              text: 'Cart',
            ),
          ],
        ),
      ),
    );
  }
}






















// import 'package:flutter/material.dart';
// import 'package:google_nav_bar/google_nav_bar.dart';
//
// class MyBottamNavBar extends StatelessWidget {
//   final void Function(int) ? onTabChange;
//
//   const MyBottamNavBar({super.key, required this.onTabChange});
//
//   @override
//   Widget build(BuildContext context) {
//     return SafeArea(
//       child: Container(
//         margin: const EdgeInsets.fromLTRB(16, 0, 16, 16),
//
//         decoration: BoxDecoration(
//           color: Colors.teal.shade800,
//           borderRadius: BorderRadius.circular(50),
//         ),
//
//
//         child: GNav(
//           backgroundColor: Colors.transparent,
//           color: Colors.white,
//           activeColor: Colors.black54,
//           onTabChange:(value)=>onTabChange!(value),
//           tabs: const [
//             GButton(icon: Icons.home),
//             GButton(icon: Icons.add_shopping_cart_sharp),
//             // GButton(icon: Icons.monitor_heart),
//             // GButton(icon: Icons.person_4),
//           ],
//         ),
//       ),
//     );
//   }
// }
//
//
//
//
//
// // import 'package:flutter/material.dart';
// // import 'package:google_nav_bar/google_nav_bar.dart';
// // class MyBottamNavBar extends StatelessWidget {
// //   const MyBottamNavBar({super.key});
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     return Container(
// //       padding: EdgeInsets.all(20),
// //       decoration: BoxDecoration(
// //         color: Colors.teal.shade800,
// //         borderRadius: BorderRadius.circular(50), // Rounded navbar
// //       ),
// //       child: GNav(
// //           color: Colors.white,
// //           activeColor: Colors.black54,
// //           tabs: [
// //             GButton(icon: Icons.home, ), //We can add text in the Gbutton
// //             GButton(icon: Icons.shop_2_rounded,),
// //             GButton(icon: Icons.add_shopping_cart_sharp),
// //             GButton(icon: Icons.monitor_heart),
// //             GButton(icon: Icons.person_4),
// //           ]
// //       ),
// //     );
// //   }
// // }
