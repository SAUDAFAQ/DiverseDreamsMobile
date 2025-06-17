// ignore_for_file: avoid_print

import 'package:diverse_dream/presentation/auth_screen/login_signup_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:just_audio/just_audio.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';

import '../../infrastructure/countStoriesFirebase.dart';
import '../../routes/routes.dart';
import '../change_plan/pricing_screen.dart';
import '../character_input/character_input_screen.dart';
import '../profile/profile_screen.dart';
import '../utils/config.dart';
import 'cubit/story_input_details_cubit.dart';
import 'cubit/story_input_details_state.dart';

class StoryInputDetailsScreen extends StatefulWidget {
  final Map<String, dynamic>? characterDetails;

  const StoryInputDetailsScreen({super.key, this.characterDetails});

  @override
  _StoryInputDetailsScreenState createState() =>
      _StoryInputDetailsScreenState();
}

final AudioPlayer player = AudioPlayer();

class _StoryInputDetailsScreenState extends State<StoryInputDetailsScreen> {
  String completionResult =
      "Enter a prompt and press the button to get a response.";
  TextEditingController promptController = TextEditingController();

  String? base64Image;
  bool isLoading = false; // Initially set to false
  String? filename;
  String keyforapi = globalApiKey;
  bool isAudioSetupDone = false;
  List<String> topics = [];
  List<String> motivationOptions = [];

  late String name;
  late String loadedAge;
  late String loadedGender;
  late String loadedSkinTone;
  late String loadedHairStyle;
  late String loadedHairColor;
  late String loadedEyeColor;
  late String loadedBodyType;

  String? storyId; // Add this line

  @override
  void initState() {
    super.initState();
    name = widget.characterDetails?['name'] ?? '';
    loadedAge = widget.characterDetails?['age'] ?? '';
    loadedGender = widget.characterDetails?['gender'] ?? '';
    loadedSkinTone = widget.characterDetails?['skinTone'] ?? '';
    loadedHairStyle = widget.characterDetails?['hairStyle'] ?? '';
    loadedHairColor = widget.characterDetails?['hairColor'] ?? '';
    loadedEyeColor = widget.characterDetails?['eyeColor'] ?? '';
    loadedBodyType = widget.characterDetails?['bodyType'] ?? '';
    // loadedSuperPowers = widget.characterDetails['superpowers'] ?? [];
  }

  String? selectedTopic = '---';
  String? selectedMotivation = '---';

  String selectedStoryLength = 'Short'; // Default value
  final List<String> storyLengthOptions = ['Short', 'Medium', 'Long'];

  void navigateToResultScreen() {
    if (!mounted) return;

    // Navigator.of(context).pop(); // Close the loading dialog
  }

  void onSelected(BuildContext context, String value) {
    switch (value) {
      case 'Enter Character Details':
        // Navigate to profile screen
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const CharacterInputScreen()),
        );
        break;
      case 'Profile':
        // Navigate to profile screen
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const ProfileScreen()),
        );
        break;
      case 'Log Out':
        // Handle log out
        _signOut();

        Navigator.of(context).pushReplacement(
          MaterialPageRoute(
              builder: (context) =>
                  LoginSignUpScreen()), // Replace with your login screen widget
        );
        break;
      case 'Change Plan':
        // Navigate to change plan screen
        break;
      // ... other cases ...
    }
  }

  Future<void> _signOut() async {
    try {
      await FirebaseAuth.instance.signOut();
      // Navigate the user back to the sign-in screen, or home screen
    } catch (e) {
      print(e); // Error handling
      // Show error to user
    }
  }

