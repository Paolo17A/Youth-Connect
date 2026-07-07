import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:ywda/core/theme/styles.dart';
import 'package:ywda/core/utils/image_util.dart';
import 'package:ywda/core/utils/toast_util.dart';
import 'package:url_launcher/url_launcher.dart';

class LusogIsipPage extends HookConsumerWidget {
  const LusogIsipPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 240, 242, 245),
      body: SafeArea(
        child: Stack(
          children: [
            Container(
              width: MediaQuery.of(context).size.width,
              height: MediaQuery.of(context).size.height,
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(25),
                  image: const DecorationImage(
                      image: AssetImage(AppImages.siBg),
                      fit: BoxFit.cover)),
            ),
            Positioned(
              bottom: 0,
              right: 0,
              child: Image.asset(AppImages.mentalHealth, scale: 1),
            ),
            Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    Row(children: [
                      Image.asset(AppImages.dohLogo, scale: 3.5),
                      const Gap(30),
                      Image.asset(AppImages.lusogIsip, scale: 1.5)
                    ]),
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 50),
                      child: SizedBox(
                          width: MediaQuery.of(context).size.width * 0.8,
                          child: Text(
                              'Lusog-Isip is the first mobile app for mental health and self-care culturally adopted for the Philippines. It uses evidence-based screening tools and interventions to help you on your journey towards better overall well-being and healthier coping strategies.',
                              textAlign: TextAlign.justify,
                              style: AppTextStyles.roboto(
                                  textStyle: const TextStyle(
                                      fontSize: 25,
                                      color: Colors.black,
                                      fontWeight: FontWeight.bold)))),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Row(
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              SizedBox(
                                width: 250,
                                child: ElevatedButton(
                                    onPressed: () async {
                                      final url = Uri.parse(
                                          'https://play.google.com/store/apps/details?id=ph.gov.doh.lusogisip&hl=en&gl=US');
                                      if (await canLaunchUrl(url)) {
                                        await launchUrl(url);
                                      } else {
                                        showToast('Unable to open Play Store.');
                                      }
                                    },
                                    style: ElevatedButton.styleFrom(
                                        backgroundColor: Colors.white,
                                        shape: RoundedRectangleBorder(
                                            borderRadius:
                                                BorderRadius.circular(15))),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      children: [
                                        Image.asset(AppImages.android),
                                        Text('Download\nAPK',
                                            style: AppTextStyles.roboto(
                                                textStyle: const TextStyle(
                                                    fontSize: 20,
                                                    fontWeight: FontWeight.bold,
                                                    color: Colors.black))),
                                      ],
                                    )),
                              ),
                              const Gap(15),
                              SizedBox(
                                width: 250,
                                height: 50,
                                child: ElevatedButton(
                                    onPressed: () async {
                                      final url =
                                          Uri.parse('https://lusog-isip.ph/');
                                      if (await canLaunchUrl(url)) {
                                        await launchUrl(url);
                                      } else {
                                        showToast('Unable to open Link.');
                                      }
                                    },
                                    style: ElevatedButton.styleFrom(
                                        backgroundColor: Colors.white,
                                        shape: RoundedRectangleBorder(
                                            borderRadius:
                                                BorderRadius.circular(15))),
                                    child: Text('Visit Website',
                                        style: AppTextStyles.roboto(
                                            textStyle: const TextStyle(
                                                fontSize: 23,
                                                fontWeight: FontWeight.bold,
                                                color: Colors.black)))),
                              ),
                            ],
                          ),
                        ],
                      ),
                    )
                  ],
                )),
          ],
        ),
      ),
    );
  }
}
