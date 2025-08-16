import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:ziyaproject/views/login&signup pages/signupscreen.dart';
import 'package:ziyaproject/widgets/appbar.dart';
import 'package:ziyaproject/widgets/contactus.dart';
import 'package:ziyaproject/widgets/home widgets/banner.dart';
import 'package:ziyaproject/widgets/home widgets/footerbanner.dart';
import 'package:ziyaproject/widgets/home widgets/greetingcard.dart';
import 'package:ziyaproject/widgets/home widgets/statussection.dart';
import 'package:ziyaproject/widgets/home widgets/task history.dart';
import 'package:ziyaproject/widgets/home widgets/shimmerlocationbanner.dart';

import 'package:shimmer/shimmer.dart';

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String _userLocation = 'KOTTAYAM';
  bool _bannerLoading = true;
  final user = FirebaseAuth.instance.currentUser;
  final sampleTasks = [
    Task(date: DateTime(2025, 7, 10), title: 'Submitted Report', status: 'Completed'),
    Task(date: DateTime(2025, 7, 9), title: 'Data Validation', status: 'Validated'),
    Task(date: DateTime(2025, 7, 8), title: 'Initial Setup', status: 'Completed'),
  ];

  @override
  void initState() {
    super.initState();
    _loadBannerSim();
  }

  Future<void> _loadBannerSim() async {
    setState(() => _bannerLoading = true);
    await Future.delayed(Duration(milliseconds: 800));
    setState(() => _bannerLoading = false);
  }

  @override
  Widget build(BuildContext ctx) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: CustomAppBar(
        title: 'Welcome Home',
        onProfileLogout: () async {
          await FirebaseAuth.instance.signOut();
          Navigator.of(ctx).pushReplacementNamed('/login');
        },
        onNotificationTap: () {},
        onLogoTap: () {},
      ),
      body: SingleChildScrollView(
        child: Column(crossAxisAlignment: CrossAxisAlignment.center, children: [
         
         Row(
  mainAxisAlignment: MainAxisAlignment.spaceBetween,
  crossAxisAlignment: CrossAxisAlignment.center,
  children: [
 
    ElevatedButton.icon(
      onPressed: () async {
        final selected = await Navigator.push<String>(
          context,
          MaterialPageRoute(
            builder: (_) => LocationSelectorPage(initial: _userLocation),
          ),
        );
        if (selected != null && selected != _userLocation) {
          setState(() => _userLocation = selected);
          await _loadBannerSim();
        }
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.blue, 
        foregroundColor: Colors.white, 
      ),
      icon: Icon(Icons.location_on, color: Colors.red), 
      label: Text(_userLocation,style: TextStyle(fontSize: 8),),
    ),

   
    Row(
      children: [
        Text(
          'Internship Program',
          style: TextStyle(
            fontSize: 8,
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(width: 5),
        TextButton(
          onPressed: () {
          
          },
          child: Text('See Details',style: TextStyle(color: Colors.blue),),
        ),
      ],
    ),
  ],
),

       
          Container(
            margin: EdgeInsets.symmetric(vertical: 16),
            height: 180,
            width: double.infinity,
            child: _bannerLoading
                ? Shimmer.fromColors(
                    baseColor: Colors.grey.shade300,
                    highlightColor: Colors.grey.shade100,
                    child: Container(color: Colors.white),
                  )
                : ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.asset(
                      'assets/banners/${_userLocation.toLowerCase()}.jpg',
                      fit: BoxFit.cover,
                    ),
                  ),
          ),

          SizedBox(height: 40),
          SizedBox(
            height: 180,
            child: BannerCarousel(
              imagePaths: ['assets/images/ziya.jpeg', 'assets/images/ziya.jpeg', 'assets/images/ziya.jpeg'],
              onBannerTap: (index) {},
            ),
          ),
          SizedBox(height: 40),
          GreetingCard(userName: user?.displayName ?? user?.email ?? 'User'),
          SizedBox(height: 8),
          InternshipStatusCard(
            tasksCompleted: 5,
            validationStatus: 'Pending',
            validBalance: 899.50,
            totalCredits: 75,
            onWalletTap: () {},
            onEarningsTap: () {},
          ),
          SizedBox(height: 8),
          SizedBox(height: 400, child: TaskHistoryList(tasks: sampleTasks)),
          SizedBox(height: 8),
          Text('Welcome,'),
          SizedBox(height: 8),
          Text(user?.email ?? 'User', style: TextStyle(color: Colors.red)),
          SizedBox(height: 24),
          ElevatedButton.icon(
            onPressed: () => Navigator.push(ctx, MaterialPageRoute(builder: (_) => RegisterScreen())),
            icon: Icon(Icons.dashboard, color: Colors.blue),
            label: Text('Home', style: TextStyle(color: Colors.blue)),
            style: ElevatedButton.styleFrom(backgroundColor: Colors.white, elevation: 0),
          ),
          SizedBox(height: 64),
          BottomCarouselBanner(
            imagePaths: ['assets/images/ziya.jpeg', 'assets/images/ziya.jpeg', 'assets/images/ziya.jpeg'],
            onBannerTap: (idx) {},
            height: 90,
          ),
          SizedBox(height: 24),
          ContactUsSection(
            description: 'Need help or have any questions? Reach out to us!',
            phone: '123456789',
            address: 'test No 123456 xyz',
            facebookUrl: 'https://www.facebook.com/',
            twitterUrl: 'https://x.com/i/flow/login?lang=en',
            instagramUrl: 'https://www.instagram.com/accounts/login/?hl=en',
            WhatsappUrl: 'https://www.facebook.com/',
            websiteUrl: 'https://www.bmw.com/en/index.html',
            gmailUrl: 'dintualexvarghese2000@gmail.com',
          ),
          SizedBox(height: 100), 
        ]),
      ),
    );
  }
}


















































