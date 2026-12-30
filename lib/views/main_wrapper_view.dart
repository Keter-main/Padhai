import 'package:flutter/material.dart';
import 'package:padhai/viewmodels/home_viewmodel.dart';
import 'package:padhai/viewmodels/main_wrapper_viewmodel.dart';
import 'package:padhai/viewmodels/profile_viewmodel.dart';
import 'package:padhai/viewmodels/study_viewmodel.dart';
import 'package:padhai/views/chat_view.dart';
import 'package:padhai/views/home_view.dart';
import 'package:padhai/views/profile_view.dart';
import 'package:padhai/views/quick_view.dart';
import 'package:padhai/views/study_view.dart';
import 'package:padhai/views/widgets/law_bottom_nav_bar.dart';

class MainWrapperView extends StatefulWidget {
  const MainWrapperView({super.key});

  @override
  State<MainWrapperView> createState() => _MainWrapperViewState();
}

class _MainWrapperViewState extends State<MainWrapperView> {
  final MainWrapperViewModel _viewModel = MainWrapperViewModel();
  final HomeViewModel _homeViewModel = HomeViewModel();
  final StudyViewModel _studyViewModel = StudyViewModel();
  final ProfileViewModel _profileViewModel = ProfileViewModel();

  late final List<Widget> _pages;

  @override
  void initState() {
    super.initState();
    _pages = [
      HomeView(
        viewModel: _homeViewModel,
        onNavigateToStudy: () => _handleTabTap(2),
        onNavigateToQuick: () => _handleTabTap(1),
      ),
      QuickView(onToolReturn: _homeViewModel.loadDashboard),
      StudyView(viewModel: _studyViewModel),
      const ChatView(),
      ProfileView(viewModel: _profileViewModel),
    ];
  }

  @override
  void dispose() {
    _viewModel.dispose();
    _homeViewModel.dispose();
    _studyViewModel.dispose();
    _profileViewModel.dispose();
    super.dispose();
  }

  void _handleTabTap(int index) {
    _viewModel.switchToTab(index);
    if (index == 0) {
      _homeViewModel.loadDashboard();
    } else if (index == 2) {
      _studyViewModel.loadStudyData();
    } else if (index == 4) {
      _profileViewModel.loadProfileData();
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _viewModel,
      builder: (context, _) {
        return Scaffold(
          body: IndexedStack(index: _viewModel.currentIndex, children: _pages),
          bottomNavigationBar: LawBottomNavBar(
            currentIndex: _viewModel.currentIndex,
            onTap: _handleTabTap,
          ),
        );
      },
    );
  }
}
