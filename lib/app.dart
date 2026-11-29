
part of 'main.dart';

class NetworkQuestApp extends StatefulWidget {
  const NetworkQuestApp({super.key});

  @override
  State<NetworkQuestApp> createState() => _NetworkQuestAppState();
}

class _NetworkQuestAppState extends State<NetworkQuestApp> {
  final store = GameStore();

  @override
  void initState() {
    super.initState();
    store.load();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: store,
      builder: (context, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Network Quest',

          themeMode: store.isDarkMode
              ? ThemeMode.dark
              : ThemeMode.light,

          // LIGHT MODE
          theme: ThemeData(
            useMaterial3: true,
            brightness: Brightness.light,
            scaffoldBackgroundColor: const Color(0xFFEAF5FC),
            colorScheme: ColorScheme.fromSeed(
              seedColor: const Color(0xFF087DAD),
              brightness: Brightness.light,
              primary: const Color(0xFF087DAD),
              secondary: const Color(0xFF38A9D8),
              surface: const Color(0xFFF7FBFD),
            ),
            fontFamily: 'sans-serif',
            appBarTheme: const AppBarTheme(
              backgroundColor: Colors.transparent,
              elevation: 0,
              foregroundColor: Color(0xFF102A43),
            ),
            cardTheme: CardThemeData(
              color: const Color(0xFFF7FBFD),
              elevation: 1,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
                side: const BorderSide(
                  color: Color(0xFFB9D9E9),
                ),
              ),
            ),
            textTheme: const TextTheme(
              bodyMedium: TextStyle(
                color: Color(0xFF102A43),
              ),
              bodyLarge: TextStyle(
                color: Color(0xFF102A43),
              ),
              titleMedium: TextStyle(
                color: Color(0xFF102A43),
                fontWeight: FontWeight.w800,
              ),
            ),
            filledButtonTheme: FilledButtonThemeData(
              style: FilledButton.styleFrom(
                backgroundColor: const Color(0xFF38C98B),
                foregroundColor: const Color(0xFF003B42),
                minimumSize: const Size.fromHeight(54),
                textStyle: const TextStyle(
                  fontWeight: FontWeight.w900,
                  fontSize: 16,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
            ),
          ),

          // DARK MODE
          darkTheme: ThemeData(
            useMaterial3: true,
            brightness: Brightness.dark,
            scaffoldBackgroundColor: const Color(0xFF071A2E),
            colorScheme: ColorScheme.fromSeed(
              seedColor: const Color(0xFF21D4FD),
              brightness: Brightness.dark,
              primary: const Color(0xFF21D4FD),
              secondary: const Color(0xFFA8E63B),
              surface: const Color(0xFF102A43),
            ),
            fontFamily: 'sans-serif',
            appBarTheme: const AppBarTheme(
              backgroundColor: Colors.transparent,
              elevation: 0,
              foregroundColor: Colors.white,
            ),
            cardTheme: CardThemeData(
              color: const Color(0xFF102A43),
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
                side: const BorderSide(
                  color: Color(0xFF244B68),
                ),
              ),
            ),
            filledButtonTheme: FilledButtonThemeData(
              style: FilledButton.styleFrom(
                backgroundColor: const Color(0xFFA8E63B),
                foregroundColor: const Color(0xFF071A2E),
                minimumSize: const Size.fromHeight(54),
                textStyle: const TextStyle(
                  fontWeight: FontWeight.w900,
                  fontSize: 16,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
            ),
          ),

          home: SplashScreen(store: store),
        );
      },
    );
  }
}