// import 'package:flutter/material.dart';
// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:ziyaproject/views/login&signup pages/signupscreen.dart';
// import 'package:ziyaproject/views/login&signup pages/socialmedia confirm.dart';
// import 'package:ziyaproject/widgets/appbar.dart';
// import 'package:ziyaproject/widgets/contactus.dart';
// import 'package:ziyaproject/widgets/home widgets/banner.dart';
// import 'package:ziyaproject/widgets/home widgets/footerbanner.dart';
// import 'package:ziyaproject/widgets/home widgets/greetingcard.dart';
// import 'package:ziyaproject/widgets/home widgets/statussection.dart';
// import 'package:ziyaproject/widgets/home widgets/task history.dart';
// import 'package:ziyaproject/widgets/home%20widgets/shimmerlocationbanner.dart';

// class HomeScreen extends StatelessWidget {
//   @override
//   Widget build(BuildContext ctx) {
//     String _userLocation = 'KOTTAYAM';
//     final user = FirebaseAuth.instance.currentUser;
//     final sampleTasks = [
//       Task(date: DateTime(2025, 7, 10), title: 'Submitted Report', status: 'Completed'),
//       Task(date: DateTime(2025, 7, 9), title: 'Data Validation', status: 'Validated'),
//       Task(date: DateTime(2025, 7, 8), title: 'Initial Setup', status: 'Completed'),
//     ];

//     return Scaffold(
//       backgroundColor: Colors.white,
//       appBar: CustomAppBar(
//     title: 'Welcome Home',
//     onProfileLogout: () async {
//       await FirebaseAuth.instance.signOut();
//       Navigator.of(ctx).pushReplacementNamed('/login');
//     },
//     onNotificationTap: () {
    
//     },
//     onLogoTap: () {
      
//     },
//   ),
//       body: Stack(
//         children: [
//           SingleChildScrollView(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.center,
//               children: [
               
//                 SizedBox(height: 40), 
                
