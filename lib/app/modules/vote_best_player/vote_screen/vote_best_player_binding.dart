import 'package:get/get.dart';
import 'vote_best_player_controller.dart';

class VoteBestPlayerBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<VoteBestPlayerController>(() => VoteBestPlayerController());
  }
}
