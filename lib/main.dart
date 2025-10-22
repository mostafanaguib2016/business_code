import 'package:bussiness_code/data/models/card_model.dart';
import 'package:bussiness_code/data/models/user_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'app/app.dart';
import 'presentation/features/auth/bloc/auth_bloc.dart';
import 'presentation/features/main/bloc/card_bloc.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  Hive.registerAdapter(UserModelAdapter());
  Hive.registerAdapter(CardModelAdapter());

  await Hive.openBox<UserModel>('users');
  await Hive.openBox<CardModel>('cards');
  runApp(
      MultiBlocProvider(
          providers: [
            BlocProvider(create: (_) => AuthBloc()),
            BlocProvider(create: (_) => CardBloc()),
          ],
          child: const MyApp()
      )
  );
}
