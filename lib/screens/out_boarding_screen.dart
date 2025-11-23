import 'package:flutter/material.dart';
import 'package:ui_flutter_pro/widgets/out_boarding_content.dart';

import '../widgets/out_boarding_indicator.dart';

class OutBoardingScreen extends StatefulWidget {
  const OutBoardingScreen({super.key});

  @override
  State<OutBoardingScreen> createState() => _OutBoardingScreenState();
}

// لعمل حجم للبيج فيو عرض الشاشة وطول 500 ونستطيع اضافة عناصر على الشاشة بجانبها

class _OutBoardingScreenState extends State<OutBoardingScreen> {
  late PageController _pageController;

  int _currentPage = 0;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _pageController = PageController();
  }

  @override
  void dispose() {
    // TODO: implement dispose
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Align(
            alignment: AlignmentDirectional.topEnd,
            child: Visibility(
              visible: _currentPage < 2,
              replacement: TextButton(
                  onPressed: () => Navigator.pushReplacementNamed(context, '/login_screen'),
                  child: Text('START')),
              child: TextButton(
                  onPressed: () => _pageController.animateToPage(2, duration: Duration(seconds: 1), curve: Curves.easeInOut),
                  child: Text('SKIP'),
              ),
            ),
          ),
          ConstrainedBox(
            // لعمل حجم للبيج فيو عرض الشاشة وطول 500 ونستطيع اضافة عناصر على الشاشة بجانبها
            constraints: BoxConstraints(
              minWidth: 0,
              maxWidth: double.infinity,
              minHeight: 0,
              maxHeight: 500,
            ),
            child: PageView(
              // ايضا يوجد حل السيد بوكس واعطيه الحجم الثابت
              controller: _pageController,
              scrollDirection: Axis.horizontal,
              onPageChanged: (value) {
                _currentPage = value;
                print('the Page: #$value');
              },
              children: [
                OutBoardingContent(),
                OutBoardingContent(),
                OutBoardingContent(),
              ],
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              IconButton(
                color: _currentPage == 0 ? Colors.grey : Colors.black,
                onPressed: () {
                  _pageController.previousPage(
                    duration: Duration(seconds: 1),
                    curve: Curves.easeInOut,
                  );
                },
                icon: Icon(Icons.arrow_back_ios),
              ),
              Visibility(
                // يعني خليها ظاهرة لما يكون قبل الصفحة الاخيرة والدوال الثلاثة للحفاظ على المساحة
                visible: _currentPage < 2,
                maintainState: true,
                maintainAnimation: true,
                maintainSize: true,
                child: IconButton(
                  onPressed: () {
                    _pageController.nextPage(
                      duration: Duration(seconds: 1),
                      curve: Curves.easeIn,
                    );
                  },
                  icon: Icon(Icons.arrow_forward_ios),
                ),
              ),
            ],
          ),
          SizedBox(height: 30),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              OutBoardingIndicator(
                isSelected: _currentPage == 0,
                margenEnd: 10,
              ),
              OutBoardingIndicator(
                isSelected: _currentPage == 1,
                margenEnd: 10,
              ),
              OutBoardingIndicator(isSelected: _currentPage == 2),
            ],
          ),
          SizedBox(height: 30),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Visibility(
              visible: _currentPage == 2 ,
              maintainAnimation: true,
              maintainState: true,
              maintainSize: true,
              child: ElevatedButton(
                onPressed: () => Navigator.pushReplacementNamed(context, '/login_screen'),
                child: Text('Start'),
                style: ElevatedButton.styleFrom(
                  minimumSize: Size(double.infinity, 50),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
