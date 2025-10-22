import 'package:taskoflagran/data/models/user_model.dart';

abstract class UserEvent {}

class LoadUsers extends UserEvent {}

class EditUser extends UserEvent {
  final UserModel updatedUser;
  EditUser(this.updatedUser);
}