//                 SizedBox(
//                   height: 180,
//                   child: BannerCarousel(
//                     imagePaths: [
//                       'assets/images/ziya.jpeg',
//                       'assets/images/ziya.jpeg',
//                       'assets/images/ziya.jpeg',
//                     ],
//                     onBannerTap: (index) {
                      
//                     },
//                   ),
//                 ),
//                 SizedBox(height: 40),

//                 GreetingCard(userName: user?.displayName ?? user?.email ?? 'User'),
//                 SizedBox(height: 8),

            
//                 InternshipStatusCard(
//                   tasksCompleted: 5,
//                   validationStatus: 'Pending',
//                   validBalance: 899.50,
//                   totalCredits: 75,
//                   onWalletTap: () {
                  
//                   },
//                   onEarningsTap: () {
                  
//                   },
//                 ),
//                 SizedBox(height: 8),

              
//                 SizedBox(
//                   height: 400,
//                   child: TaskHistoryList(tasks: sampleTasks),
//                 ),
//                 SizedBox(height: 8),

//                 Text('Welcome,'),
//                 SizedBox(height: 8),
//                 Text(
//                   user?.email ?? 'User',
//                   style: TextStyle(color: Colors.red),
//                 ),
//                 SizedBox(height: 24),
//                 ElevatedButton.icon(
//                   onPressed: () {
//                     Navigator.push(
//                       ctx,
//                       MaterialPageRoute(builder: (_) => RegisterScreen()),
//                     );
//                   },
//                   icon: Icon(Icons.dashboard, color: Colors.blue),
//                   label: Text('Home', style: TextStyle(color: Colors.blue)),
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: Colors.white,
//                     elevation: 0,
//                   ),
//                 ),
//                 SizedBox(height: 64),
//                  BottomCarouselBanner(
//       imagePaths: [
//         'assets/images/ziya.jpeg',
//         'assets/images/ziya.jpeg',
//         'assets/images/ziya.jpeg',
//       ],
//       onBannerTap: (idx) {
//         // Handle tap: navigate or open external link
//       },
//       height: 90,
//     ),
//     SizedBox(height: 24),
//                 // Contact us section at bottom of scroll
//                 ContactUsSection(
//                   description: 'Need help or have any questions? Reach out to us!',
//                   phone: '123456789',
//                   address: 'test No 123456 xyz',
//                   facebookUrl: 'https://www.facebook.com/',
//                   twitterUrl: 'https://x.com/i/flow/login?lang=en',
//                   instagramUrl: 'https://www.instagram.com/accounts/login/?hl=en',
//                   WhatsappUrl: 'https://www.facebook.com/',
//                   websiteUrl: 'https://www.bmw.com/en/index.html',
//                   gmailUrl: 'dintualexvarghese2000@gmail.com',
//                 ),
//                 SizedBox(height: 100), // bottom padding to avoid overlap
//               ],
//             ),
//           ),

//           // Fixed bottom banner overlay
          
//         ],
//       ),
//     );
//   }
// }


















// import 'package:flutter/material.dart';
// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:ziyaproject/views/login&signup%20pages/signupscreen.dart';
// import 'package:ziyaproject/views/login&signup%20pages/socialmedia%20confirm.dart';
// import 'package:ziyaproject/widgets/contactus.dart';
// import 'package:ziyaproject/widgets/home%20widgets/banner.dart';
// import 'package:ziyaproject/widgets/home%20widgets/footerbanner.dart';
// import 'package:ziyaproject/widgets/home%20widgets/greetingcard.dart';
// import 'package:ziyaproject/widgets/home%20widgets/statussection.dart';
// import 'package:ziyaproject/widgets/home%20widgets/task%20history.dart';

