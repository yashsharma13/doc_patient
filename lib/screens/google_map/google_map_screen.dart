// import 'package:flutter/material.dart';
// import 'package:google_maps_flutter/google_maps_flutter.dart';
// import 'package:geolocator/geolocator.dart';
// import 'package:geocoding/geocoding.dart';

// class GoogleMapScreen extends StatefulWidget {
//   @override
//   _GoogleMapScreenState createState() => _GoogleMapScreenState();
// }

// class _GoogleMapScreenState extends State<GoogleMapScreen> {
//   final CameraPosition _initialPosition = CameraPosition(
//     target: LatLng(23.15, 75.77),
//     zoom: 14,
//   );

//   GoogleMapController? _controller;
//   TextEditingController _addressController = TextEditingController();
//   Marker? _currentLocationMarker;
//   Marker? _selectedLocationMarker;
//   LatLng? _currentPositionLatLng;

//   @override
//   void initState() {
//     super.initState();
//     _addressController.text = 'Fetching location...';
//     _getCurrentLocation();
//   }

//   Future<void> _getCurrentLocation() async {
//     bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
//     if (!serviceEnabled) {
//       return Future.error('Location services are disabled.');
//     }

//     LocationPermission permission = await Geolocator.checkPermission();
//     if (permission == LocationPermission.denied) {
//       permission = await Geolocator.requestPermission();
//       if (permission == LocationPermission.denied) {
//         return Future.error('Location permissions are denied');
//       }
//     }

//     if (permission == LocationPermission.deniedForever) {
//       return Future.error('Location permissions are permanently denied.');
//     }

//     Position position = await Geolocator.getCurrentPosition(
//       desiredAccuracy: LocationAccuracy.high,
//     );

//     _currentPositionLatLng = LatLng(position.latitude, position.longitude);

//     // Add current location marker
//     _currentLocationMarker = Marker(
//       markerId: MarkerId('currentLocation'),
//       position: _currentPositionLatLng!,
//       infoWindow: InfoWindow(title: 'Current Location'),
//       icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueBlue),
//       onTap: () {
//         // Move camera to current location if tapped
//         _controller?.animateCamera(
//           CameraUpdate.newLatLng(_currentPositionLatLng!),
//         );
//       },
//     );

//     // Move camera
//     _controller?.animateCamera(CameraUpdate.newLatLng(_currentPositionLatLng!));

//     // Get address
//     List<Placemark> placemarks = await placemarkFromCoordinates(
//       position.latitude,
//       position.longitude,
//     );

//     Placemark place = placemarks[0];

//     setState(() {
//       _addressController.text =
//           "${place.street}, ${place.locality}, ${place.country}";
//     });
//   }

//   void _onMapTapped(LatLng tappedPoint) {
//     setState(() {
//       _selectedLocationMarker = Marker(
//         markerId: MarkerId('selectedLocation'),
//         position: tappedPoint,
//         infoWindow: InfoWindow(
//           title: 'Selected Location',
//           snippet: 'Tap to go back to current location',
//           onTap: () {
//             // Go back to current location when marker is tapped
//             if (_currentPositionLatLng != null) {
//               _controller?.animateCamera(
//                 CameraUpdate.newLatLng(_currentPositionLatLng!),
//               );
//             }
//           },
//         ),
//         icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueRed),
//       );
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text('Google Map with Location')),
//       body: Column(
//         children: [
//           Padding(
//             padding: EdgeInsets.all(8),
//             child: TextField(
//               readOnly: true,
//               controller: _addressController,
//               decoration: InputDecoration(
//                 labelText: 'Current Location',
//                 border: OutlineInputBorder(),
//               ),
//             ),
//           ),
//           Expanded(
//             child: GoogleMap(
//               initialCameraPosition: _initialPosition,
//               onMapCreated: (controller) {
//                 _controller = controller;
//                 setState(() {}); // Refresh to show current marker
//               },
//               myLocationEnabled: true,
//               myLocationButtonEnabled: true,
//               markers: {
//                 if (_currentLocationMarker != null) _currentLocationMarker!,
//                 if (_selectedLocationMarker != null) _selectedLocationMarker!,
//               },
//               onTap: _onMapTapped,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
