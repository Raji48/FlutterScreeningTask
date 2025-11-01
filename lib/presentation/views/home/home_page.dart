
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutterscreeningtask/presentation/bloc/hotel_bloc/hotel_list_bloc.dart';
import 'package:flutterscreeningtask/presentation/bloc/hotel_bloc/hotel_list_event.dart';
import 'package:flutterscreeningtask/presentation/views/home/home_screen.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.white,
        body: BlocProvider(
          // Create bloc and start initial event
        create: (context) => HotelListBloc()..add(HotelListInitEvent()),
    child:HomeScreen()
    ));
  }
}