// class HomeScreen extends StatelessWidget {
//   @override
//   Widget build(BuildContext ctx) {
//     final user = FirebaseAuth.instance.currentUser;
//     final sampleTasks = [
//   Task(date: DateTime(2025, 7, 10), title: 'Submitted Report', status: 'Completed'),
//   Task(date: DateTime(2025, 7, 9), title: 'Data Validation', status: 'Validated'),
//   Task(date: DateTime(2025, 7, 8), title: 'Initial Setup', status: 'Completed'),
// ];

//     return Scaffold(
//       backgroundColor: Colors.white,
//       appBar: AppBar(
//         backgroundColor: Colors.white,
//         title: Text('Welcome Home'),
//         actions: [
//           IconButton(
//             icon: Icon(Icons.logout,color: Colors.red,),
//             tooltip: 'Logout',
//             onPressed: () async {
//               await FirebaseAuth.instance.signOut();
//               Navigator.of(ctx).pushReplacementNamed('/login');
//             },
//           )
//         ],
//       ),
//       body: SingleChildScrollView(
//         child: Center(
//           child: Column(
//             mainAxisSize: MainAxisSize.min,
//             children: [
//                SizedBox(height: 300),
//                 BannerCarousel(
//           imagePaths: [
//             'assets/images/pul.jpeg',
//              'assets/images/pul.jpeg',
//         'assets/images/ziya.jpeg',
//             // 'assets/images/ziya.jpg',
            
//           ],
//           onBannerTap: (index) {
//             // Navigate based on tapped banner index
//             // Navigator.push(
//             //   context,
//             //   MaterialPageRoute(
//             //     builder: (_) => BannerDetailPage(bannerIndex: index),
//             //   ),
//             // );
//           },
//         ),
//         SizedBox(height :40),

//         GreetingCard(userName: user?.email ?? 'User'),
//           SizedBox(height: 8),
//           InternshipStatusCard(
//   tasksCompleted: 5,
//   validationStatus: 'Pending',
//   validBalance: 1200.50,
//   totalCredits: 250,
//   onWalletTap: () {
//     // Navigator.push(context, MaterialPageRoute(builder: (_) => WalletPage()));
//   },
//   onEarningsTap: () {
//     // Navigator.push(context, MaterialPageRoute(builder: (_) => EarningsPage()));
//   },
// ),SizedBox(height: 8),



// TaskHistoryList(tasks: sampleTasks),
// SizedBox(height: 8),
        
//               Text(
//                 'Welcome,',
                
//               ),
//               SizedBox(height: 8),
//               Text(
//                 user?.email ?? 'User',
//                 style: TextStyle(color: Colors.red),
                
//               ),
//               SizedBox(height: 24),
//              ElevatedButton.icon(
//           onPressed: () {
//             Navigator.push(
//         ctx,
//         MaterialPageRoute(builder: (_) => RegisterScreen()),
//             );
//           },
//           icon: Icon(Icons.dashboard, color: Colors.blue),
//           label: Text('Home', style: TextStyle(color: Colors.blue)),
//           style: ElevatedButton.styleFrom(
//             backgroundColor: Colors.white,
//             elevation: 0,
//           ),
//         ),
//                SizedBox(height: 64),
//                 FixedBottomBanner(
//         imagePath: 'assets/images/ziya.jpeg',
//         height: 90, // adjust as needed
//         onTap: () {
//           // Navigator.push(context,
//           //   MaterialPageRoute(builder: (_) => AdDetailPage()),
//           // );
//         },
//       ),
        
//               ContactUsSection(
//                 description: 'Need help or have any questions? Reach out to us!',
//                 phone: '123456789',
//                 address: 'test No 123456 xyz',
//                 facebookUrl: 'https://www.facebook.com/',
//                 twitterUrl: 'https://x.com/i/flow/login?lang=en',
//                 instagramUrl: 'https://www.instagram.com/accounts/login/?hl=en',
//                 WhatsappUrl:'https://www.facebook.com/',
//                 websiteUrl:'https://www.bmw.com/en/index.html',
//                 gmailUrl:'dintualexvarghese2000@gmail.com'
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }





