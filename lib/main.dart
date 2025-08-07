import 'package:flutter/material.dart';
import 'screens/login_screen.dart';
import 'screens/register_screen.dart';
import 'screens/forgot_password_screen.dart';
import 'screens/todo_list_screen.dart';
import 'screens/todo_detail_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ToDo App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: const Color(0xFF1B4332), // Forest Green Dark
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color.fromARGB(255, 51, 243, 153),
          brightness: Brightness.light,
          primary: const Color.fromARGB(255, 51, 243, 153), // Bright Green
          secondary: const Color.fromARGB(255, 51, 235, 164), // Light Green
          tertiary: const Color(0xFF1B4332), // Forest Green Dark
          surface: const Color(0xFFFFF8F0), // Warm Cream Light
          background: const Color(0xFFFFFBF5), // Almost White Cream
          surfaceVariant: const Color(0xFFF5EFE7),
          onPrimary: Colors.white,
          onSecondary: const Color(0xFF1B4332),
          onSurface: const Color(0xFF1B4332),
          onBackground: const Color(0xFF1B4332),
        ),
        useMaterial3: true,
        fontFamily: 'SF Pro Display',
        textTheme: const TextTheme(
          headlineLarge: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.w700,
            letterSpacing: -0.5,
            color: Color(0xFF1B4332),
          ),
          headlineMedium: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.w600,
            letterSpacing: -0.3,
            color: Color(0xFF1B4332),
          ),
          titleLarge: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w600,
            letterSpacing: 0,
            color: Color(0xFF1B4332),
          ),
          titleMedium: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w500,
            letterSpacing: 0.1,
            color: Color(0xFF2D5016), // Dark Forest Green
          ),
          bodyLarge: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w400,
            letterSpacing: 0.1,
            color: Color(0xFF52734D), // Medium Forest Green
          ),
          bodyMedium: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w400,
            letterSpacing: 0.2,
            color: Color(0xFF52734D),
          ),
        ),
        appBarTheme: AppBarTheme(
          backgroundColor: Colors.transparent,
          foregroundColor: const Color(0xFF1B4332),
          elevation: 0,
          scrolledUnderElevation: 0,
          surfaceTintColor: Colors.transparent,
          titleTextStyle: const TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.w700,
            color: Color(0xFF1B4332),
            letterSpacing: -0.3,
          ),
          iconTheme: const IconThemeData(
            color: Color.fromARGB(255, 51, 243, 153),
            size: 24,
          ),
          centerTitle: true,
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF1B4332),
            foregroundColor: Colors.white,
            elevation: 2,
            shadowColor: Colors.black26,
            surfaceTintColor: Colors.transparent,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
            padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
            textStyle: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.2,
            ),
          ).copyWith(
            backgroundColor: MaterialStateProperty.resolveWith((states) {
              if (states.contains(MaterialState.pressed)) {
                return const Color(0xFF2D5016);
              }
              if (states.contains(MaterialState.hovered)) {
                return const Color(0xFF1B4332);
              }
              return const Color(0xFF1B4332);
            }),
          ),
        ),
        outlinedButtonTheme: OutlinedButtonThemeData(
          style: OutlinedButton.styleFrom(
            foregroundColor: const Color(0xFF1B4332),
            backgroundColor: const Color(0xFFFFF8F0), // Warm Cream
            elevation: 0,
            side: const BorderSide(
              color: Color(0xFF1B4332),
              width: 1.5,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
            padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
            textStyle: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.2,
            ),
          ),
        ),
        floatingActionButtonTheme: FloatingActionButtonThemeData(
          backgroundColor: const Color.fromARGB(255, 51, 243, 153),
          foregroundColor: Colors.white,
          elevation: 8,
          highlightElevation: 12,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: const Color(0xFFFFFBF5), // Light Warm Cream
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(
              color: Color(0xFFD4C4B0),
              width: 1,
            ),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(
              color: Color(0xFFD1D5DB),
              width: 1,
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(
              color: Color.fromARGB(255, 51, 243, 153),
              width: 2,
            ),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(
              color: Color(0xFFEF4444),
              width: 1,
            ),
          ),
          labelStyle: const TextStyle(
            color: Color(0xFF606060),
            fontWeight: FontWeight.w500,
            fontSize: 16,
          ),
          hintStyle: const TextStyle(
            color: Color(0xFF7A9471), // Light Forest Green
            fontWeight: FontWeight.w400,
            fontSize: 16,
          ),
          contentPadding: const EdgeInsets.symmetric(
            vertical: 16,
            horizontal: 16,
          ),
        ),
        scaffoldBackgroundColor: const Color(0xFFFFFBF5), // Warm Cream Background
        cardTheme: CardThemeData(
          color: const Color(0xFFFFF8F0), // Warm Cream Card
          elevation: 4,
          margin: EdgeInsets.all(8),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          shadowColor: Colors.black12,
        ),
        listTileTheme: const ListTileThemeData(
          tileColor: const Color(0xFFFFF8F0), // Warm Cream Tile
          selectedTileColor: Color(0xFFF5EFE7), // Light Warm Beige
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(12)),
          ),
          contentPadding: EdgeInsets.symmetric(
            horizontal: 20,
            vertical: 8,
          ),
          titleTextStyle: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: Color(0xFF1B4332),
          ),
          subtitleTextStyle: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w400,
            color: Color(0xFF606060),
          ),
        ),
        chipTheme: ChipThemeData(
          backgroundColor: const Color(0xFFF5EFE7), // Light Beige
          selectedColor: const Color.fromARGB(255, 51, 243, 153),
          disabledColor: const Color(0xFFF3F4F6),
          labelStyle: const TextStyle(
            color: Color(0xFF404040),
            fontWeight: FontWeight.w500,
            fontSize: 14,
          ),
          secondaryLabelStyle: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w500,
            fontSize: 14,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        ),
        dividerTheme: const DividerThemeData(
          color: Color(0xFFD4C4B0), // Warm Beige Divider
          thickness: 1,
          space: 16,
        ),
        bottomNavigationBarTheme: const BottomNavigationBarThemeData(
          backgroundColor: Colors.white,
          selectedItemColor: Color.fromARGB(255, 51, 243, 153),
          unselectedItemColor: Color(0xFF7A9471),
          elevation: 8,
          type: BottomNavigationBarType.fixed,
          selectedLabelStyle: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
          ),
          unselectedLabelStyle: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w400,
          ),
        ),
        snackBarTheme: SnackBarThemeData(
          backgroundColor: const Color(0xFF1B4332),
          contentTextStyle: const TextStyle(
            color: Colors.white,
            fontSize: 16,
            fontWeight: FontWeight.w500,
          ),
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          actionTextColor: const Color.fromARGB(255, 51, 243, 153),
        ),
        progressIndicatorTheme: const ProgressIndicatorThemeData(
          color: Color.fromARGB(255, 51, 243, 153),
          linearTrackColor: Color(0xFFD4C4B0),
          circularTrackColor: Color(0xFFD4C4B0),
        ),
        switchTheme: SwitchThemeData(
          thumbColor: MaterialStateProperty.resolveWith((states) {
            if (states.contains(MaterialState.selected)) {
              return const Color(0xFFFFF8F0);
            }
            return const Color(0xFFF5EFE7);
          }),
          trackColor: MaterialStateProperty.resolveWith((states) {
            if (states.contains(MaterialState.selected)) {
              return const Color.fromARGB(255, 51, 243, 153);
            }
            return const Color(0xFFE5E7EB);
          }),
        ),
        checkboxTheme: CheckboxThemeData(
          fillColor: MaterialStateProperty.resolveWith((states) {
            if (states.contains(MaterialState.selected)) {
              return const Color.fromARGB(255, 51, 243, 153);
            }
            return Colors.white;
          }),
          checkColor: MaterialStateProperty.all(Colors.white),
          side: const BorderSide(
            color: Color(0xFFD1D5DB),
            width: 2,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(4),
          ),
        ),
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const LoginScreen(),
        '/register': (context) => const RegisterScreen(),
        '/forgot_password': (context) => const ForgotPasswordScreen(),
        '/todo': (context) => const TodoListScreen(),
        '/add_todo': (context) => const TodoDetailScreen(),
      },
    );
  }
}