import 'package:lsm_app/core/utils/enums.dart';
import 'package:lsm_app/features/auth/models/login_model.dart';

class AuthState {
  final LoadingState loadingState;
  final String errorMessage;
  final UserData? userData;
  final UserData? userViewData;
  // final PopularUsers? popularUsers;
  final String? token;
  final String resendTime;

  AuthState({
    this.loadingState = LoadingState.initial,
    this.errorMessage = '',
    this.userData,
    this.userViewData,
    // this.popularUsers,
    this.token,
    this.resendTime = '',
  });

  AuthState copyWith({
    LoadingState? loadingState,
    String? errorMessage,
    UserData? userData,
    String? token,
    UserData? userViewData,
    // PopularUsers? popularUsers,
    // String? token,
    String? resendTime,
  }) {
    return AuthState(
      loadingState: loadingState ?? this.loadingState,
      errorMessage: errorMessage ?? this.errorMessage,
      userData: userData ?? this.userData,
      token: token ?? this.token,
      userViewData: userViewData ?? this.userViewData,
      // popularUsers: popularUsers ?? this.popularUsers,
      // token: token ?? this.token,
      resendTime: resendTime ?? this.resendTime,
    );
  }
}
