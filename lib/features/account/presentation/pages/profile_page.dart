import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:ywda/core/routing/app_routes.dart';
import 'package:ywda/core/theme/styles.dart';
import 'package:ywda/core/utils/toast_util.dart';
import 'package:ywda/core/utils/image_util.dart';
import 'package:ywda/features/account/domain/entities/user_profile.dart';
import 'package:ywda/features/account/presentation/viewmodels/account_viewmodel.dart';
import 'package:ywda/core/session/session_state.dart';
import 'package:ywda/core/session/session_viewmodel.dart';
import 'package:ywda/features/shared/presentation/widgets/app_drawer.dart';

class ProfilePage extends HookConsumerWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isLoading = useState(true);
    final fullName = useState('');
    final username = useState('');
    final profileImageURL = useState('');
    final accountViewModel = ref.read(accountViewModelProvider);

    useEffect(() {
      Future<void> getUserData() async {
        final sessionState = ref.read(sessionViewModelProvider);
        if (sessionState is! SessionAuthenticated) {
          isLoading.value = false;
          return;
        }
        try {
          final userData = await accountViewModel.getProfile();
          if (userData == null) {
            isLoading.value = false;
            return;
          }
          fullName.value =
              '${userData.firstName ?? ''} ${userData.lastName ?? ''}'.trim();
          username.value = userData.username ?? '';

          if (userData.profileImageURL != null) {
            profileImageURL.value = userData.profileImageURL!;
          } else {
            await accountViewModel.updateProfile(
              const UserProfile(profileImageURL: ''),
            );
          }

          isLoading.value = false;
        } catch (error) {
          showToast('Error getting user profile: $error');
        }
      }

      WidgetsBinding.instance.addPostFrameCallback((_) {
        getUserData();
      });
      return null;
    }, const []);

    Widget buildProfileImage() {
      if (profileImageURL.value != '') {
        return CircleAvatar(
          radius: 50,
          backgroundColor: Colors.white,
          backgroundImage: NetworkImage(profileImageURL.value),
        );
      } else {
        return const CircleAvatar(
            radius: 50,
            backgroundColor: Colors.white,
            child: Icon(
              Icons.person,
              size: 30,
              color: Color.fromARGB(255, 53, 113, 217),
            ));
      }
    }

    return PopScope(
        canPop: false,
        onPopInvokedWithResult: (didPop, result) {
          if (didPop) return;
          context.go(AppRoutes.home);
        },
        child: Scaffold(
          appBar: AppBar(elevation: 0, actions: [
            Transform.scale(
                scale: 1.5,
                child: IconButton(
                    onPressed: () {
                      context.push(AppRoutes.profileEdit);
                    },
                    icon: const Icon(Icons.settings_outlined)))
          ]),
          drawer: const AppDrawer(),
          body: SafeArea(
            child: isLoading.value
                ? const Center(child: CircularProgressIndicator())
                : SingleChildScrollView(
                    child: Padding(
                        padding: const EdgeInsets.all(10),
                        child: Column(
                          children: [
                            Padding(
                              padding:
                                  const EdgeInsets.symmetric(vertical: 8.0),
                              child: buildProfileImage(),
                            ),
                            SizedBox(
                              width: MediaQuery.of(context).size.width * 0.9,
                              child: Text(
                                fullName.value,
                                overflow: TextOverflow.visible,
                                maxLines: 3,
                                style: AppTextStyles.poppins(
                                    textStyle: const TextStyle(
                                        color: Colors.black,
                                        fontSize: 30,
                                        fontWeight: FontWeight.w500)),
                                textAlign: TextAlign.center,
                              ),
                            ),
                            SizedBox(
                              width: MediaQuery.of(context).size.width * 0.9,
                              child: Text(
                                '(${username.value})',
                                overflow: TextOverflow.visible,
                                maxLines: 3,
                                style: AppTextStyles.poppins(
                                    textStyle: const TextStyle(
                                        color: Colors.black, fontSize: 15)),
                                textAlign: TextAlign.center,
                              ),
                            ),
                            SizedBox(
                                height:
                                    MediaQuery.of(context).size.height * 0.02),
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Column(
                                children: [
                                  Row(
                                    children: [
                                      Text('Gender Identity',
                                          textAlign: TextAlign.left,
                                          style: AppTextStyles.poppins(
                                              textStyle: const TextStyle(
                                                  fontWeight: FontWeight.bold,
                                                  fontSize: 25))),
                                    ],
                                  ),
                                  Image.asset(AppImages.genderBread)
                                ],
                              ),
                            ),
                          ],
                        )),
                  ),
          ),
        ));
  }
}
