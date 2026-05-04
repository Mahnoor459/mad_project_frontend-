import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

// Import all your project files here
import 'providers/food_provider.dart';
import 'screens/splash_screen.dart';
import 'screens/location_screen.dart';
import 'screens/home_screen.dart';
import 'screens/food_detail_screen.dart';
import 'screens/cart_screen.dart';

void main() {
  // Ensure Flutter bindings are initialized before calling native code (like location)
  WidgetsFlutterBinding.ensureInitialized();
  runApp(SpiceStreetApp());
}

class SpiceStreetApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      // This provides the Food/Cart data to every screen in the app
      providers: [
        ChangeNotifierProvider(
          create: (_) => FoodProvider()..getFoods(),
        ),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Spice Street',
        
        // App Theme Configuration
        theme: ThemeData(
          useMaterial3: true,
          colorScheme: ColorScheme.fromSeed(
            seedColor: Colors.orange,
            primary: Colors.orange,
            secondary: Colors.deepOrangeAccent,
          ),
          appBarTheme: const AppBarTheme(
            backgroundColor: Colors.orange,
            foregroundColor: Colors.white,
            centerTitle: true,
            elevation: 0,
          ),
        ),

        // 1. Start with the Splash Screen
        initialRoute: '/',

        // 2. Define all navigation routes
        routes: {
          '/': (context) => SplashScreen(),
          '/location': (context) => LocationScreen(),
          '/home': (context) => HomeScreen(),
          '/detail': (context) => FoodDetailScreen(),
          '/cart': (context) => CartScreen(),
        },
      ),
    );
  }
}