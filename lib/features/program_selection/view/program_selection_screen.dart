import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../app/helpers/assets_helper.dart';
import '../../../app/theme/app_theme.dart';
import '../../serial_communication/helper.dart';
import '../../serial_communication/provider.dart';

class ProgramSelectionScreen extends ConsumerStatefulWidget {
  const ProgramSelectionScreen({super.key});

  @override
  ConsumerState createState() => _ProgramSelectionScreenState();
}

class _ProgramSelectionScreenState
    extends ConsumerState<ProgramSelectionScreen> {
  @override
  Widget build(BuildContext context) {
    final serial = ref.watch(serialProvider);

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  GestureDetector(
                    onTap: () {
                      context.go('/');
                    },
                    child: SizedBox(
                      height: 0.15.sh,
                      child: Image.asset(AssetsHelper.logoFullColored),
                    ),
                  ),
                  Expanded(
                    child: Align(
                      alignment: Alignment.centerRight,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: Column(
                          children: [
                            Text(
                              'الرجاء اختيار برنامج الغسيل',
                              style: TextStyle(fontSize: 0.04.sh),
                              overflow: TextOverflow.ellipsis,
                            ),
                            Text(
                              'Please choose a Program',
                              style: TextStyle(fontSize: 0.04.sh),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  buildProgramCard(
                    arabicTitle: 'اقتصادي',
                    englishTitle: 'Economic',
                    checkList: [true, false, false, false],
                    price: 30,
                    onTap: () {
                      context.go('/payment');
                      serial.send(SerialCommands.button1Click);
                    },
                  ),
                  buildProgramCard(
                    arabicTitle: 'ستاندارد',
                    englishTitle: 'Standard',
                    checkList: [true, true, false, false],
                    price: 40,
                    onTap: () {
                      context.go('/payment');
                      serial.send(SerialCommands.button2Click);
                    },
                  ),
                  buildProgramCard(
                    arabicTitle: 'كامل',
                    englishTitle: 'Full-Option',
                    checkList: [true, true, true, true],
                    price: 50,
                    onTap: () {
                      context.go('/payment');
                      serial.send(SerialCommands.button3Click);
                    },
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildProgramCard({
    required String englishTitle,
    required String arabicTitle,
    required List<bool> checkList,
    required double price,
    required onTap,
  }) {
    const List<String> itemsTitle = [
      'صابون',
      'واكس',
      'غسيل مكرر',
      'غسيل داخلي ',
    ];
    const List<String> itemsSubTitle = [
      'Soap',
      'Wax',
      'Rewash',
      'Interior Wash',
    ];

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(englishTitle, style: TextStyle(fontSize: 0.02.sw)),
            Container(
              margin: const EdgeInsets.all(8),
              width: 0.2.sw,
              decoration: BoxDecoration(
                color: AppColors.secondaryDarkColor,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 5),
                child: Text(
                  arabicTitle,
                  style: TextStyle(fontSize: 0.02.sw, color: Colors.white),
                  textAlign: TextAlign.center,
                ),
              ),
            ),

            SizedBox(
              width: 0.25.sw,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: checkList.length,
                  itemBuilder: (context, index) {
                    return Directionality(
                      textDirection: TextDirection.rtl,
                      child: ListTile(
                        minVerticalPadding: 0,
                        minLeadingWidth: 0,
                        horizontalTitleGap: 0,
                        visualDensity: VisualDensity.compact,
                        dense: true,
                        contentPadding: EdgeInsets.zero,

                        title: Text(
                          itemsTitle[index],
                          style: TextStyle(fontSize: 0.02.sw),
                        ),
                        subtitle: Text(
                          itemsSubTitle[index],
                          style: TextStyle(fontSize: 0.02.sw),
                        ),
                        trailing: Transform.scale(
                          scale: 0.0015.sw,
                          child: Checkbox(
                            value: checkList[index],
                            activeColor: AppColors.accentGreenColor,
                            checkColor: Colors.white,
                            side: const BorderSide(
                              color: AppColors.accentGreenColor,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                            onChanged: (value) {},
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
            Row(
              children: [
                Text(
                  price.ceil().toString(),
                  style: TextStyle(
                    fontSize: 0.04.sw,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(width: 0.01.sw),
                Image.asset(AssetsHelper.sar, width: 0.02.sw),
              ],
            ),
            ElevatedButton(
              onPressed: onTap,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primaryColor,
                fixedSize: Size(0.2.sw, 0.05.sw),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.all(6),
                child: Text(
                  'اختيار',
                  style: TextStyle(fontSize: 0.04.sh, color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
