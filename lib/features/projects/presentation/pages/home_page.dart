import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:ywda/core/theme/styles.dart';
import 'package:intl/intl.dart';
import 'package:ywda/features/projects/presentation/viewmodels/projects_viewmodel.dart';
import 'package:ywda/features/shared/presentation/widgets/app_drawer.dart';
import 'package:ywda/features/shared/presentation/widgets/custom_containers_widget.dart';
import 'package:ywda/features/shared/presentation/widgets/custom_styling_widgets.dart';
import 'package:ywda/core/utils/quit_dialogue_util.dart';

DateTime _projectToDateTime(dynamic value) {
  if (value is DateTime) return value;
  return (value as dynamic).toDate() as DateTime;
}

class HomePage extends HookConsumerWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isLoading = useState(true);
    final viewingAllProjects = useState(true);
    final allProjects = useState<List<Map<String, dynamic>>>([]);
    final filteredProjects = useState<List<Map<String, dynamic>>>([]);
    final projectOrganizers = useState<Map<String, String>>({});
    final projectsViewModel = ref.read(projectsViewModelProvider);
    final myUID = projectsViewModel.currentUserId ?? '';

    Future<void> getAllProjects() async {
      final scaffoldMessenger = ScaffoldMessenger.of(context);
      try {
        final projectsList = await projectsViewModel.getAllProjects();
        final organizers = <String, String>{};
        for (var project in projectsList) {
          final organizerUid = project['organizer'] as String;
          organizers[project['id'] as String] =
              await projectsViewModel.getOrganizerDisplayName(organizerUid);
        }
        final activeProjects = projectsList.reversed.where((project) {
          final projectDateEnd = _projectToDateTime(project['projectDateEnd']);
          return projectDateEnd.isAfter(DateTime.now());
        }).toList();
        final uid = projectsViewModel.currentUserId!;
        final joined = activeProjects.where((project) {
          List<dynamic> participants = project['participants'];
          return participants.contains(uid);
        }).toList();
        allProjects.value = activeProjects;
        filteredProjects.value = joined;
        projectOrganizers.value = organizers;
        isLoading.value = false;
      } catch (error) {
        scaffoldMessenger.showSnackBar(
            SnackBar(content: Text('Error getting all announcements: $error')));
      }
    }

    useEffect(() {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        getAllProjects();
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

        getAllProjects();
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
        displayQuitDialogue(context);
      },
      child: RefreshIndicator(
        onRefresh: () async {
          isLoading.value = true;
          await getAllProjects();
        },
        child: Scaffold(
            drawer: const AppDrawer(),
            appBar: AppBar(
              elevation: 0,
              actions: [
                TextButton(
                    onPressed: () {
                      viewingAllProjects.value = !viewingAllProjects.value;
                    },
                    child: Text(
                        viewingAllProjects.value
                            ? 'View\nJoined Projects'
                            : 'View\nAll Projects',
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                            fontSize: 15)))
              ],
            ),
            body: SafeArea(
                child: switchedLoadingContainer(
                    isLoading.value,
                    viewingAllProjects.value
                        ? allProjectsContainer(
                            context,
                            allProjects.value,
                            projectOrganizers.value,
                            toggleJoinState,
                            myUID)
                        : joinedProjectsContainer(
                            context,
                            filteredProjects.value,
                            projectOrganizers.value,
                            toggleJoinState,
                            myUID)))),
      ),
    );
  }

  Widget allProjectsContainer(
    BuildContext context,
    List<Map<String, dynamic>> allProjects,
    Map<String, String> projectOrganizers,
    Future<void> Function(String, bool) toggleJoinState,
    String myUID,
  ) {
    return allProjects.isNotEmpty
        ? ListView.builder(
            shrinkWrap: true,
            itemCount: allProjects.length,
            itemBuilder: (context, index) {
              final project = allProjects[index];
              String title = project['title'];
              String content = project['content'];
              String formattedDateAnnounced = DateFormat('dd MMM yyyy')
                  .format(_projectToDateTime(project['dateAdded']));
              String formattedDateStart = DateFormat('dd MMM yyyy')
                  .format(_projectToDateTime(project['projectDate']));
              String formattedDateEnd = DateFormat('dd MMM yyyy')
                  .format(_projectToDateTime(project['projectDateEnd']));
              List<dynamic> imageURLs = project['imageURLs'];
              List<dynamic> participants = project['participants'];
              String organizer = projectOrganizers[project['id']]!;
              return GestureDetector(
                  onTap: () {},
                  child: projectEntryContainer(
                      context,
                      project['id'] as String,
                      imageURLs,
                      formattedDateAnnounced,
                      formattedDateStart,
                      formattedDateEnd,
                      title,
                      content,
                      participants,
                      organizer,
                      toggleJoinState,
                      myUID));
            })
        : Center(
            child: Text('NO PROJECTS YET',
                textAlign: TextAlign.center, style: noEntryTextStyle()));
  }

  Widget joinedProjectsContainer(
    BuildContext context,
    List<Map<String, dynamic>> filteredProjects,
    Map<String, String> projectOrganizers,
    Future<void> Function(String, bool) toggleJoinState,
    String myUID,
  ) {
    return filteredProjects.isNotEmpty
        ? ListView.builder(
            shrinkWrap: true,
            itemCount: filteredProjects.length,
            itemBuilder: (context, index) {
              final project = filteredProjects[index];
              String title = project['title'];
              String content = project['content'];
              String formattedDateAnnounced = DateFormat('dd MMM yyyy')
                  .format(_projectToDateTime(project['dateAdded']));
              String formattedDateStart = DateFormat('dd MMM yyyy')
                  .format(_projectToDateTime(project['projectDate']));
              String formattedDateEnd = DateFormat('dd MMM yyyy')
                  .format(_projectToDateTime(project['projectDateEnd']));
              List<dynamic> imageURLs = project['imageURLs'];
              List<dynamic> participants = project['participants'];
              String organizer = projectOrganizers[project['id']]!;
              return GestureDetector(
                  onTap: () {},
                  child: projectEntryContainer(
                      context,
                      project['id'] as String,
                      imageURLs,
                      formattedDateAnnounced,
                      formattedDateStart,
                      formattedDateEnd,
                      title,
                      content,
                      participants,
                      organizer,
                      toggleJoinState,
                      myUID));
            })
        : Center(
            child: Text('YOU HAVE NOT JOINED ANY PROJECTS YET',
                textAlign: TextAlign.center, style: noEntryTextStyle()));
  }

  Widget projectEntryContainer(
      BuildContext context,
      String projectID,
      List<dynamic> imageURLs,
      String formattedDateAnnounced,
      String formattedDateStart,
      String formattedDateEnd,
      String title,
      String content,
      List<dynamic> participants,
      String projectOrganizer,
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
                _projectOrganizerWidget(projectOrganizer),
                _projectTitleWidget(title),
                _projectContentWidget(content),
                if (imageURLs.isNotEmpty)
                  _projectImagesContainerWidget(context, imageURLs),
                _projectJoinButtonWidget(projectID, participants,
                    formattedDateStart, formattedDateEnd, toggleJoinState, myUID)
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
                  textStyle: const TextStyle(color: Colors.black, fontSize: 15))),
        ),
      ],
    );
  }

  Widget _projectOrganizerWidget(String organizer) {
    return Row(
      children: [
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Text(organizer,
              style: AppTextStyles.inter(
                  textStyle: const TextStyle(color: Colors.black, fontSize: 15))),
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
                return Padding(
                  padding: const EdgeInsets.all(4),
                  child: Container(
                      decoration: BoxDecoration(border: Border.all()),
                      child: Image.network(imageURLs[index])),
                );
              }),
        ),
      ),
    );
  }

  Widget _projectJoinButtonWidget(
      String projectID,
      List<dynamic> participants,
      String formattedDateStart,
      String formattedDateEnd,
      Future<void> Function(String, bool) toggleJoinState,
      String myUID) {
    bool isParticipating = participants.contains(myUID);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Date Start: $formattedDateStart',
                  style: AppTextStyles.inter(
                      textStyle: const TextStyle(color: Colors.black, fontSize: 15))),
              Text('Date End: $formattedDateEnd',
                  style: AppTextStyles.inter(
                      textStyle: const TextStyle(color: Colors.black, fontSize: 15)))
            ],
          ),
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
