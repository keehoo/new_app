import 'package:data/providers/api_provider.dart';
import 'package:data/repositories/coin_repository_impl.dart';
import 'package:dio/dio.dart';
import 'package:domain/usecase/fetch_coins_usecase.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:new_app/screens/home_screen.dart';
import 'package:new_app/screens/home_screen_cubit.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
      home: BlocProvider(
        create: (context) => HomeScreenCubit(
          fetchCoinsUsecase: FetchCoinsUsecase(
            repository: CoinRepositoryImpl(
              apiProvider: ApiProvider(dio: Dio()),
            ),
          ),
        )..init(),
        child: HomeScreen(),
      ),
    );
  }
}
