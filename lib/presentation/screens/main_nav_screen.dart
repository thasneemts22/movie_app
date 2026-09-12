import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/di/injection_container.dart';
import '../blocs/home/home_bloc.dart';
import '../blocs/home/home_state.dart';
import '../blocs/search/search_bloc.dart';
import '../blocs/upcoming/upcoming_bloc.dart';
import 'home/dashboard_screen.dart';
import 'search/search_screen.dart';
import 'coming_soon/coming_soon_screen.dart';
import 'downloads/downloads_screen.dart';
import 'profile/profile_screen.dart';

class MainNavScreen extends StatefulWidget {
  const MainNavScreen({super.key});

  @override
  State<MainNavScreen> createState() => _MainNavScreenState();
}

class _MainNavScreenState extends State<MainNavScreen> {
  int _currentIndex = 0;

  final List<Widget> _screens = const [
    DashboardScreen(),
    SearchScreen(),
    ComingSoonScreen(),
    DownloadsScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<HomeBloc>(
          create: (_) => sl<HomeBloc>()..add(const LoadHomeDataEvent()),
        ),
        BlocProvider<SearchBloc>(
          create: (_) => sl<SearchBloc>(),
        ),
        BlocProvider<UpcomingBloc>(
          create: (_) => sl<UpcomingBloc>(),
        ),
      ],
      child: Scaffold(
        backgroundColor: Colors.black,
        body: IndexedStack(
          index: _currentIndex,
          children: _screens,
        ),
        bottomNavigationBar: Container(
          decoration: const BoxDecoration(
            color: Color(0xFF121212),
            border: Border(
              top: BorderSide(
                color: Color(0xFF1E1E1E),
                width: 1,
              ),
            ),
          ),
          child: BottomNavigationBar(
            currentIndex: _currentIndex,
            onTap: (index) {
              setState(() {
                _currentIndex = index;
              });
            },
            type: BottomNavigationBarType.fixed,
            backgroundColor: const Color(0xFF121212),
            selectedItemColor: Colors.white,
            unselectedItemColor: const Color(0xFF8C8C8C),
            selectedFontSize: 9.5,
            unselectedFontSize: 9.5,
            elevation: 0,
            items: const [
              BottomNavigationBarItem(
                icon: Icon(Icons.home_filled, size: 24),
                label: 'Home',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.search_rounded, size: 24),
                label: 'Search',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.video_library_outlined, size: 24),
                activeIcon: Icon(Icons.video_library_rounded, size: 24),
                label: 'Coming Soon',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.arrow_circle_down_outlined, size: 24),
                activeIcon: Icon(Icons.arrow_circle_down_rounded, size: 24),
                label: 'Downloads',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.menu_rounded, size: 24),
                label: 'More',
              ),
            ],
          ),
        ),
      ),
    );
  }
}
