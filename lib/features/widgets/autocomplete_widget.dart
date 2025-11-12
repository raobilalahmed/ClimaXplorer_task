import 'package:flutter/material.dart';
import 'package:google_places_flutter/google_places_flutter.dart';
import 'package:google_places_flutter/model/place_type.dart';
import 'package:google_places_flutter/model/prediction.dart';

import '../../globals/globals.dart';

class PlaceAutocompleteScreen extends StatefulWidget {
  const PlaceAutocompleteScreen({super.key});

  @override
  _PlaceAutocompleteScreenState createState() =>
      _PlaceAutocompleteScreenState();
}

class _PlaceAutocompleteScreenState extends State<PlaceAutocompleteScreen> {
  final TextEditingController controller = TextEditingController();

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.lightBlue,
        title: Text("Search City", style: TextStyle(color: Colors.white)),
        leading:  IconButton(onPressed: (){
          Navigator.pop(context);
        }, icon: Icon(Icons.arrow_back, color: Colors.white,)),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 5.0, vertical: 10),
        child: Column(
          children: [
            GooglePlaceAutoCompleteTextField(
              textEditingController: controller,
              googleAPIKey: Globals.googleApiKey,
              inputDecoration: InputDecoration(
                hintText: "Search for a place...",
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
                suffixIcon: controller.text.isNotEmpty
                    ? IconButton(
                        icon: Icon(Icons.close),
                        onPressed: () {
                          setState(() {
                            controller.clear();
                          });
                        },
                      )
                    : null,
              ),
              debounceTime: 800,
              countries: ["in", "fr"],
              isLatLngRequired: true,
              getPlaceDetailWithLatLng: (Prediction prediction) {
                if (prediction.lat != null && prediction.lng != null) {
                  Navigator.pop(context, {
                    'lat': prediction.lat,
                    'lng': prediction.lng,
                    'cityName': prediction.description,
                  });
                }
              },
              itemClick: (Prediction prediction) {
                controller.text = prediction.description ?? "";
                controller.selection = TextSelection.fromPosition(
                  TextPosition(offset: prediction.description?.length ?? 0),
                );
              },
              itemBuilder: (context, index, Prediction prediction) {
                return Container(
                  padding: EdgeInsets.all(10),
                  child: Row(
                    children: [
                      Icon(Icons.location_on, color: Colors.deepPurple),
                      SizedBox(width: 7),
                      Expanded(
                        child: Text(
                          prediction.description ?? "",
                          style: TextStyle(fontSize: 16),
                        ),
                      ),
                    ],
                  ),
                );
              },
              seperatedBuilder: Divider(),
              isCrossBtnShown: true,
              containerHorizontalPadding: 10,
              placeType: PlaceType.geocode,
              keyboardType: TextInputType.text,
            ),
          ],
        ),
      ),
    );
  }
}
