import 'package:equatable/equatable.dart';

sealed class PassToggleState extends Equatable {
  @override
  List<Object> get props => [];
}

class TogglePasswordInitial extends PassToggleState {}

class PasswordToggle extends PassToggleState {
  final bool passVisible;
  final bool confirmPassVisible;

  PasswordToggle(this.passVisible, this.confirmPassVisible);
}
