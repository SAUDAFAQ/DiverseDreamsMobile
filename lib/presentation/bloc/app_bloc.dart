import 'package:flutter_bloc/flutter_bloc.dart';

import '../../model/model_story.dart';
import '../auth_screen/cubit/login_cubit.dart';
import '../story_archive/cubit/story_archive_cubit.dart';
import '../story_creation_information/cubit/story_creation_information_cubit.dart';

class AppBloc {
  static final storyArchiveCubit = StoryArchiveCubit();
 //  static final storyGeneratorCubit = StoryGeneratorCubit(
 //      StoryModel(resultText: [], imageList: [], audioList: [], storyId: ''),
 //      'en');
  static final storyCreationInformationCubit =
      StoryCreationInformationCubit(userJourneyType: 'storyGenerator');

  static final List<BlocProvider> providers = [
    // BlocProvider<SignupCubit>(
    //   create: (context) => SignupCubit(context),
    // ),
    BlocProvider<StoryArchiveCubit>(
      create: (context) => storyArchiveCubit,
    ),
    BlocProvider<LoginCubit>(
      create: (context) => LoginCubit(context),
    ),
    BlocProvider<StoryCreationInformationCubit>(
      create: (context) => storyCreationInformationCubit,
    ),
    // BlocProvider<StoryGeneratorCubit>(
    //   create: (context) => storyGeneratorCubit,
    // ),
  ];

  static void dispose() {
    storyArchiveCubit.close();
    // storyGeneratorCubit.close();
    storyCreationInformationCubit.close();
  }

  ///Singleton factory
  static final AppBloc _instance = AppBloc._internal();

  factory AppBloc() {
    return _instance;
  }

  AppBloc._internal();
}
