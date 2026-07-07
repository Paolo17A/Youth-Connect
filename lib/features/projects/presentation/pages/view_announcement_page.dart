import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:ywda/core/theme/styles.dart';

class ViewAnnouncementPage extends HookConsumerWidget {
  const ViewAnnouncementPage({super.key, required this.announcement});

  final dynamic announcement;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
        appBar: AppBar(
            title: Text(announcement['title'],
                style: AppTextStyles.poppins(
                    textStyle: const TextStyle(fontWeight: FontWeight.bold)))),
        body: Padding(
          padding: const EdgeInsets.all(10),
          child: SingleChildScrollView(
              child: Column(
            children: [
              Container(
                height: MediaQuery.of(context).size.height * 0.15,
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: const Color.fromARGB(255, 21, 57, 119)),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Center(
                    child: Text(announcement['title'],
                        overflow: TextOverflow.ellipsis,
                        maxLines: 3,
                        style: AppTextStyles.poppins(
                            textStyle: const TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                                fontSize: 25))),
                  ),
                ),
              ),
              const Gap(10),
              Container(
                width: double.infinity,
                height: MediaQuery.of(context).size.height * 0.65,
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: Colors.white),
                child: Padding(
                  padding: const EdgeInsets.all(15),
                  child: Text(announcement['content'],
                      style: AppTextStyles.poppins()),
                ),
              ),
              if ((announcement['imageURLs'] as List<dynamic>).isNotEmpty)
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Container(
                    width: MediaQuery.of(context).size.width * 0.9,
                    height: MediaQuery.of(context).size.width * 0.4,
                    color: Colors.blueAccent.withValues(alpha: 0.25),
                    child: ListView.builder(
                        shrinkWrap: true,
                        scrollDirection: Axis.horizontal,
                        itemCount:
                            (announcement['imageURLs'] as List<dynamic>).length,
                        itemBuilder: (context, index) {
                          List<dynamic> images =
                              (announcement['imageURLs'] as List<dynamic>);
                          return Container(
                              color: Colors.black,
                              child: Image.network(images[index]));
                        }),
                  ),
                )
            ],
          )),
        ));
  }
}
