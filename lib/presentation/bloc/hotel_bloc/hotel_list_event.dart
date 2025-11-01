import 'package:equatable/equatable.dart';

abstract class HotelListEvent extends Equatable {
  const HotelListEvent();
}

class HotelListInitEvent extends HotelListEvent {
  @override
  List<Object?> get props => [];
}