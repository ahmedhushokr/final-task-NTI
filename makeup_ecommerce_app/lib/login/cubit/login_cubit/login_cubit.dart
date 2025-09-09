import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tag_app/login/cubit/login_cubit/login_state.dart';


class LoginCubit extends Cubit<LoginState> {
  LoginCubit() : super(LoginInitial());

  
}
