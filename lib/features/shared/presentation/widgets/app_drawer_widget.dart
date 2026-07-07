import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:ywda/core/routing/app_routes.dart';
import 'package:ywda/core/session/session_viewmodel.dart';

Drawer appDrawer(BuildContext context, WidgetRef ref) {
  return Drawer(
    backgroundColor: const Color.fromARGB(255, 227, 236, 244),
    child: Column(
      children: [
        Flexible(
          flex: 1,
          child: ListView(
            padding: EdgeInsets.zero,
            children: [
              const Gap(20),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: ListTile(
                  leading: const Icon(
                    Icons.home,
                    color: Color.fromARGB(255, 21, 57, 119),
                  ),
                  title: Text('Home', style: _textStyle()),
                  onTap: () {
                    Navigator.pop(context);
                    context.go(AppRoutes.home);
                  },
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: ListTile(
                  leading: const Icon(Icons.help,
                      color: Color.fromARGB(255, 21, 57, 119)),
                  title: Text(
                    'FAQs',
                    style: _textStyle(),
                  ),
                  onTap: () {
                    Navigator.pop(context);
                    context.push(AppRoutes.faqs);
                  },
                ),
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(20),
          child: Container(
            decoration: BoxDecoration(
                color: const Color.fromARGB(255, 21, 57, 119),
                borderRadius: BorderRadius.circular(50)),
            child: ListTile(
              leading: const Icon(Icons.logout),
              title: const Text('Log Out',
                  style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w800,
                      color: Colors.white)),
              onTap: () async {
                await ref
                    .read(sessionViewModelProvider.notifier)
                    .clearSession();
                if (context.mounted) {
                  context.go(AppRoutes.login);
                }
              },
            ),
          ),
        ),
      ],
    ),
  );
}

TextStyle _textStyle() {
  return const TextStyle(
      fontSize: 20,
      fontWeight: FontWeight.w800,
      color: Color.fromARGB(255, 21, 57, 119));
}
