
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lottie/lottie.dart';
import 'package:sample_google_maps3/onboarding_model.dart';






class AnimatedonboardingScreen extends StatefulWidget {
  const AnimatedonboardingScreen({super.key});

  @override
  State<AnimatedonboardingScreen> createState() =>
      _AnimatedonboardingScreenState();
}

class _AnimatedonboardingScreenState extends State<AnimatedonboardingScreen> {
  int currentIndex = 0;
  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 0, 0, 0),
      body: Stack(
        children: [
          CustomPaint(
            painter: ArcPaint(),
            child: SizedBox(
              height: size.height / 1.35,
              width: size.width,
            ),
          ),
          Positioned(
              top: 130,
              right: 0,
              left: 0,
              child: Lottie.asset(
                onboardintItems[currentIndex].lottieURL,
                width: 500,
                alignment: Alignment.topCenter,
              )),
          Align(
            alignment: Alignment.bottomCenter,
            child: SizedBox(
              height: 270,
              child: Column(
                children: [
                  Flexible(
                    child: PageView.builder(
                      itemCount: onboardintItems.length,
                      itemBuilder: (context, index) {
                        final items = onboardintItems[index];
                        return Column(
                          children: [
                            Text(
                              items.title,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 30,
                                color: Color.fromARGB(255, 255, 255, 255),
                              ),
                            ),
                            const SizedBox(height: 50),
                            Text(
                              items.subtitle,
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 18,
                                color: Color.fromARGB(115, 255, 255, 255),
                              ),
                            ),
                          ],
                        );
                      },
                      onPageChanged: (value){
                        setState(() {
                          currentIndex=value;
                        });
                      }
                    ),
                  ),
                   Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      for(int index=0; index<onboardintItems.length;index++)
                      dotIndicator(isSelected: index == currentIndex )

                    ],
                  ),
                  const SizedBox(height: 50),
                ],
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
  onPressed: () {
    context.go('/home');
    
  },
  backgroundColor: Colors.blue,
  child: Icon(Icons.next_plan, color: Colors.white,),
),

    );
  }
  Widget dotIndicator({required bool isSelected}){
    return Padding(padding: const EdgeInsets.only(right: 7),
    child: AnimatedContainer(duration: const Duration(microseconds: 500),
    height: isSelected ?8:6,
    width: isSelected ?8:6,
    decoration: BoxDecoration(shape: BoxShape.circle,
    color: isSelected ?const Color.fromARGB(255, 255, 255, 255) : const Color.fromARGB(66, 114, 114, 114)),
     ),);
  }
  
}

class ArcPaint extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {

    Path whiteArc = Path()
      ..moveTo(0, 0)
      ..lineTo(0, size.height - 180)
      ..quadraticBezierTo(
          size.width / 2, size.height - 60, size.width, size.height - 180)
      ..lineTo(size.width, size.height)
      ..lineTo(size.width, 0)
      ..close();
    canvas.drawPath(
        whiteArc, Paint()..color = const Color.fromARGB(255, 0, 0, 0));
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return false;
  }
}
