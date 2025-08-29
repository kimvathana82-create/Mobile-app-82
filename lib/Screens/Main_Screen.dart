import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:my_app2/Screens/Home_Screen.dart';
import 'package:my_app2/Screens/Menu_Screen.dart';
import 'package:my_app2/Screens/Profile_Screen.dart';
import 'package:my_app2/Screens/login_screen.dart';




class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {

  int currentIndex = 0;
  PageController _controller = PageController();
 
 
   @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
         title: const Text('POS Home'),
         backgroundColor: Colors.amber,
         elevation:10,
        actions:[
          IconButton(onPressed: () {},icon: Icon(Icons.message_outlined)),
          IconButton(onPressed: () {},icon: Icon(CupertinoIcons.add_circled)),
          IconButton(
            onPressed: () {
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (_) => const LoginScreen()),
                (route) => false,
              );
            },
            icon: const Icon(Icons.logout),
            tooltip: 'Logout',
          )
        ],
      ),
      body: PageView(
        controller: _controller,
        physics: NeverScrollableScrollPhysics(),
        children: [
         HomeScreen(),
         ProfileScreen(),
         MenuScreen()
        ],
      ),

        bottomNavigationBar: BottomNavigationBar(
          currentIndex: currentIndex,
          onTap:(value){
            currentIndex = value;
            _controller.animateToPage(value, duration: Duration(milliseconds: 350), curve: Curves.linear,);
            setState(() {
              
            });
            print(currentIndex);
          },
          items: [
          BottomNavigationBarItem(icon: Icon(Icons.home_outlined),label:'Home',activeIcon: Icon(Icons.home)),
          BottomNavigationBarItem(icon: Icon(Icons.account_circle_outlined),label:'Profile',activeIcon: Icon(Icons.account_circle)),
           BottomNavigationBarItem(icon: Icon(Icons.menu),label:'Menu')
        ]),
    );
  }
}