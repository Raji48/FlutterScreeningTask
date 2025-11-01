
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutterscreeningtask/config/constants.dart';
import 'package:flutterscreeningtask/model/hotel_list.dart';
import 'package:flutterscreeningtask/presentation/bloc/hotel_bloc/hotel_list_event.dart';
import 'package:flutterscreeningtask/presentation/bloc/hotel_bloc/hotel_list_state.dart';
import 'package:flutterscreeningtask/service/get_hotel_list_service.dart';

class HotelListBloc extends Bloc<HotelListEvent, HotelListState> {
  final repo = GetHotelListServiceService();
  late PropertyList repoData;
  HotelListBloc() : super(HotelListLoadingState()) {
    on<HotelListInitEvent>((event, emit) async {
      emit(HotelListLoadingState());
      repoData = await repo.getHotelList();
      if (repoData.status == true) {
         emit(HotelListSuccessState(data: repoData));
       } else {
        emit(HotelListFailureState(
            message: somethingWentWrong));
      }
    });
  }
}
