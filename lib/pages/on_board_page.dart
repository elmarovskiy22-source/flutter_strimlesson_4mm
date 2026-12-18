import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import '../models/on_board_model.dart';
import '../router/app_router.dart';
import '../widgets/on_board_widget.dart';

@RoutePage()
class OnBoardPage extends StatefulWidget {
  const OnBoardPage({super.key});

  @override
  State<OnBoardPage> createState() => _OnBoardPageState();
}

class _OnBoardPageState extends State<OnBoardPage> {
  final _pageController = PageController();

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _goToPage(int index) {
    _pageController.animateToPage(
      index,
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeIn,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff6f4ff),
      body: SafeArea(
        child: PageView.builder(
          controller: _pageController,
          itemCount: listOnBoard.length,
          itemBuilder: (context, index) {
            final isFinish = index == listOnBoard.length - 1;
            return OnBoardWidget(
              onBoard: listOnBoard[index],
              isFinish: isFinish,
              isVisibleSkip: !isFinish,
              onStart: () {
                if (isFinish) {
                  context.router.replace(const MainRoute());
                } else {
                  _goToPage(index + 1);
                }
              },
              onSkip: () => _goToPage(listOnBoard.length - 1),
            );
          },
        ),
      ),
    );
  }
}
