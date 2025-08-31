abstract class UserEvent {}

class UserRegisterEvent extends UserEvent {
  String email;
  String phone;
  String password;
  String name;

  UserRegisterEvent({
    required this.email,
    required this.phone,
    required this.password,
    required this.name,
  });

}


class UserLoginEvent extends UserEvent {
  String email;
  String password;

  UserLoginEvent({required this.email, required this.password});
}


