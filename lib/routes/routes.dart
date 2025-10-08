import 'package:diverse_dream/presentation/auth_screen/login_signup_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/cupertino.dart';

import '../model/model_story.dart';
import '../presentation/auth_screen/cubit/login_cubit.dart';
import '../presentation/character_input/character_input_screen.dart';
import '../presentation/character_input/cubit/character_input_cubit.dart';
import '../presentation/dashboard/dashboard.dart';
import '../presentation/quiz/cubit/quiz_cubit.dart';
import '../presentation/quiz/quiz_screen.dart';
import '../presentation/story_archive/cubit/story_archive_cubit.dart';
import '../presentation/story_archive/story_archive_screen.dart';
import '../presentation/story_creation_information/cubit/story_creation_information_cubit.dart';
import '../presentation/story_creation_information/story_creation_information_screen.dart';
import '../presentation/story_details/cubit/story_detail_cubit.dart';
import '../presentation/story_details/story_detail_screen.dart';
import '../presentation/story_generator/cubit/story_generator_cubit.dart';
import '../presentation/story_generator/story_generator_screen.dart';
import '../presentation/story_topic_input_details/cubit/story_input_details_cubit.dart';
import '../presentation/story_topic_input_details/story_input_details_screen.dart';
import '../presentation/subscription/cubit/subscription_cubit.dart';
import '../presentation/subscription/subscription_screen.dart';
import '../widget/loading_screen_quiz.dart'; // Adjust the import path

class AppRoutes {
  static const String home = '/home';
  static const String storyDetail = '/storyDetail';
  static const String login = '/login';
  static const String signup = '/signup';
  static const String storyArchive = '/storyArchive';
  static const String characterInput = '/characterInput';
  static const String storyInputDetail = '/storyInputDetail';
  static const String storyGenerator = '/storyGenerator';
  static const String storyCreationInformation = '/storyCharacterInput';
  static const String dashboard = '/dashboard';
  static const String subscription = '/subscription';
  static const String quiz = '/quiz';
  static const String quizLoading = '/quizLoading';

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case home:
      // Extract storyData
        return CupertinoPageRoute(
          builder: (context) {
            return BlocProvider(
              create: (context) =>
                  StoryArchiveCubit(), // Pass storyData to the cubit
              child: const StoryArchiveScreen(), // Pass storyId and storyData
            );
          },
        );
    // return MaterialPageRoute(builder: (_) => const MyHomePage());

      case storyDetail:
        final args = settings.arguments as Map<String, dynamic>?; // Cast to Map
        final Map<String, dynamic>? storyData =
        args?['storyData']; // Extract storyData
        final bool isArchieve = args?['isArchieve'];

        return CupertinoPageRoute(
          builder: (context) {
            return BlocProvider(
              create: (context) => StoryDetailCubit(
                  storyData: storyData!), // Pass storyData to the cubit
              child:
              StoryDetailScreen(isArchieve), // Pass storyId and storyData
            );
          },
        );

      case login:
        return CupertinoPageRoute(
          builder: (context) {
            return BlocProvider(
              create: (context) =>
                  LoginCubit(context), // Pass storyData to the cubit
              child: LoginSignUpScreen(), // Pass storyId and storyData
            );
          },
        );



      case subscription:
        return CupertinoPageRoute(
          builder: (context) {
            return BlocProvider(
              create: (context) => SubscriptionCubit(),
              child: SubscriptionScreen(),
            );
          },
        );

      case storyInputDetail:
        final args = settings.arguments as Map<String, dynamic>?; // Cast to Map
        final Map<String, dynamic>? characterDetails =
        args?['characterDetails']; // Extract storyData
        return CupertinoPageRoute(
          builder: (context) {
            return BlocProvider(
              create: (context) => StoryInputDetailCubit(
                characterDetails: characterDetails,
              ), // Pass storyData to the cubit
              child: StoryInputDetailsScreen(
                characterDetails: characterDetails,
              ), // Pass storyId and storyData
            );
          },
        );

      case quiz:
        final args = settings.arguments as Map<String, dynamic>?; // Cast to Map
        final String story = args?['story']; // Extract storyData
        final String characterAge = args?['characterAge']; // Extract storyData
        final String language = args?['language']; // Extract storyData
        return CupertinoPageRoute(
          builder: (context) {
            return BlocProvider(
              create: (context) => QuizCubit(story, characterAge, language),
              child:  QuizScreen(),
            );
          },
        );

      case storyArchive:
        return CupertinoPageRoute(
          builder: (context) {
            return BlocProvider(
              create: (context) => StoryArchiveCubit(),
              child: const StoryArchiveScreen(), // Pass storyId and storyData
            );
          },
        );

      case storyGenerator:
        final args = settings.arguments as Map<String, dynamic>?; // Cast to Map
        final StoryModel storyDetails = args?['storyDetails'];
        final bool isArchieve = args?['isArchieve'];
        final String characterAge = args?['characterAge'];
        final String language = args?['language'];
        return CupertinoPageRoute(
          builder: (context) {
            return BlocProvider(
              create: (context) => StoryGeneratorCubit(storyDetails, language),
              child: StoryGeneratorScreen(
                  isArchieve: isArchieve,
                  characterAge: characterAge == '' ? '4 to 6' : characterAge,
                  language: language), // Pass storyId and storyData
            );
          },
        );

      case storyCreationInformation:
        final args = settings.arguments as Map<String, dynamic>?; // Cast to Map
        final String userJourneyType =
        args?['userJourneyType']; // Extract storyData

        return CupertinoPageRoute(
          builder: (context) {
            return BlocProvider(
              create: (context) => StoryCreationInformationCubit(
                  userJourneyType: userJourneyType),
              child: StoryCreationInformationScreen(
                userJourneyType: userJourneyType,
              ),
            ); // Pass storyId and storyData);
          },
        );

      case dashboard:
        return CupertinoPageRoute(
          builder: (context) {
            return const OrdersDashboard();
          },
        );

      case characterInput:
        return CupertinoPageRoute(
          builder: (context) {
            return BlocProvider(
              create: (context) => CharacterInputCubit(),
              child: const CharacterInputScreen(), // Pass storyId and storyData
            );
          },
        );

      case quizLoading:
        return CupertinoPageRoute(
          builder: (_) => const QuizLoadingScreen(),
        );

      default:
        return CupertinoPageRoute(
            builder: (_) => const StoryArchiveScreen()); // Fallback to home
    }
  }
}
