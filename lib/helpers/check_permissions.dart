
import 'package:photo_manager/photo_manager.dart';

class CheckPermissions {
  static Future<bool> getPhotoPermissions() async {
    final PermissionState result = await PhotoManager.requestPermissionExtend(
      requestOption: const PermissionRequestOption(
        iosAccessLevel: IosAccessLevel.readWrite,
        androidPermission: AndroidPermission(
          type: RequestType.image,
          mediaLocation: false,
        ),
      ),
    );
    return result.isAuth;
  }
}
