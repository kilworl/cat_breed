import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:http/http.dart' as http;

import 'core/theme/app_theme.dart';
import 'data/datasources/cat_remote_datasource.dart';
import 'data/repositories/cat_repository_impl.dart';
import 'domain/usecases/get_cat_breeds.dart';
import 'presentation/providers/cat_breeds_provider.dart';
import 'presentation/providers/favorites_provider.dart';
import 'presentation/screens/splash_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  // Set system UI overlay style
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
    ),
  );

  runApp(const CatBreedsApp());
}

class CatBreedsApp extends StatelessWidget {
  const CatBreedsApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Dependency Injection
    final httpClient = http.Client();
    final remoteDataSource = CatRemoteDataSourceImpl(client: httpClient);
    final repository = CatRepositoryImpl(remoteDataSource: remoteDataSource);
    final getCatBreeds = GetCatBreeds(repository);

    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => CatBreedsProvider(getCatBreeds: getCatBreeds),
        ),
        ChangeNotifierProvider(create: (_) => FavoritesProvider()),
      ],
      child: MaterialApp(
        title: 'CatBreeds',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.darkTheme,
        home: const SplashScreen(),
      ),
    );
  }
}
