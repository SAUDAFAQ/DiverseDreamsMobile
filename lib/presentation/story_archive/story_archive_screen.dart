import 'package:diverse_dream/constant/app_images.dart';
import 'package:diverse_dream/constant/app_strings.dart';
import 'package:diverse_dream/constant/app_textstyle.dart';
import 'package:diverse_dream/core/localization/language_setting.dart';
import 'package:diverse_dream/core/localization/translation_manager.dart';
import 'package:diverse_dream/model/model_story.dart';
import 'package:diverse_dream/presentation/utils/color_utils.dart';
import 'package:diverse_dream/routes/routes.dart';
import 'package:diverse_dream/widget/fluid_press_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

import 'cubit/story_archive_cubit.dart';
import 'cubit/story_archive_state.dart';

@widgetbook.UseCase(name: 'Story Archive Screen', type: StoryArchiveScreen)
Widget StoryArchiveUseCase(BuildContext context) {
  return BlocProvider(
    create: (_) => StoryArchiveCubit(),
    child: const StoryArchiveScreen(),
  );
}

class StoryArchiveScreen extends StatefulWidget {
  const StoryArchiveScreen({super.key});

  @override
  _StoryArchiveScreenState createState() => _StoryArchiveScreenState();
}

class _StoryArchiveScreenState extends State<StoryArchiveScreen> {
  PageController? _pageController;
  int _currentPage = 0;
  List<bool> _isHovered = [];
  String _selectedLanguage = 'english';
  bool _isMobile = false;
  final translator = TranslationManager();

  @override
  void initState() {
    super.initState();
    context.read<StoryArchiveCubit>().fetchStories();
    _isHovered = List.generate(100, (_) => false);
    // We'll initialize the PageController in didChangeDependencies
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Get current screen size
    final screenWidth = MediaQuery.of(context).size.width;
    final newIsMobile = screenWidth < 800;

    // Only recreate controller if necessary (first time or size category changed)
    if (_pageController == null || _isMobile != newIsMobile) {
      // Save current page if controller already exists
      final currentPage = _pageController?.page?.round() ?? 0;

      // Dispose old controller if it exists
      _pageController?.dispose();

      // Create new controller with appropriate viewportFraction
      _pageController = PageController(
        viewportFraction: newIsMobile ? 0.85 : 0.35,
        initialPage: currentPage,
      );

      // Update the mobile status
      _isMobile = newIsMobile;

      // Set up page change listener
      _pageController!.addListener(_pageChangeListener);
    }
  }

  void _pageChangeListener() {
    if (!_pageController!.hasClients || _pageController!.page == null) return;

    final currentPage = _pageController!.page!.round();
    if (_currentPage != currentPage) {
      setState(() {
        _currentPage = currentPage;
      });
    }
  }

  @override
  void dispose() {
    _pageController?.dispose();
    super.dispose();
  }

  void _goToNextPage(int storiesLength) {
    if (_currentPage < storiesLength - 1 && _pageController != null) {
      _pageController!.animateToPage(
        _currentPage + 1,
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeOutQuint,
      );
    }
  }

