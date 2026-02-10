import 'package:capturepro/app/common/storage/storage.dart';
import 'package:capturepro/app/models/signup_model.dart';

class UserStorage {
  static const _key = 'signup_data';

  static SignupModel? getUser() {
    final json = Storage.getValue<Map<String, dynamic>>(_key);
    if (json != null) return SignupModel.fromJson(json);
    return null;
  }
}
