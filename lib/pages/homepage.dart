import 'package:flutter/material.dart';
import 'package:go_moon/widgets/custom_dropdown_button.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late double _deviceHeight, _deviceWidth;

  final List<String> _destinations = const ['NGSKI Station', 'HRSMA Station'];
  final List<String> _travellers = const [
    '1 Traveller',
    '2 Travellers',
    '3 Travellers',
    '4 Travellers',
  ];
  final List<String> _seatClasses = const [
    'Economy',
    'Business',
    'First Class',
    'Private',
  ];

  late String _selectedDestination;
  late String _selectedTravellers;
  late String _selectedSeatClass;

  @override
  void initState() {
    super.initState();
    _selectedDestination = _destinations.first;
    _selectedTravellers = _travellers.first;
    _selectedSeatClass = _seatClasses.first;
  }

  @override
  Widget build(BuildContext context) {
    _deviceHeight = MediaQuery.of(context).size.height;
    _deviceWidth = MediaQuery.of(context).size.width;
    return Scaffold(
      body: SafeArea(
        child: Container(
          height: _deviceHeight,
          width: _deviceWidth,
          padding: EdgeInsets.symmetric(horizontal: _deviceWidth * 0.05),
          child: Stack(
            children: [
              Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                mainAxisSize: MainAxisSize.max,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [_pageTitle(), _bookRideWidget()],
              ),
              Align(
                alignment: Alignment.centerRight,
                child: IgnorePointer(child: _astroImageWidget()),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _pageTitle() {
    return const Text(
      '#GoMoon',
      style: TextStyle(
        fontSize: 70,
        fontWeight: FontWeight.w800,
        color: Colors.white,
      ),
    );
  }

  Widget _astroImageWidget() {
    return Container(
      width: _deviceWidth,
      decoration: const BoxDecoration(
        image: DecorationImage(
          fit: BoxFit.fitWidth,
          image: AssetImage('assets/images/astronaut.png'),
        ),
      ),
    );
  }

  Widget _bookRideWidget() {
    return SizedBox(
      height: _deviceHeight * 0.25,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        mainAxisSize: MainAxisSize.max,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _destionationDropdownWidget(),
          _travellersInformationWidget(),
          _rideButton(),
        ],
      ),
    );
  }

  Widget _destionationDropdownWidget() {
    return CustomDropdownButtonClass(
      values: _destinations,
      width: _deviceWidth,
      value: _selectedDestination,
      onChanged: (value) {
        setState(() {
          _selectedDestination = value!;
        });
      },
    );
  }

  Widget _travellersInformationWidget() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      mainAxisSize: MainAxisSize.max,
      children: [
        CustomDropdownButtonClass(
          values: _travellers,
          width: _deviceWidth * 0.5,
          value: _selectedTravellers,
          onChanged: (value) {
            setState(() {
              _selectedTravellers = value!;
            });
          },
        ),
        CustomDropdownButtonClass(
          values: _seatClasses,
          width: _deviceWidth * 0.35,
          value: _selectedSeatClass,
          onChanged: (value) {
            setState(() {
              _selectedSeatClass = value!;
            });
          },
        ),
      ],
    );
  }

  Widget _rideButton() {
    return Container(
      width: _deviceWidth,
      height: _deviceHeight * 0.07,
      padding: EdgeInsets.only(bottom: _deviceHeight * 0.01),
      decoration: BoxDecoration(
        color: const Color.fromRGBO(255, 204, 0, 1),
        borderRadius: BorderRadius.circular(10),
      ),
      child: MaterialButton(
        onPressed: () {
          showDialog(
            context: context,
            builder: (BuildContext context) {
              return AlertDialog(
                title: const Text('Booking Confirmation'),
                content: Text(
                  'Book a ride to $_selectedDestination for $_selectedTravellers in $_selectedSeatClass',
                ),
                actions: [
                  TextButton(
                    onPressed: () {
                      Navigator.of(context).pop();
                    },
                    child: const Text('Confirm'),
                  ),
                ],
              );
            },
          );
        },
        child: const Text(
          'Book Ride!',
          style: TextStyle(
            color: Colors.black,
            fontSize: 20,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}
