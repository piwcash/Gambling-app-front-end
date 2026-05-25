import 'package:sportbetting/app/common/storage/storage.dart';
import 'package:sportbetting/app/models/sign_up_model.dart';

class UserStorage {
  static const _key = 'signup_data';

  static SignupModel? getUser() {
    final json = Storage.getValue<Map<String, dynamic>>(_key);
    if (json != null) return SignupModel.fromJson(json);
    return null;
  }
}
