import 'package:quickmind_app/core/index.dart';
import 'package:quickmind_app/src/settings/domain/repo/repo.dart';

class ActivateNotificationsUseCase{
final BaseSettingsRepo baseSettingsRepo;
ActivateNotificationsUseCase({required this.baseSettingsRepo});
Future<Either<Failure,bool>>call()async{
return await baseSettingsRepo.activateNotifications();
}
}