import 'package:diverse_dream/presentation/auth_screen/login_signup_screen.dart';
import 'package:diverse_dream/presentation/bloc/app_bloc.dart';
import 'package:diverse_dream/presentation/dashboard/dashboard.dart';
import 'package:diverse_dream/presentation/splash_screen/splash_screen.dart';
import 'package:diverse_dream/presentation/story_archive/story_archive_screen.dart';
import 'package:diverse_dream/routes/routes.dart';
import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:firebase_app_check/firebase_app_check.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'infrastructure/firebase_options.dart';

import 'package:flutter/material.dart';

// void startBackgroundWorker() {
//   final worker = Worker('background_worker.js');

//   worker.onMessage.listen((event) {
//     print("Received background data: ${event.data}");
//     // Update UI state with new data
//   });

//   worker.postMessage("start");
// }

void main() async {
  try {
    WidgetsFlutterBinding.ensureInitialized();
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );

    runApp(const MyApp());
  } catch (e) {
    debugPrint('Firebase initialization error: $e');
  }
}


class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  _MyAppState createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {


  static FirebaseAnalytics analytics = FirebaseAnalytics.instance;
  static FirebaseAnalyticsObserver observer =
  FirebaseAnalyticsObserver(analytics: analytics);
  final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

  @override
  void initState() {
    super.initState();

  }



  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: AppBloc.providers,
      child: MaterialApp(
        navigatorKey: navigatorKey,
        navigatorObservers: <NavigatorObserver>[observer],
        debugShowCheckedModeBanner: false,
        title: 'Diverse Dreams App',
        theme: ThemeData(
          primarySwatch: Colors.blue,
          visualDensity: VisualDensity.adaptivePlatformDensity,
        ),
        onGenerateRoute: AppRoutes.generateRoute,
        home: SplashScreen()



      ),
    );
  }
}

