import 'package:flutter/material.dart';
import 'package:smarthome/utils/smartdeviceBox.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  //padding constants
  final double horizontalpadding = 40;
  final double verticalpadding = 25;

  //list of smart devices
  List mySmartDevices = [
    //smartDeviceName ,iconpath,powerStatus
    ["Smart Light", "lib/assets/icons/bulb.png", false],
    ["Smart Ac", "lib/assets/icons/ac.png", false],
    ["Smart Fan", "lib/assets/icons/fan.png", false],
    ["Smart Tv", "lib/assets/icons/tv.png", false],
  ];

  //power button switched
  void powerSwitchChanged (bool value,int index){

      setState(() {
        mySmartDevices [index][2]=value;
      });

  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[300],
      body: SafeArea(
        child: Column(
          children: [
            //custom app bar
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: horizontalpadding,
                vertical: verticalpadding,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Image.asset(
                    'lib/assets/icons/grid.png',
                    height: 45,
                    color: Colors.grey[800],
                  ),
                  Icon(Icons.person, size: 45, color: Colors.grey[800]),
                ],
              ),
            ),

            SizedBox(height: 20),
            //welcome home mitch
            Padding(
              padding: EdgeInsets.symmetric(horizontal: horizontalpadding),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Welcome Home"),
                  Text("Priyanshu Dangi", style: TextStyle(fontSize: 40)),
                ],
              ),
            ),

            const SizedBox(height: 20),

            //smart device and grid
            Padding(
              padding: EdgeInsets.symmetric(horizontal: horizontalpadding),
              child: Text("Smart Devices"),
            ),
            Expanded(
              child: GridView.builder(
                padding: EdgeInsets.all(25),
                itemCount: mySmartDevices.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 1 / 1.3,
                ),
                itemBuilder: (context, index) {
                  return SmartDeviceBox(
                    iconPath: mySmartDevices[index][1],
                    powerOn: mySmartDevices[index][2],
                    smartDevicename: mySmartDevices[index][0],
                    onChanged: (value)=> powerSwitchChanged(value, index),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
