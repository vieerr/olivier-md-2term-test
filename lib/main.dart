import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:http/http.dart' as http;
import 'data/datasources/product_remote_data_source.dart';
import 'data/repositories/product_repository.dart';
import 'presentation/viewmodels/product_viewmodel.dart';
import 'presentation/views/product_list_screen.dart';
import 'themes/app_theme.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Dependency Injection
    final client = http.Client();
    final remoteDataSource = ProductRemoteDataSource(client: client);
    final repository = ProductRepository(remoteDataSource: remoteDataSource);

    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => ProductViewModel(repository: repository),
        ),
      ],
      child: MaterialApp(
        title: 'Vier Store',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        home: const ProductListScreen(),
      ),
    );
  }
}
