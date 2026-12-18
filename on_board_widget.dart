import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../models/on_board_model.dart';

class OnBoardWidget extends StatelessWidget {
  const OnBoardWidget({
    super.key,
    required this.onBoard,
    required this.isFinish,
    required this.isVisibleSkip,
    required this.onStart,
    required this.onSkip,
  });

  final OnBoardModel onBoard;
  final bool isFinish;
  final bool isVisibleSkip;
  final VoidCallback onStart;
  final VoidCallback onSkip;

  static const purple = Color(0xff6554ee);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      child: Column(
        children: [
          Align(
            alignment: Alignment.centerRight,
            child: Visibility(
              visible: isVisibleSkip,
              maintainSize: true,
              maintainAnimation: true,
              maintainState: true,
              child: TextButton(
                onPressed: onSkip,
                child: const Text('Пропустить', style: TextStyle(color: purple)),
              ),
            ),
          ),
          Expanded(
            child: LayoutBuilder(
              builder: (context, constraints) {
                return SingleChildScrollView(
                  child: ConstrainedBox(
                    constraints: BoxConstraints(minHeight: constraints.maxHeight),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          width: 160,
                          height: 160,
                          decoration: const BoxDecoration(
                            shape: BoxShape.circle,
                            gradient: RadialGradient(
                              colors: [Color(0xffded9ff), Color(0xfff6f4ff)],
                            ),
                          ),
                          alignment: Alignment.center,
                          child: Container(
                            width: 88,
                            height: 88,
                            decoration: const BoxDecoration(
                              color: Colors.white,
                              shape: BoxShape.circle,
                            ),
                            alignment: Alignment.center,
                            child: SvgPicture.asset(onBoard.icon, width: 36, height: 36),
                          ),
                        ),
                        const SizedBox(height: 32),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 36),
                          child: Text(
                            onBoard.title,
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontSize: 24,
                              height: 1.25,
                              fontWeight: FontWeight.w700,
                              color: Color(0xff171524),
                            ),
                          ),
                        ),
                        const SizedBox(height: 12),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 24),
                          child: Text(
                            onBoard.desc,
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontSize: 14,
                              height: 1.4,
                              color: Color(0xff676477),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          SizedBox(
            width: double.infinity,
            height: 56,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: purple,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              onPressed: onStart,
              child: Text(isFinish ? 'Начать' : 'Далее'),
            ),
          ),
          const SizedBox(height: 12),
        ],
      ),
    );
  }
}
