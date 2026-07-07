import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:ywda/core/routing/app_routes.dart';
import 'package:ywda/core/theme/styles.dart';
import 'package:ywda/core/utils/image_util.dart';
import 'package:ywda/core/utils/url_util.dart';
import 'package:ywda/features/shared/presentation/widgets/custom_buttons_widgets.dart';

class GenderDevelopmentPage extends HookConsumerWidget {
  const GenderDevelopmentPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
        backgroundColor: const Color.fromARGB(255, 149, 184, 218),
        body: SafeArea(
            child: Padding(
          padding: const EdgeInsets.all(15),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                children: [
                  Text('The Gender Bread Person',
                      style: AppTextStyles.poppins(
                          textStyle: const TextStyle(
                              color: Colors.black,
                              fontSize: 27,
                              fontWeight: FontWeight.bold))),
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 20),
                    child:
                        Image.asset(AppImages.genderBread),
                  ),
                  genderDevelopmentButton('START', () {
                    context.push(AppRoutes.editGender);
                  }),
                ],
              ),
              Row(mainAxisAlignment: MainAxisAlignment.end, children: [
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 20),
                  child: SizedBox(
                      width: MediaQuery.of(context).size.width * 0.35,
                      height: 50,
                      child: ElevatedButton(
                          onPressed: () => launchThisURL(
                              'https://www.itspronouncedmetrosexual.com/'),
                          style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.white),
                          child: const Text(
                            'Press here for a bigger bite',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                                color: Colors.black,
                                fontWeight: FontWeight.bold),
                          ))),
                )
              ])
            ],
          ),
        )));
  }
}
