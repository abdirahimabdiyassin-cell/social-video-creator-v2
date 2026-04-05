import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'models/channel.dart';
import 'services/storage_service.dart';
import 'screens/home_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final prefs = await SharedPreferences.getInstance();
  final channelStorage = ChannelStorageService(prefs);

  runApp(MyApp(channelStorage: channelStorage));
}

class MyApp extends StatelessWidget {
  final ChannelStorageService channelStorage;

  const MyApp({super.key, required this.channelStorage});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider.value(
      value: channelStorage,
      child: MaterialApp(
        title: 'Social Video Creator',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
          useMaterial3: true,
        ),
        home: const HomeScreen(),
      ),
    );
  }
}