// Add the redirectToCheckout function
  void redirectToCheckout(String sessionId) {
    final String checkoutUrl = '$stripeChechoutUrl$sessionId';
  }

  Future<void> fetchCompletion() async {
    try {
      await context.read<StoryInputDetailCubit>().fetchCompletion(
            promptController.text,
            selectedTopic,
            selectedMotivation,
            selectedStoryLength,
          );

      //   // Navigate to the ResultScreen

      // } catch (e) {
      //   print('Error saving story: $e');
      //   // Optionally, show an error message to the user
      // }
      navigateToResultScreen();
    } catch (e) {
      context.read<StoryInputDetailCubit>().loadedState();
    }
  }

  @override
  Widget build(BuildContext context) {
    topics = context.read<StoryInputDetailCubit>().getTopics();
    motivationOptions =
        context.read<StoryInputDetailCubit>().getMotivationOptions();

    return Scaffold(
      appBar: AppBar(
        title: Align(
          alignment: Alignment.topLeft,
          child: Image.asset(
            'assets/images/logo.png',
            fit: BoxFit.contain,
            width: 250.0,
            height: 50.0,
          ),
        ),
        actions: <Widget>[
          FutureBuilder<int>(
            future: countStoriesThisMonthFireBase(),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return Text('Loading...');
              } else {
                return Text('Stories This Month: ${snapshot.data}');
              }
            },
          ),
        ],
      ),
      body: BlocConsumer<StoryInputDetailCubit, StoryInputDetailState>(
        listener: (context, state) {
          if (state is StoryInputDetailStateSuccess) {
            final storyModel = state.story;
            final Map<String, dynamic> storyData = {
              'storyText': storyModel.resultText,
              'imageUrl': storyModel.imageList,
              'storyId': storyModel.storyId,
            };

            Navigator.pushNamed(
              context,
              AppRoutes.storyDetail,
              arguments: {
                'isArchieve': false,
                'storyData': storyData, // Pass storyData separately
              },
            );
          } else if (state is StoryInputDetailStateError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.message)),
            );
          } else if (state is StoryInputDetailStateInitial) {
            context.read<StoryInputDetailCubit>().loadedState();

            // return  Center(child: CircularProgressIndicator());
          }
        },
        builder: ((context, state) {
          if (state is StoryInputDetailStateLoading) {
            return Center(
              child: LoadingAnimationWidget.twistingDots(
                leftDotColor: const Color(0xFF1A1A3F),
                rightDotColor: const Color(0xFFEA3799),
                size: 100,
              ),
            ); // Loading state UI
          }

          if (state is StoryInputDetailStateLoaded) {
            return SingleChildScrollView(
              child: Center(
                // Center the container
                child: SizedBox(
                  width: MediaQuery.of(context).size.width *
                      0.8, // Set the width to 80% of the screen width
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: <Widget>[
                        TextField(
                          controller: promptController,
                          decoration: InputDecoration(
                            labelText: 'Enter your story idea',
                            border: const OutlineInputBorder(),
                            labelStyle: Theme.of(context)
                                .textTheme
                                .titleMedium, // Apply Nunito font to the label
                          ),
                          onChanged: (text) {
                            // setState(() {
                            //   // UI updates immediately as text changes
                            // });
                          },
                        ),
                        const SizedBox(height: 20),
                        if (promptController.text.isEmpty)
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: <Widget>[
                              Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.only(right: 8.0),
                                    // Adjust the spacing as needed
                                    child: Text(
                                      'Choose Topic:',
                                      style: Theme.of(context)
                                          .textTheme
                                          .titleMedium, // Apply your desired style
                                    ),
                                  ),
                                  DropdownButton<String>(
                                    value: selectedTopic,
                                    hint: const Text("Select a Topic"),
                                    onChanged: (String? newValue) {
                                      setState(() {
                                        selectedTopic = newValue;
                                      });
                                    },
                                    items: topics.map<DropdownMenuItem<String>>(
                                        (String value) {
                                      return DropdownMenuItem<String>(
                                        value: value,
                                        child: Text(value),
                                      );
                                    }).toList(),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 20),
                              // Other widgets...
                            ],
                          ),
                        Row(
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(right: 8.0),
                              // Adjust the spacing as needed
                              child: Text(
                                'Motivation:',
                                style: Theme.of(context)
                                    .textTheme
                                    .titleMedium, // Apply your desired style
                              ),
                            ),
                            DropdownButton<String>(
                              value: selectedMotivation,
                              onChanged: (String? newValue3) {
                                setState(() {
                                  selectedMotivation = newValue3!;
                                });
                              },
                              items: motivationOptions
                                  .map<DropdownMenuItem<String>>(
                                      (String value) {
                                return DropdownMenuItem<String>(
                                  value: value,
                                  child: Text(value),
                                );
                              }).toList(),
                            ),
                          ],
                        ),
                        Row(
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(right: 8.0),
                              // Adjust the spacing as needed
                              child: Text(
                                'Story Length:',
                                style: Theme.of(context)
                                    .textTheme
                                    .titleMedium, // Apply your desired style
                              ),
                            ),
                            DropdownButton<String>(
                              value: selectedStoryLength,
                              onChanged: (String? newValue) {
                                setState(() {
                                  selectedStoryLength = newValue!;
                                });
                              },
                              items: storyLengthOptions
                                  .map<DropdownMenuItem<String>>(
                                      (String value) {
                                return DropdownMenuItem<String>(
                                  value: value,
                                  child: Text(value),
                                );
                              }).toList(),
                            ),
                          ],
                        ),
                        state.storyCount < 3
                            ? ElevatedButton(
                                onPressed: fetchCompletion,
                                // Always execute fetchCompletion before 3 stories
                                child: const Text('Get Response'),
                              )
                            : FutureBuilder<String>(
                                future: getSubscriptionStatus(),
                                builder: (context, subscriptionSnapshot) {
                                  String subscriptionStatus =
                                      "${subscriptionSnapshot.data}";

                                  // Before reaching 3 stories, just call fetchCompletion
                                  if (state.storyCount < 3) {
                                    return ElevatedButton(
                                      onPressed: fetchCompletion,
                                      // Always execute fetchCompletion before 3 stories
                                      child: const Text('Get Response'),
                                    );
                                  } else {
                                    // Once the number of stories reaches 3 or more
                                    if (subscriptionStatus != 'active') {
                                      // Execute fetchCompletion if subscription is active
                                      return ElevatedButton(
                                        onPressed: fetchCompletion,
                                        child: const Text('Get Response'),
                                      );
                                    } else {
                                      return ElevatedButton(
                                        onPressed: () {
                                          Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                                builder: (context) =>
                                                    const PricingScreen()),
                                          );
                                        },
                                        child: const Text('Get Response'),
                                      );
                                    }
                                  }
                                },
                              ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          }
          return const Center(child: CircularProgressIndicator());
        }),
      ),
    );
  }

  @override
  void dispose() {
    player.dispose();
    super.dispose();
  }
}
