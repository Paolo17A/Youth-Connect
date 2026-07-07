import 'package:fluttertoast/fluttertoast.dart';

void showOfflineToast() {
  Fluttertoast.showToast(
    msg: 'No internet connection. Please try again.',
    toastLength: Toast.LENGTH_LONG,
    gravity: ToastGravity.BOTTOM,
    timeInSecForIosWeb: 3,
  );
}
