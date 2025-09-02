import 'package:get_it/get_it.dart';
import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:connectivity_plus/connectivity_plus.dart';

import '../constants/app_constants.dart';
import '../network/api_client.dart';
import '../network/network_info.dart';
import '../../features/authentication/data/datasources/auth_local_data_source.dart';
import '../../features/authentication/data/datasources/auth_remote_data_source.dart';
import '../../features/authentication/data/repositories/auth_repository_impl.dart';
import '../../features/authentication/domain/repositories/auth_repository.dart';
import '../../features/authentication/domain/usecases/login_usecase.dart';
import '../../features/authentication/domain/usecases/logout_usecase.dart';
import '../../features/authentication/domain/usecases/get_user_usecase.dart';
import '../../features/authentication/presentation/bloc/auth_bloc.dart';
import '../../features/visit_recording/data/datasources/visit_local_data_source.dart';
import '../../features/visit_recording/data/datasources/visit_remote_data_source.dart';
import '../../features/visit_recording/data/repositories/visit_repository_impl.dart';
import '../../features/visit_recording/domain/repositories/visit_repository.dart';
import '../../features/visit_recording/domain/usecases/create_visit_usecase.dart';
import '../../features/visit_recording/domain/usecases/get_current_visits_usecase.dart';
import '../../features/visit_recording/domain/usecases/exit_visit_usecase.dart';
import '../../features/visit_recording/presentation/bloc/visit_bloc.dart';
import '../../features/camera_ocr/data/datasources/ocr_remote_data_source.dart';
import '../../features/camera_ocr/data/repositories/ocr_repository_impl.dart';
import '../../features/camera_ocr/domain/repositories/ocr_repository.dart';
import '../../features/camera_ocr/domain/usecases/process_license_plate_usecase.dart';
import '../../features/camera_ocr/domain/usecases/process_driver_id_usecase.dart';
import '../../features/camera_ocr/presentation/bloc/ocr_bloc.dart';

final sl = GetIt.instance;

Future<void> init() async {
  // External dependencies
  final sharedPreferences = await SharedPreferences.getInstance();
  sl.registerLazySingleton(() => sharedPreferences);
  sl.registerLazySingleton(() => Connectivity());
  
  // Core
  sl.registerLazySingleton<NetworkInfo>(() => NetworkInfoImpl(sl()));
  
  // Dio client
  sl.registerLazySingleton(() {
    final dio = Dio();
    dio.options.baseUrl = AppConstants.baseUrl;
    dio.options.connectTimeout = const Duration(milliseconds: AppConstants.connectTimeout);
    dio.options.receiveTimeout = const Duration(milliseconds: AppConstants.receiveTimeout);
    dio.options.sendTimeout = const Duration(milliseconds: AppConstants.sendTimeout);
    
    // Add interceptors
    dio.interceptors.add(LogInterceptor(
      requestBody: true,
      responseBody: true,
      requestHeader: true,
      responseHeader: false,
    ));
    
    // Add auth interceptor
    dio.interceptors.add(InterceptorsWrapper(
      onRequest: (options, handler) {
        final token = sharedPreferences.getString(AppConstants.authTokenKey);
        if (token != null) {
          options.headers['Authorization'] = 'Bearer $token';
        }
        handler.next(options);
      },
      onError: (error, handler) {
        if (error.response?.statusCode == 401) {
          // Token expired, logout user
          sharedPreferences.remove(AppConstants.authTokenKey);
          sharedPreferences.remove(AppConstants.userDataKey);
        }
        handler.next(error);
      },
    ));
    
    return dio;
  });
  
  sl.registerLazySingleton<ApiClient>(() => ApiClient(sl()));
  
  // Authentication feature
  // Data sources
  sl.registerLazySingleton<AuthRemoteDataSource>(
    () => AuthRemoteDataSourceImpl(sl()),
  );
  sl.registerLazySingleton<AuthLocalDataSource>(
    () => AuthLocalDataSourceImpl(sl()),
  );
  
  // Repository
  sl.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(
      remoteDataSource: sl(),
      localDataSource: sl(),
      networkInfo: sl(),
    ),
  );
  
  // Use cases
  sl.registerLazySingleton(() => LoginUseCase(sl()));
  sl.registerLazySingleton(() => LogoutUseCase(sl()));
  sl.registerLazySingleton(() => GetUserUseCase(sl()));
  
  // BLoC
  sl.registerFactory(
    () => AuthBloc(
      loginUseCase: sl(),
      logoutUseCase: sl(),
      getUserUseCase: sl(),
    ),
  );
  
  // Visit Recording feature
  // Data sources
  sl.registerLazySingleton<VisitRemoteDataSource>(
    () => VisitRemoteDataSourceImpl(sl()),
  );
  sl.registerLazySingleton<VisitLocalDataSource>(
    () => VisitLocalDataSourceImpl(sl()),
  );
  
  // Repository
  sl.registerLazySingleton<VisitRepository>(
    () => VisitRepositoryImpl(
      remoteDataSource: sl(),
      localDataSource: sl(),
      networkInfo: sl(),
    ),
  );
  
  // Use cases
  sl.registerLazySingleton(() => CreateVisitUseCase(sl()));
  sl.registerLazySingleton(() => GetCurrentVisitsUseCase(sl()));
  sl.registerLazySingleton(() => ExitVisitUseCase(sl()));
  
  // BLoC
  sl.registerFactory(
    () => VisitBloc(
      createVisitUseCase: sl(),
      getCurrentVisitsUseCase: sl(),
      exitVisitUseCase: sl(),
    ),
  );
  
  // Camera OCR feature
  // Data sources
  sl.registerLazySingleton<OcrRemoteDataSource>(
    () => OcrRemoteDataSourceImpl(sl()),
  );
  
  // Repository
  sl.registerLazySingleton<OcrRepository>(
    () => OcrRepositoryImpl(
      remoteDataSource: sl(),
      networkInfo: sl(),
    ),
  );
  
  // Use cases
  sl.registerLazySingleton(() => ProcessLicensePlateUseCase(sl()));
  sl.registerLazySingleton(() => ProcessDriverIdUseCase(sl()));
  
  // BLoC
  sl.registerFactory(
    () => OcrBloc(
      processLicensePlateUseCase: sl(),
      processDriverIdUseCase: sl(),
    ),
  );
}

