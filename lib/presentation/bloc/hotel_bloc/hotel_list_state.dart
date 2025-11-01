import 'package:equatable/equatable.dart';
import 'package:flutterscreeningtask/model/hotel_list.dart';

abstract class HotelListState extends Equatable {
  const HotelListState();
}

class HotelListInitial extends HotelListState {
  @override
  List<Object> get props => [];
}
class HotelListLoadingState extends HotelListState {
  @override
  List<Object?> get props => [];
}

class HotelListSuccessState extends HotelListState {
 const HotelListSuccessState({required this.data});
  final PropertyList data;
  @override
  List<Object?> get props => [data];
}

class HotelListFailureState extends HotelListState {
  const HotelListFailureState({required this.message});
  final String message;
  @override
  List<Object?> get props => [message];
}