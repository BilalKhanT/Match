import 'package:bloc/bloc.dart';
import 'password_toggle_state.dart';

class PassToggleCubit extends Cubit<PassToggleState> {
  PassToggleCubit() : super(TogglePasswordInitial());

  bool _passwordHidden = true;
  bool _confirmPasswordHidden = true;

  bool get passwordHidden => _passwordHidden;
  bool get confirmPasswordHidden => _confirmPasswordHidden;

  void togglePasswordVisibility() {
    _passwordHidden = !_passwordHidden;
    emit(TogglePasswordInitial());
    emit(PasswordToggle(_passwordHidden, _confirmPasswordHidden));
  }

  void toggleConfirmPasswordVisibility() {
    _confirmPasswordHidden = !_confirmPasswordHidden;
    emit(TogglePasswordInitial());
    emit(PasswordToggle(_passwordHidden, _confirmPasswordHidden));
  }
}