  void _goToPreviousPage() {
    if (_currentPage > 0 && _pageController != null) {
      _pageController!.animateToPage(
        _currentPage - 1,
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeOutQuint,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    final isMobile = screenWidth < 600;
    final isTablet = screenWidth >= 600 && screenWidth < 1200;

    return SafeArea(
      child: Scaffold(
        body: Stack(
          children: [
            // Background image for the entire screen
            Positioned.fill(
              child: Image.asset(
                AppImages.homePageBackground,
                fit: BoxFit.cover,
              ),
            ),
            // Main content
            BlocBuilder<StoryArchiveCubit, StoryArchiveState>(
              builder: (context, state) {
                return state.when(
                  loading:
                      () => Container(
                        height: double.infinity,
                        decoration: const BoxDecoration(
                          image: DecorationImage(
                            image: AssetImage(
                              'assets/icons/mobile/bg_storygenerator_mobile.png',
                            ),
                            fit: BoxFit.cover,
                          ),
                        ),
                        child: Center(
                          child: LoadingAnimationWidget.twistingDots(
                            leftDotColor: const Color(0xFF1A1A3F),
                            rightDotColor: const Color(0xFFEA3799),
                            size: 100,
                          ),
                        ),
                      ),
                  loaded: (stories) {
                    if (_isHovered.length != stories.length) {
                      _isHovered = List.generate(stories.length, (_) => false);
                    }

                    return Scaffold(
                      backgroundColor: Colors.transparent,
                      body: Container(
                        margin: EdgeInsets.symmetric(
                          horizontal: 15.0,
                          vertical: 30.0,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.6),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Stack(
                          children: [
                            Align(
                              alignment: Alignment.topLeft,
                              child: Padding(
                                padding: const EdgeInsets.only(
                                  top: 20,
                                  left: 10,
                                ),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Image.asset(
                                      height: isMobile ? 30 : 40,
                                      AppImages.appLogo,
                                    ),
                                    Row(
                                      // spacing: -10,
                                      children: [
                                        PopupMenuButton<String>(
                                          icon: SvgPicture.asset(
                                            height: 30.0,
                                            fit: BoxFit.fill,
                                            'assets/icons/${_selectedLanguage}_flag.svg',
                                          ),
                                          itemBuilder:
                                              (BuildContext context) => [
                                                PopupMenuItem<String>(
                                                  value: 'english',
                                                  child: Row(
                                                    children: [
                                                      SvgPicture.asset(
                                                        'assets/icons/english_flag.svg',
                                                        fit: BoxFit.fill,
                                                        height: 20,
                                                      ),
                                                      const SizedBox(width: 8),
                                                      const Text('English'),
                                                    ],
                                                  ),
                                                ),
                                                PopupMenuItem<String>(
                                                  value: 'german',
                                                  child: Row(
                                                    children: [
                                                      SvgPicture.asset(
                                                        'assets/icons/german_flag.svg',
                                                        fit: BoxFit.fill,
                                                        height: 20,
                                                      ),
                                                      const SizedBox(width: 8),
                                                      const Text('German'),
                                                    ],
                                                  ),
                                                ),
                                                PopupMenuItem<String>(
                                                  value: 'turkish',
                                                  child: Row(
                                                    children: [
                                                      SvgPicture.asset(
                                                        'assets/icons/turkish_flag.svg',
                                                        fit: BoxFit.fill,
                                                        height: 20,
                                                      ),
                                                      const SizedBox(width: 8),
                                                      const Text('Turkish'),
                                                    ],
                                                  ),
                                                ),
                                              ],
                                          onSelected: (String value) {
                                            setState(() {
                                              _selectedLanguage = value;
                                            });
                                            switch (value) {
                                              case 'english':
                                                LanguageSettings()
                                                        .currentLanguage =
                                                    SupportedLanguage.english;
                                              case 'german':
                                                LanguageSettings()
                                                        .currentLanguage =
                                                    SupportedLanguage.german;
                                              case 'turkish':
                                                LanguageSettings()
                                                        .currentLanguage =
                                                    SupportedLanguage.turkish;
                                            }
                                          },
                                        ),
                                        PopupMenuButton<String>(
                                          icon: Icon(
                                            Icons.more_vert_rounded,
                                            size: 40.0,
                                            color: hexToColor('#424376'),
                                          ),
                                          onSelected: (String value) {
                                            if (value == 'logout') {
                                              context
                                                  .read<StoryArchiveCubit>()
                                                  .signOut();
                                              Navigator.pop(context);
                                              Navigator.pushNamed(
                                                context,
                                                AppRoutes.login,
                                              );
                                            } else if (value == 'feedback') {
                                              _showFeedbackDialog(context);
                                            } else if (value ==
                                                'subscription plan') {
                                              Navigator.pushNamed(
                                                context,
                                                AppRoutes.subscription,
                                              );
                                            }
                                          },
                                          itemBuilder:
                                              (BuildContext context) => [
                                                PopupMenuItem<String>(
                                                  value: 'logout',
                                                  child: Row(
                                                    children: [
                                                      Icon(
                                                        Icons.logout,
                                                        color: hexToColor(
                                                          '#424376',
                                                        ),
                                                      ),
                                                      const SizedBox(width: 8),
                                                      const Text('Logout'),
                                                    ],
                                                  ),
                                                ),
                                                PopupMenuItem<String>(
                                                  value: 'feedback',
                                                  child: Row(
                                                    children: [
                                                      Icon(
                                                        Icons.feedback,
                                                        color: hexToColor(
                                                          '#424376',
                                                        ),
                                                      ),
                                                      const SizedBox(width: 8),
                                                      const Text('Feedback'),
                                                    ],
                                                  ),
                                                ),
                                                PopupMenuItem<String>(
                                                  value: 'subscription plan',
                                                  child: Row(
                                                    children: [
                                                      Icon(
                                                        Icons.subscriptions,
                                                        color: hexToColor(
                                                          '#424376',
                                                        ),
                                                      ),
                                                      const SizedBox(width: 8),
                                                      const Text(
                                                        'Subscription Plan',
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ],
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            SafeArea(
                              child: Center(
                                child: Container(
                                  width: screenWidth,
                                  constraints: BoxConstraints(
                                    maxHeight: screenHeight,
                                  ),
                                  child: Padding(
                                    padding: EdgeInsets.fromLTRB(
                                      0,
                                      isMobile ? 80 : 60,
                                      0,
                                      30,
                                    ),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      children: [
                                        // Header text
                                        SizedBox(height: 20),

                                        Text(
                                          translator.translate('memory_wall'),
                                          style: TextStyle(
                                            fontFamily: 'PlaypenSans',
                                            fontWeight: FontWeight.w700,
                                            fontSize: isMobile ? 24 : 40,
                                            color: hexToColor('#424376'),
                                          ),
                                        ),
                                        Text(
                                          translator.translate(
                                            'where_every_story_becomes_a_memory',
                                          ),
                                          style: TextStyle(
                                            fontFamily: 'PlaypenSans',
                                            fontWeight: FontWeight.w300,
                                            fontSize: 14,
                                            color: hexToColor('#424376'),
                                          ),
                                        ),

                                        const SizedBox(height: 10),

                                        // Main story carousel
                                        Expanded(
                                          child: Column(
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            children: [
                                              SizedBox(
                                                height: 400,
                                                child:
                                                    stories.isEmpty
                                                        ? _buildEmptyState()
                                                        : _buildStoryCarousel(
                                                          stories,
                                                          isMobile,
                                                          isTablet,
                                                        ),
                                              ),
                                            ],
                                          ),
                                        ),

                                        // Action buttons at bottom
                                        _buildActionButtons(),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                  error: (message) => Center(child: Text('Error: $message')),
                  unauthenticated:
                      () => const Center(
                        child: Text('Please log in to view your stories.'),
                      ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          translator.translate('no_recent_stories'),
          style: TextStyle(
            fontFamily: 'PlaypenSans',
            fontSize: 20,
            fontWeight: FontWeight.w500,
            color: Colors.grey[400],
          ),
        ),
        const SizedBox(height: 30),
        // Image.asset(
        //   'assets/images/empty_state.png',
        //   height: 150,
        // ),
      ],
    );
  }

  Widget _buildStoryCarousel(
    List<dynamic> stories,
    bool isMobile,
    bool isTablet,
  ) {
    // Calculate dimensions based on screen size
    // final cardWidth = isMobile ? 300.0 : isTablet ? 400.0 : 450.0;

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // Left navigation button
        if (stories.length > 1)
          Visibility(
            visible: !isMobile,
            child: Padding(
              padding: EdgeInsets.only(left: isMobile ? 10.0 : 20.0),
              child: _buildNavButton(
                'assets/icons/mobile/previous_button_mobile.png',
                _goToPreviousPage,
                _currentPage > 0,
                isMobile,
              ),
            ),
          ),

        // Carousel in the middle
        Expanded(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: isMobile ? 10.0 : 20.0),
            child: Stack(
              children: [
                if (_pageController != null)
                  Center(
                    child: PageView.builder(
                      controller: _pageController,
                      itemCount: stories.length,
                      itemBuilder: (context, index) {
                        final storyData = stories[index];
                        final characterDetails = storyData['characterDetails'];
                        final storyDetails = storyData['storyDetails'];
                        final characterName = characterDetails['name'];
                        final age = characterDetails['age'];
                        final storyTheme = storyDetails['selectedTopic'];
                        final storyTitle =
                            '$characterName\'s $storyTheme Story';
                        final language =
                            storyDetails['storyLanguage'] == 'en'
                                ? 'english'
                                : storyDetails['storyLanguage'] == 'de'
                                ? 'german'
                                : 'turkish';

                        // Calculate the distance from current page for animation
                        double pageOffset = 0.0;

                        if (_pageController!.hasClients &&
                            _pageController!.position.haveDimensions) {
                          pageOffset = (_pageController!.page! - index).abs();
                          if (pageOffset > 1.0) pageOffset = 1.0;
                        }

                        return AnimatedContainer(
                          duration: const Duration(milliseconds: 300),
                          curve: Curves.easeOutQuint,
                          margin: EdgeInsets.symmetric(
                            vertical:
                                isMobile
                                    ? 10
                                    : 20 +
                                        (pageOffset *
                                            40), // Move non-active cards down
                          ),
                          child: MouseRegion(
                            onEnter: (_) {
                              setState(() {
                                _isHovered[index] = true;
                              });
                            },
                            onExit: (_) {
                              setState(() {
                                _isHovered[index] = false;
                              });
                            },
                            child: GestureDetector(
                              onTap: () {
                                if (_currentPage != index) {
                                  // If tapping a side card, animate to it
                                  _pageController!.animateToPage(
                                    index,
                                    duration: const Duration(milliseconds: 400),
                                    curve: Curves.easeOutQuint,
                                  );
                                } else {
                                  // Only navigate if it's the center card
                                  _navigateToStoryDetails(
                                    storyData,
                                    age,
                                    language,
                                  );
                                }
                              },

                              child: Opacity(
                                opacity: _currentPage == index ? 1.0 : 0.7,
                                child: Transform.scale(
                                  scale: 1.0 - (pageOffset * 0.15),
                                  // Scale down non-active cards
                                  child: Card(
                                    elevation: _currentPage == index ? 8 : 2,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                    child: SizedBox(
                                      child: Column(
                                        mainAxisSize: MainAxisSize.min,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.stretch,
                                        children: [
                                          // Story image with proper aspect ratio
                                          Expanded(
                                            child: Stack(
                                              fit: StackFit.expand,
                                              children: [
                                                ClipRRect(
                                                  borderRadius:
                                                      const BorderRadius.vertical(
                                                        top: Radius.circular(
                                                          20,
                                                        ),
                                                      ),
                                                  child:
                                                      (storyData['imageUrl'] !=
                                                                  null &&
                                                              storyData['imageUrl']
                                                                  is List &&
                                                              storyData['imageUrl']
                                                                      .length >
                                                                  index)
                                                          ? Image.network(
                                                            storyData['imageUrl'][index],
                                                            fit: BoxFit.cover,
                                                            loadingBuilder: (
                                                              context,
                                                              child,
                                                              loadingProgress,
                                                            ) {
                                                              if (loadingProgress ==
                                                                  null)
                                                                return child;
                                                              return Center(
                                                                child: CircularProgressIndicator(
                                                                  value:
                                                                      loadingProgress.expectedTotalBytes !=
                                                                              null
                                                                          ? loadingProgress.cumulativeBytesLoaded /
                                                                              loadingProgress.expectedTotalBytes!
                                                                          : null,
                                                                  color:
                                                                      hexToColor(
                                                                        '#A283FF',
                                                                      ),
                                                                ),
                                                              );
                                                            },
                                                            errorBuilder: (
                                                              context,
                                                              error,
                                                              stackTrace,
                                                            ) {
                                                              return Container(
                                                                color:
                                                                    Colors
                                                                        .grey[200],
                                                                child: const Center(
                                                                  child: Icon(
                                                                    Icons
                                                                        .image_not_supported,
                                                                    size: 50,
                                                                    color:
                                                                        Colors
                                                                            .grey,
                                                                  ),
                                                                ),
                                                              );
                                                            },
                                                          )
                                                          : null,
                                                ),

                                                // Delete button at top right
                                                Positioned(
                                                  top: 12,
                                                  right: 12,
                                                  child: Material(
                                                    color: Colors.transparent,
                                                    child: InkWell(
                                                      onTap: () {
                                                        _showDeleteConfirmation(
                                                          context,
                                                          storyData['storyId'],
                                                          index,
                                                        );
                                                      },
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                            25,
                                                          ),
                                                      child: Container(
                                                        padding:
                                                            const EdgeInsets.all(
                                                              8,
                                                            ),
                                                        decoration: BoxDecoration(
                                                          color: Colors.white
                                                              .withOpacity(0.9),
                                                          shape:
                                                              BoxShape.circle,
                                                          boxShadow: [
                                                            BoxShadow(
                                                              color: Colors
                                                                  .black
                                                                  .withOpacity(
                                                                    0.2,
                                                                  ),
                                                              blurRadius: 8,
                                                              offset:
                                                                  const Offset(
                                                                    0,
                                                                    2,
                                                                  ),
                                                            ),
                                                          ],
                                                        ),
                                                        child: Icon(
                                                          Icons.delete_outline,
                                                          color: hexToColor(
                                                            '#5B5D9E',
                                                          ),
                                                          size:
                                                              isMobile
                                                                  ? 20
                                                                  : 24,
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ),

                                                // Hover overlay with read button
                                                if ((_isHovered[index] &&
                                                        _currentPage ==
                                                            index) ||
                                                    (!isMobile &&
                                                        _currentPage == index))
                                                  Container(
                                                    decoration: BoxDecoration(
                                                      gradient: LinearGradient(
                                                        begin:
                                                            Alignment.topCenter,
                                                        end:
                                                            Alignment
                                                                .bottomCenter,
                                                        colors: [
                                                          Colors.black
                                                              .withOpacity(0.1),
                                                          Colors.black
                                                              .withOpacity(0.5),
                                                        ],
                                                      ),
                                                      borderRadius:
                                                          const BorderRadius.vertical(
                                                            top:
                                                                Radius.circular(
                                                                  20,
                                                                ),
                                                          ),
                                                    ),
                                                    child: Center(
                                                      child: ElevatedButton.icon(
                                                        onPressed: () {
                                                          _navigateToStoryDetails(
                                                            storyData,
                                                            age,
                                                            language,
                                                          );
                                                        },
                                                        icon: const Icon(
                                                          Icons.arrow_forward,
                                                          color: Colors.white,
                                                        ),
                                                        label: const Text(
                                                          'Read',
                                                          style: TextStyle(
                                                            fontFamily:
                                                                'PlaypenSans',
                                                            fontWeight:
                                                                FontWeight.w400,
                                                            fontSize: 16,
                                                            color: Colors.white,
                                                          ),
                                                        ),
                                                        style: ElevatedButton.styleFrom(
                                                          backgroundColor:
                                                              Colors.black
                                                                  .withOpacity(
                                                                    0.6,
                                                                  ),
                                                          foregroundColor:
                                                              Colors.white,
                                                          elevation: 0,
                                                          shape:
                                                              const StadiumBorder(),
                                                          padding:
                                                              const EdgeInsets.symmetric(
                                                                horizontal: 30,
                                                                vertical: 12,
                                                              ),
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                              ],
                                            ),
                                          ),

                                          // Story details text
                                          Container(
                                            padding: const EdgeInsets.all(16),
                                            decoration: const BoxDecoration(
                                              color: Colors.white,
                                              borderRadius:
                                                  BorderRadius.vertical(
                                                    bottom: Radius.circular(20),
                                                  ),
                                            ),
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  children: [
                                                    Container(
                                                      padding:
                                                          const EdgeInsets.symmetric(
                                                            horizontal: 8,
                                                            vertical: 3,
                                                          ),
                                                      decoration: BoxDecoration(
                                                        color: hexToColor(
                                                          '#424376',
                                                        ),
                                                        borderRadius:
                                                            BorderRadius.circular(
                                                              20,
                                                            ),
                                                      ),
                                                      child: Text(
                                                        '$characterName, $age',
                                                        style: TextStyle(
                                                          fontFamily:
                                                              'PlaypenSans',
                                                          fontSize:
                                                              isMobile
                                                                  ? 10
                                                                  : 12,
                                                          color: Colors.white,
                                                        ),
                                                      ),
                                                    ),
                                                    // Language flag
                                                    Container(
                                                      width: isMobile ? 20 : 24,
                                                      height:
                                                          isMobile ? 15 : 18,
                                                      decoration: BoxDecoration(
                                                        borderRadius:
                                                            BorderRadius.circular(
                                                              3,
                                                            ),
                                                        border: Border.all(
                                                          color:
                                                              Colors
                                                                  .grey
                                                                  .shade300,
                                                          width: 0.5,
                                                        ),
                                                      ),
                                                      child: ClipRRect(
                                                        borderRadius:
                                                            BorderRadius.circular(
                                                              3,
                                                            ),
                                                        child: SvgPicture.asset(
                                                          'assets/icons/${language}_flag.svg',
                                                          fit: BoxFit.cover,
                                                        ),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                                const SizedBox(height: 8),
                                                Text(
                                                  storyTitle,
                                                  style: TextStyle(
                                                    fontFamily: 'PlaypenSans',
                                                    fontWeight: FontWeight.w500,
                                                    fontSize:
                                                        isMobile ? 14 : 18,
                                                    color: hexToColor(
                                                      '#424376',
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
              ],
            ),
          ),
        ),

        // Right navigation button
        if (stories.length > 1)
          Visibility(
            visible: !isMobile,
            child: Padding(
              padding: EdgeInsets.only(right: isMobile ? 10.0 : 40.0),
              child: _buildNavButton(
                'assets/icons/mobile/next_button_mobile.png',
                () => _goToNextPage(stories.length),
                _currentPage < stories.length - 1,
                isMobile,
              ),
            ),
          ),
      ],
    );
  }

  Future<bool> _showFeedbackDialog(BuildContext bContext) async {
    // Keep your original implementation
    int selectedRating = 0;
    TextEditingController feedbackController = TextEditingController();

    final result = await showDialog(
      context: bContext,
      builder: (BuildContext context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12.0),
          ),
          title: const Text(
            'We Value Your Feedback',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontFamily: 'PlaypenSans',
              color: Color(0xFF424376),
              fontSize: 20.0,
            ),
            textAlign: TextAlign.center,
          ),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  'Please let us know about your experience. Your feedback helps us improve!',
                  style: TextStyle(fontSize: 14.0, fontFamily: 'PlaypenSans'),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 20),
                TextField(
                  controller: feedbackController,
                  style: const TextStyle(
                    fontSize: 14.0,
                    fontFamily: 'PlaypenSans',
                  ),
                  decoration: const InputDecoration(
                    hintText: 'Write your feedback here...',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.all(Radius.circular(10.0)),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.blue, width: 2.0),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.grey, width: 1.0),
                    ),
                    contentPadding: EdgeInsets.symmetric(
                      vertical: 12.0,
                      horizontal: 10.0,
                    ),
                  ),
                  maxLines: 3,
                ),
                const SizedBox(height: 20),
                const Text(
                  'Rate Your Experience',
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 16.0,
                    fontFamily: 'PlaypenSans',
                    color: Color(0xFF424376),
                  ),
                ),
                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(5, (index) {
                    return IconButton(
                      icon: Icon(
                        index < selectedRating ? Icons.star : Icons.star_border,
                        color: Colors.amber,
                        size: 30.0,
                      ),
                      onPressed: () {
                        selectedRating = index + 1;
                        (context as Element).markNeedsBuild();
                      },
                    );
                  }),
                ),
              ],
            ),
          ),
          actionsAlignment: MainAxisAlignment.spaceEvenly,
          actions: [
            Row(
              children: [
                Expanded(
                  child: FluidPressButton(
                    width: double.infinity,
                    height: 40,
                    topColor: hexToColor('#5B5D9E'),
                    bottomColor: hexToColor('#424376'),
                    borderColor: hexToColor('#363865'),
                    borderRadius: 15,
                    child: () {
                      return Center(
                        child: Text(
                          style: TextStyle(
                            fontFamily: 'PlaypenSans',
                            fontWeight: FontWeight.w900,
                            fontSize: 18,
                            color: Colors.white,
                          ),
                          AppStrings.send,
                        ),
                      );
                    },
                    onPressed: () async {
                      String feedback = feedbackController.text;
                      int rating = selectedRating;

                      try {
                        context.read<StoryArchiveCubit>().saveFeedbackAndRating(
                          feedback,
                          rating,
                        );
                        Navigator.pop(context);
                      } catch (e) {
                        debugPrint('Error saving feedback and rating: $e');
                      }
                    },
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: FluidPressButton(
                    width: double.infinity,
                    height: 40,
                    topColor: hexToColor('#5B5D9E'),
                    bottomColor: hexToColor('#424376'),
                    borderColor: hexToColor('#363865'),
                    borderRadius: 15,
                    child: () {
                      return Center(
                        child: Text(
                          style: TextStyle(
                            fontFamily: 'PlaypenSans',
                            fontWeight: FontWeight.w900,
                            fontSize: 18,
                            color: Colors.white,
                          ),
                          AppStrings.cancel,
                        ),
                      );
                    },
                    onPressed: () async {
                      Navigator.pop(context);
                    },
                  ),
                ),
              ],
            ),
          ],
        );
      },
    );
    return result;
  }

  Widget _buildNavButton(
    String icon,
    VoidCallback onPressed,
    bool isActive,
    bool isMobile,
  ) {
    return AnimatedOpacity(
      opacity: isActive ? 1.0 : 0.3,
      duration: const Duration(milliseconds: 200),
      child: Material(
        elevation: 4,
        shadowColor: hexToColor('#424376').withOpacity(0.3),
        shape: const CircleBorder(),
        child: ClipOval(
          child: Container(
            width: 40,
            height: 40,
            decoration: const BoxDecoration(color: Colors.white),
            child: IconButton(
              icon: Image.asset(
                icon,
                fit: BoxFit.fill,
                width: isMobile ? 100 : 200,
              ),
              color: hexToColor('#424376'),
              onPressed: isActive ? onPressed : null,
              splashRadius: 24,
              padding: EdgeInsets.zero,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildActionButtons() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          FluidPressButton(
            width: 250,
            height: 45,
            topColor: hexToColor('#5B5D9E'),
            bottomColor: hexToColor('#424376'),
            borderColor: hexToColor('#363865'),
            borderRadius: 15,
            child: () {
              return Center(
                child: Text(
                  AppStrings.createYourStory,
                  style: AppTextStyle.textStyleTwentyW700WhiteClr,
                ),
              );
            },
            onPressed: () async {
              Navigator.pushNamed(
                context,
                AppRoutes.storyCreationInformation,
                arguments: {'userJourneyType': 'StoryGenerator'},
              );
            },
          ),
          const SizedBox(width: 20),
        ],
      ),
    );
  }

  void _showDeleteConfirmation(
    BuildContext context,
    String storyId,
    int index,
  ) {
    showDialog(
      context: context,
      builder:
          (dialogContext) => AlertDialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            title: Row(
              children: [
                Icon(
                  Icons.warning_amber_rounded,
                  color: hexToColor('#EF4444'),
                  size: 28,
                ),
                const SizedBox(width: 12),
                const Text(
                  'Delete Story?',
                  style: TextStyle(
                    fontFamily: 'PlaypenSans',
                    fontWeight: FontWeight.w700,
                    fontSize: 20,
                  ),
                ),
              ],
            ),
            content: const Text(
              'Are you sure you want to delete this story? This action cannot be undone.',
              style: TextStyle(fontFamily: 'PlaypenSans', fontSize: 15),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(dialogContext),
                child: Text(
                  'Cancel',
                  style: TextStyle(
                    fontFamily: 'PlaypenSans',
                    fontWeight: FontWeight.w600,
                    color: hexToColor('#424376'),
                  ),
                ),
              ),
              FluidPressButton(
                width: 120,
                height: 40,
                topColor: hexToColor('#5B5D9E'),
                bottomColor: hexToColor('#424376'),
                borderColor: hexToColor('#363865'),
                borderRadius: 15,
                child: () {
                  return Center(
                    child: Text(
                      AppStrings.delete,
                      style: AppTextStyle.textStyleSixteenW500WhiteClr,
                    ),
                  );
                },
                onPressed: () async {
                  Navigator.pop(dialogContext);
                  // Delete the story
                  await context.read<StoryArchiveCubit>().deleteStory(storyId);
                  // Show success message
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: const Text(
                        'Story deleted successfully',
                        style: TextStyle(fontFamily: 'PlaypenSans'),
                      ),
                      backgroundColor: hexToColor('#424376'),
                      duration: const Duration(seconds: 2),
                    ),
                  );
                },
              ),
              // ElevatedButton(
              //   onPressed: () async {
              //     Navigator.pop(dialogContext);
              //     // Delete the story
              //     await context.read<StoryArchiveCubit>().deleteStory(storyId);
              //     // Show success message
              //     ScaffoldMessenger.of(context).showSnackBar(
              //       SnackBar(
              //         content: const Text(
              //           'Story deleted successfully',
              //           style: TextStyle(fontFamily: 'PlaypenSans'),
              //         ),
              //         backgroundColor: hexToColor('#424376'),
              //         duration: const Duration(seconds: 2),
              //       ),
              //     );
              //   },
              //   style: ElevatedButton.styleFrom(
              //     backgroundColor: hexToColor('#EF4444'),
              //     shape: RoundedRectangleBorder(
              //       borderRadius: BorderRadius.circular(12),
              //     ),
              //   ),
              //   child: const Text(
              //     'Delete',
              //     style: TextStyle(
              //       fontFamily: 'PlaypenSans',
              //       fontWeight: FontWeight.w700,
              //       color: Colors.white,
              //     ),
              //   ),
              // ),
            ],
          ),
    );
  }

  void _navigateToStoryDetails(
    dynamic storyData,
    dynamic age,
    dynamic language,
  ) {
    try {
      final mergedParagraphs = context
          .read<StoryArchiveCubit>()
          .getMergedParagraphs(List<String>.from(storyData['storyText']));

      final StoryModel storyDetails = StoryModel(
        resultText: mergedParagraphs,
        imageList: List<String>.from(storyData['imageUrl']),
        audioList: List<String>.from(storyData['audioUrl']),
        storyId: storyData['storyId'],
      );

      Navigator.pushNamed(
        context,
        AppRoutes.storyGenerator,
        arguments: {
          'storyDetails': storyDetails,
          'isArchieve': true,
          'characterAge': age,
          'language': language,
        },
      );
    } catch (e) {
      debugPrint('Error navigating to story: $e');
    }
  }
}
