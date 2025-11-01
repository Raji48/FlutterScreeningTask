import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutterscreeningtask/model/hotel_list.dart';
import 'package:flutterscreeningtask/presentation/bloc/hotel_bloc/hotel_list_bloc.dart';
import 'package:flutterscreeningtask/presentation/bloc/hotel_bloc/hotel_list_state.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: BlocBuilder<HotelListBloc, HotelListState>(
        builder: (context, state) {
          if (state is HotelListLoadingState) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is HotelListSuccessState) {
            PropertyList hotelListData = state.data;
            return bodyWidget(hotelListData);
          } else if (state is HotelListFailureState) {
            return Center(child: Text(state.message));
          }
          return const Center(child: CircularProgressIndicator());
        },
      ),
    );
  }

  //To build List of Hotels Widget
  bodyWidget(PropertyList hotelListData) {
    return ListView.builder(
      itemCount: hotelListData.data.length,
      padding: EdgeInsets.zero,
      physics: const ClampingScrollPhysics(),
      shrinkWrap: true,
      itemBuilder: (context, index) {
        return Card(
          semanticContainer: true,
          clipBehavior: Clip.hardEdge,
          color: Colors.white,
          margin: const EdgeInsets.all(8.0),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ListTile(
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 0,
                  ),
                  title: Padding(
                    padding: const EdgeInsets.all(4.0),
                    child: Text(
                      hotelListData.data[index].propertyName,
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  subtitle: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Icon(Icons.location_on_outlined, color: Colors.green),
                      Text(
                        hotelListData.data[index].propertyAddress.city,
                        style: const TextStyle(
                          color: Colors.black,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                  trailing: starRatingWidget(
                    hotelListData.data[index].propertyStar,
                  ),
                ),
                const SizedBox(height: 8.0),
                Image.network(
                  hotelListData.data[index].propertyImage,
                  height: 175,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
                const SizedBox(height: 8.0),
              ],
            ),
          ),
        );
      },
    );
  }

  starRatingWidget(int rating) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(5, (index) {
        return Icon(
          index < rating
              ? Icons
                  .star // filled star
              : Icons.star_border, // empty star
          color: Colors.amber,
          size: 25,
        );
      }),
    );
  }
}
