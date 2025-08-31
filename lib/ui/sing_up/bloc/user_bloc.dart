import 'package:ecomarce_app/data/constant/app_constant.dart';
import 'package:ecomarce_app/data/repojitry/user_repo.dart';
import 'package:ecomarce_app/ui/sing_up/bloc/uesr_event.dart';
import 'package:ecomarce_app/ui/sing_up/bloc/user_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

class UserBloc extends Bloc<UserEvent, UserState> {
  UserRepo userRepo;

  UserBloc({required this.userRepo}) : super(UserInitialState()) {

    on<UserRegisterEvent>((event, emit) async {
      emit(UserLoadingState());

      try {
        dynamic mData = await userRepo.RegisterUser(
          email: event.email,
          phone: event.phone,
          password: event.password,
          name: event.name,
        );

        if(mData["status"]){
          print(mData["token"]);
          emit(UserSuccessState());
        } else {
          emit(UserFailureState(errorMsg: mData["message"]));
        }

      } catch (e) {
        emit(UserFailureState(errorMsg: e.toString()));
      }
    });

    on<UserLoginEvent>((event ,emit) async {
      emit(UserLoadingState());

      try {
       dynamic mData = await userRepo.LoginUser(email: event.email, password: event.password);

       if(mData["status"]) {
         emit(UserSuccessState());
         SharedPreferences prefs = await SharedPreferences.getInstance();
         prefs.setString(AppConstant.KEY_USER_TOKEN, mData["tokan"]);
       }else {
         emit(UserFailureState(errorMsg: mData["message"]));
       }

      } catch (e) {
        emit(UserFailureState(errorMsg: e.toString()));
      }
    });


  }
}
