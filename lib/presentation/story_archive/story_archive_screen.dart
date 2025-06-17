import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

import '../../constant/app_colors.dart';
import '../../constant/app_images.dart';
import '../../constant/app_strings.dart';
import '../../constant/app_textstyle.dart';
import '../../model/model_story.dart';
import '../../routes/routes.dart';
import '../../widget/custom_button.dart';
import '../utils/color_utils.dart';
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
  bool _isMobile = false;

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

    return Scaffold(
      body: Stack(
        children: [
          // Background image for the entire screen


          // Main content
          BlocBuilder<StoryArchiveCubit, StoryArchiveState>(
            builder: (context, state) {
              return state.when(
                loading: () => Center(
                  child: LoadingAnimationWidget.twistingDots(
                    leftDotColor: const Color(0xFF1A1A3F),
                    rightDotColor: const Color(0xFFEA3799),
                    size: 100,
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
                          horizontal: isMobile ? 10.0 : 40.0,
                          vertical: isMobile ? 10.0 : 40.0),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.6),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Stack(
                        children: [

                          Positioned(
                            top: 30,
                            right : 10,
                            child: CustomTextIconButton(
                                buttonName:  "",
                                iconName: AppImages.logoutIcon,
                                isIcon: true,
                                isTextOnly: false,
                                whiteBorderRadius: BorderRadius.circular(14),
                                height: 50,
                                width: 50,
                                buttonColor: AppColors.darkPinkClr,
                                textStyle: AppTextStyle.textStyleTwentyW700WhiteClr,
                                borderRadius: BorderRadius.circular(15),
                                onTap: () {
                                  context
                                      .read<StoryArchiveCubit>()
                                      .signOut();
                                  Navigator.pop(context);
                                  Navigator.pushNamed(
                                    context,
                                    AppRoutes.login,
                                  );

                                }),
                          ),

                          // Main content
                          SafeArea(
                            child: Center(
                              child: Container(
                                width: screenWidth,
                                constraints: BoxConstraints(
                                  maxHeight: screenHeight,
                                ),
                                child: Padding(
                                  padding: EdgeInsets.fromLTRB(
                                      0, isMobile ? 80 : 60, 0, 30),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      // Header text
                                      Text(
                                        'My Library!',
                                        style: TextStyle(
                                          fontFamily: 'PlaypenSans',
                                          fontWeight: FontWeight.w500,
                                          fontSize: 14,
                                          color: hexToColor('#424376'),
                                        ),
                                      ),
                                      Text(
                                        'Memory Wall',
                                        style: TextStyle(
                                          fontFamily: 'PlaypenSans',
                                          fontWeight: FontWeight.w700,
                                          fontSize: isMobile ? 24 : 40,
                                          color: hexToColor('#424376'),
                                        ),
                                      ),
                                      Text(
                                        'Where every story becomes a memory',
                                        style: TextStyle(
                                          fontFamily: 'PlaypenSans',
                                          fontWeight: FontWeight.w300,
                                          fontSize: 14,
                                          color: hexToColor('#424376'),
                                        ),
                                      ),

                                      const SizedBox(height: 30),

                                      // Main story carousel
                                      Expanded(
                                        child: stories.isEmpty
                                            ? _buildEmptyState()
                                            : _buildStoryCarousel(
                                                stories, isMobile, isTablet),
                                      ),

                                      // Action buttons at bottom
                                      SizedBox(height: isMobile ? 10 : 40),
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
                unauthenticated: () => const Center(
                  child: Text('Please log in to view your stories.'),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          'No Recent Stories',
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
      List<dynamic> stories, bool isMobile, bool isTablet) {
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
                        final language = storyDetails['storyLanguage'];

                        // Calculate the distance from current page for animation
                        double pageOffset = 0.0;
                        if (_pageController!.position.haveDimensions) {
                          pageOffset = (_currentPage - index).abs().toDouble().clamp(0.0, 1.0);
                          if (pageOffset > 1.0) pageOffset = 1.0;
                        }

                        return AnimatedContainer(
                          duration: const Duration(milliseconds: 300),
                          curve: Curves.easeOutQuint,
                          margin: EdgeInsets.symmetric(
                            vertical: isMobile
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
                                      storyData, age, language);
                                }
                              },
                              child: Opacity(
                                opacity: _currentPage == index ? 1.0 : 0.7,
                                child: Transform.scale(
                                  scale: 1.0 -
                                      (pageOffset *
                                          0.15), // Scale down non-active cards
                                  child: Card(
                                    elevation: _currentPage == index ? 8 : 2,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                    child: SizedBox(
                                      // width: cardWidth,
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
                                                      const BorderRadius
                                                          .vertical(
                                                          top: Radius.circular(
                                                              20)),
                                                  child: Image.network(
                                                    storyData['imageUrl'][0],
                                                    fit: BoxFit.cover,
                                                    loadingBuilder: (context,
                                                        child,
                                                        loadingProgress) {
                                                      if (loadingProgress ==
                                                          null) return child;
                                                      return Center(
                                                        child:
                                                            CircularProgressIndicator(
                                                          value: loadingProgress
                                                                      .expectedTotalBytes !=
                                                                  null
                                                              ? loadingProgress
                                                                      .cumulativeBytesLoaded /
                                                                  loadingProgress
                                                                      .expectedTotalBytes!
                                                              : null,
                                                          color: hexToColor(
                                                              '#A283FF'),
                                                        ),
                                                      );
                                                    },
                                                    errorBuilder: (context,
                                                        error, stackTrace) {
                                                      return Container(
                                                        color: Colors.grey[200],
                                                        child: const Center(
                                                          child: Icon(
                                                              Icons
                                                                  .image_not_supported,
                                                              size: 50,
                                                              color:
                                                                  Colors.grey),
                                                        ),
                                                      );
                                                    },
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
                                                        end: Alignment
                                                            .bottomCenter,
                                                        colors: [
                                                          Colors.black
                                                              .withOpacity(0.1),
                                                          Colors.black
                                                              .withOpacity(0.5),
                                                        ],
                                                      ),
                                                      borderRadius:
                                                          const BorderRadius
                                                              .vertical(
                                                              top: Radius
                                                                  .circular(
                                                                      20)),
                                                    ),
                                                    child: Center(
                                                      child:
                                                          ElevatedButton.icon(
                                                        onPressed: () {
                                                          _navigateToStoryDetails(
                                                              storyData,
                                                              age,
                                                              language);
                                                        },
                                                        icon: const Icon(
                                                            Icons.arrow_forward,
                                                            color:
                                                                Colors.white),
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
                                                        style: ElevatedButton
                                                            .styleFrom(
                                                          backgroundColor:
                                                              Colors.black
                                                                  .withOpacity(
                                                                      0.6),
                                                          foregroundColor:
                                                              Colors.white,
                                                          elevation: 0,
                                                          shape:
                                                              const StadiumBorder(),
                                                          padding:
                                                              const EdgeInsets
                                                                  .symmetric(
                                                                  horizontal:
                                                                      30,
                                                                  vertical: 12),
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
                                                      bottom:
                                                          Radius.circular(20)),
                                            ),
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Row(
                                                  children: [
                                                    Container(
                                                      padding: const EdgeInsets
                                                          .symmetric(
                                                          horizontal: 8,
                                                          vertical: 3),
                                                      decoration: BoxDecoration(
                                                        color: hexToColor(
                                                            '#424376'),
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(20),
                                                      ),
                                                      child: Text(
                                                        '$characterName, $age',
                                                        style: TextStyle(
                                                          fontFamily:
                                                              'PlaypenSans',
                                                          fontSize: isMobile
                                                              ? 10
                                                              : 12,
                                                          color: Colors.white,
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
                                                    color:
                                                        hexToColor('#424376'),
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

  Widget _buildNavButton(
      String icon, VoidCallback onPressed, bool isActive, bool isMobile) {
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
            decoration: const BoxDecoration(
              color: Colors.white,
            ),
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
    return  Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0),
      child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [


                CustomTextIconButton(
                    buttonName:  AppStrings.createYourStory,
                    iconName: AppImages.arrowRightIcon,
                    isIcon: false,
                    isTextOnly: false,
                    whiteBorderRadius: BorderRadius.circular(14),
                    height: 40,

                    buttonColor: AppColors.darkPinkClr,
                    textStyle: AppTextStyle.textStyleTwentyW700WhiteClr,
                    borderRadius: BorderRadius.circular(15),
                    onTap: () {
                      Navigator.pushNamed(
                        context,
                        AppRoutes.storyCreationInformation,
                        arguments: {
                          'userJourneyType': 'StoryGenerator',
                        },
                      );

                    }),




                SizedBox(height: 20,),
                CustomTextIconButton(
                    buttonName:  AppStrings.printYourBooks,
                    iconName: AppImages.arrowRightIcon,
                    isIcon: false,
                    isTextOnly: false,
                    whiteBorderRadius: BorderRadius.circular(14),
                    height: 40,
                    buttonColor: AppColors.darkPinkClr,
                    textStyle: AppTextStyle.textStyleTwentyW700WhiteClr,
                    borderRadius: BorderRadius.circular(15),
                    onTap: () {
                      Navigator.pushNamed(
                        context,
                        AppRoutes.storyCreationInformation,
                        arguments: {
                          'userJourneyType': 'printBook',
                        },
                      );

                    }),


                const SizedBox(width: 20),

              ],
            ),
    );
  }

  void _navigateToStoryDetails(
      dynamic storyData, dynamic age, dynamic language) {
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
