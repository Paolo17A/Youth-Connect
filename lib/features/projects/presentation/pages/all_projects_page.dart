import 'package:go_router/go_router.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:ywda/core/routing/app_routes.dart';
import 'package:ywda/core/theme/styles.dart';
import 'package:intl/intl.dart';
import 'package:ywda/features/projects/presentation/viewmodels/projects_viewmodel.dart';
import 'package:ywda/features/shared/presentation/widgets/custom_styling_widgets.dart';

DateTime _projectToDateTime(dynamic value) {
  if (value is DateTime) return value;
  return (value as dynamic).toDate() as DateTime;
}

class AllProjectsPage extends HookConsumerWidget {
  const AllProjectsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isLoading = useState(true);
    final allProjects = useState<List<Map<String, dynamic>>>([]);
    final projectsViewModel = ref.read(projectsViewModelProvider);
    final myUID = projectsViewModel.currentUserId ?? '';

    Future<void> getAllAnnouncements() async {
      final scaffoldMessenger = ScaffoldMessenger.of(context);
      try {
        allProjects.value = await projectsViewModel.getAllProjects();
        isLoading.value = false;
      } catch (error) {
        scaffoldMessenger.showSnackBar(
            SnackBar(content: Text('Error getting all announcements: $error')));
      }
    }

    useEffect(() {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        getAllAnnouncements();
      });
      return null;
    }, const []);

    Future<void> toggleJoinState(String projectID, bool isJoining) async {
      final scaffoldMessenger = ScaffoldMessenger.of(context);
      try {
        isLoading.value = true;
        if (isJoining) {
          await projectsViewModel.joinProject(projectID);
        } else {
          await projectsViewModel.leaveProject(projectID);
        }

        getAllAnnouncements();
        scaffoldMessenger.showSnackBar(SnackBar(
            content: Text(
                'Successfully ${isJoining ? 'joined' : 'left'} this project')));
      } catch (error) {
        scaffoldMessenger.showSnackBar(
            SnackBar(content: Text('Error joining project: $error')));
      }
    }

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        if (didPop) return;
        context.go(AppRoutes.home);
      },
      child: Scaffold(
          body: SafeArea(
              child: isLoading.value
                  ? const Center(child: CircularProgressIndicator())
                  : Padding(
                      padding: const EdgeInsets.all(10),
                      child: allProjects.value.isNotEmpty
                          ? ListView.builder(
                              shrinkWrap: true,
                              itemCount: allProjects.value.length,
                              itemBuilder: (context, index) {
                                final project = allProjects.value[index];
                                String title = project['title'];
                                String content = project['content'];
                                DateTime dateAnnounced =
                                    _projectToDateTime(project['projectDate']);
                                String formattedDateAnnounced =
                                    DateFormat('dd MMM yyyy')
                                        .format(dateAnnounced);
                                List<dynamic> imageURLs = project['imageURLs'];
                                List<dynamic> participants =
                                    project['participants'];
                                return GestureDetector(
                                    onTap: () {},
                                    child: announcementEntryContainer(
                                        context,
                                        project['id'] as String,
                                        imageURLs,
                                        formattedDateAnnounced,
                                        title,
                                        content,
                                        participants,
                                        toggleJoinState,
                                        myUID));
                              })
                          : Center(
                              child: Text('No PROJECTS YET',
                                  style: noEntryTextStyle()))))),
    );
  }

  Widget announcementEntryContainer(
      BuildContext context,
      String projectID,
      List<dynamic> imageURLs,
      String formattedDateAnnounced,
      String title,
      String content,
      List<dynamic> participants,
      Future<void> Function(String, bool) toggleJoinState,
      String myUID) {
    return Padding(
        padding: const EdgeInsets.all(10),
        child: Container(
            width: double.infinity,
            decoration: projectDecoration(),
            child: Column(
              children: [
                _projectDateWidget(formattedDateAnnounced),
                _projectTitleWidget(title),
                _projectContentWidget(content),
                if (imageURLs.isNotEmpty)
                  _projectImagesContainerWidget(context, imageURLs),
                _projectJoinButtonWidget(
                    projectID, participants, toggleJoinState, myUID)
              ],
            )));
  }

  Widget _projectDateWidget(String formattedDateAnnounced) {
    return Row(
      children: [
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Text(formattedDateAnnounced,
              style: AppTextStyles.inter(
                  textStyle:
                      const TextStyle(color: Colors.black, fontSize: 15))),
        ),
      ],
    );
  }

  Widget _projectTitleWidget(String title) {
    return Padding(
        padding: const EdgeInsets.all(11),
        child: Text(title,
            textAlign: TextAlign.center,
            style: AppTextStyles.inter(
                textStyle: const TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                    fontSize: 23))));
  }

  Widget _projectContentWidget(String content) {
    return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
        child: Text(content,
            style: AppTextStyles.inter(
                textStyle: const TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.w400,
                    fontSize: 13))));
  }

  Widget _projectImagesContainerWidget(
      BuildContext context, List<dynamic> imageURLs) {
    return Padding(
      padding: const EdgeInsets.all(13),
      child: SizedBox(
        height: MediaQuery.of(context).size.height * 0.2,
        child: Center(
          child: ListView.builder(
              shrinkWrap: true,
              scrollDirection: Axis.horizontal,
              itemCount: imageURLs.length,
              itemBuilder: (context, index) {
                return Container(
                    decoration: BoxDecoration(
                        color: Colors.black, border: Border.all()),
                    child: Image.network(imageURLs[index]));
              }),
        ),
      ),
    );
  }

  Widget _projectJoinButtonWidget(
      String projectID,
      List<dynamic> participants,
      Future<void> Function(String, bool) toggleJoinState,
      String myUID) {
    bool isParticipating = participants.contains(myUID);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          ElevatedButton(
              onPressed: () {
                if (isParticipating) {
                  toggleJoinState(projectID, false);
                } else {
                  toggleJoinState(projectID, true);
                }
              },
              style: ElevatedButton.styleFrom(
                  backgroundColor: const Color.fromARGB(255, 156, 183, 209),
                  shape: RoundedRectangleBorder(
                      side: const BorderSide(color: Colors.white),
                      borderRadius: BorderRadius.circular(10))),
              child: Text(isParticipating ? 'LEAVE' : 'JOIN',
                  style: AppTextStyles.poppins(
                      textStyle: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w800,
                          fontSize: 18)))),
        ],
      ),
    );
  }
}
