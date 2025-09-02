import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../domain/entities/user_entity.dart';
import '../../domain/usecases/login_usecase.dart';
import '../../domain/usecases/logout_usecase.dart';
import '../../domain/usecases/get_user_usecase.dart';
import '../../../../core/usecases/usecase.dart';
import '../../../../core/errors/failures.dart';

// Events
abstract class AuthEvent extends Equatable {
  const AuthEvent();

  @override
  List<Object?> get props => [];
}

class CheckAuthStatusEvent extends AuthEvent {}

class LoginEvent extends AuthEvent {
  final String email;
  final String password;
  final String? gateId;

  const LoginEvent({
    required this.email,
    required this.password,
    this.gateId,
  });

  @override
  List<Object?> get props => [email, password, gateId];
}

class LogoutEvent extends AuthEvent {}

class GetUserEvent extends AuthEvent {}

// States
abstract class AuthState extends Equatable {
  const AuthState();

  @override
  List<Object?> get props => [];
}

class AuthInitial extends AuthState {}

class AuthLoading extends AuthState {}

class AuthAuthenticated extends AuthState {
  final UserEntity user;
  final String token;

  const AuthAuthenticated({
    required this.user,
    required this.token,
  });

  @override
  List<Object?> get props => [user, token];
}

class AuthUnauthenticated extends AuthState {}

class AuthError extends AuthState {
  final String message;

  const AuthError(this.message);

  @override
  List<Object?> get props => [message];
}

// BLoC
class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final LoginUseCase loginUseCase;
  final LogoutUseCase logoutUseCase;
  final GetUserUseCase getUserUseCase;

  AuthBloc({
    required this.loginUseCase,
    required this.logoutUseCase,
    required this.getUserUseCase,
  }) : super(AuthInitial()) {
    on<CheckAuthStatusEvent>(_onCheckAuthStatus);
    on<LoginEvent>(_onLogin);
    on<LogoutEvent>(_onLogout);
    on<GetUserEvent>(_onGetUser);
  }

  Future<void> _onCheckAuthStatus(
    CheckAuthStatusEvent event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());
    
    final result = await getUserUseCase(NoParams());
    
    result.fold(
      (failure) => emit(AuthUnauthenticated()),
      (userWithToken) => emit(AuthAuthenticated(
        user: userWithToken['user'] as UserEntity,
        token: userWithToken['token'] as String,
      )),
    );
  }

  Future<void> _onLogin(
    LoginEvent event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());
    
    final result = await loginUseCase(LoginParams(
      email: event.email,
      password: event.password,
      gateId: event.gateId,
    ));
    
    result.fold(
      (failure) => emit(AuthError(_mapFailureToMessage(failure))),
      (userWithToken) => emit(AuthAuthenticated(
        user: userWithToken['user'] as UserEntity,
        token: userWithToken['token'] as String,
      )),
    );
  }

  Future<void> _onLogout(
    LogoutEvent event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());
    
    final result = await logoutUseCase(NoParams());
    
    result.fold(
      (failure) => emit(AuthError(_mapFailureToMessage(failure))),
      (_) => emit(AuthUnauthenticated()),
    );
  }

  Future<void> _onGetUser(
    GetUserEvent event,
    Emitter<AuthState> emit,
  ) async {
    final result = await getUserUseCase(NoParams());
    
    result.fold(
      (failure) => emit(AuthError(_mapFailureToMessage(failure))),
      (userWithToken) => emit(AuthAuthenticated(
        user: userWithToken['user'] as UserEntity,
        token: userWithToken['token'] as String,
      )),
    );
  }

  String _mapFailureToMessage(Failure failure) {
    switch (failure.runtimeType) {
      case ServerFailure:
        return 'خطأ في الخادم';
      case CacheFailure:
        return 'خطأ في البيانات المحلية';
      case NetworkFailure:
        return 'خطأ في الاتصال بالشبكة';
      case AuthFailure:
        return 'خطأ في المصادقة';
      case ValidationFailure:
        return 'بيانات غير صحيحة';
      default:
        return 'حدث خطأ غير متوقع';
    }
  }
}

