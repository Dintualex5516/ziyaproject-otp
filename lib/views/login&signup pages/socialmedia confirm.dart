
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:ziyaproject/service/authentication.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class SocialFollowPage extends StatefulWidget {
  final String userId; 

  SocialFollowPage({required this.userId}); 

  @override
  _SocialFollowPageState createState() => _SocialFollowPageState();
}

class _SocialFollowPageState extends State<SocialFollowPage> {
  final Map<String, bool> _clicked = {
    'Facebook': false,
    'Instagram': false,
    'YouTube': false,
    'WhatsApp': false,
    'Snapchat': false,
    'Threads': false,
  };

  final Map<String, String> _urls = {
    'Facebook': 'https://www.facebook.com/yourpage',
    'Instagram': 'https://www.instagram.com/yourpage',
    'YouTube': 'https://www.youtube.com/yourchannel',
    'WhatsApp': 'https://wa.me/yourphonenumber',
    'Snapchat': 'https://www.snapchat.com/add/yourusername',
    'Threads': 'https://www.threads.net/@yourusername',
  };

  int get doneCount => _clicked.values.where((v) => v).length;

  Future<void> _followAndOpen(String key) async {
    final uri = Uri.parse(_urls[key]!);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
      setState(() => _clicked[key] = true);
    }
  }

  @override
  void initState() {
    super.initState();
    _checkIfFollowed();
  }

  Future<void> _checkIfFollowed() async {
    DocumentSnapshot userDoc = await FirebaseFirestore.instance
        .collection('users')
        .doc(widget.userId) 
        .get();

    if (userDoc.exists) {
      bool hasSeenSocialFollow = userDoc['hasSeenSocialFollow'] ?? false;

      if (hasSeenSocialFollow) {
        
        Navigator.pushReplacementNamed(context, '/home');
      }
    }
  }

  Future<void> _completeFollowProcess() async {
    await FirebaseFirestore.instance
        .collection('users')
        .doc(widget.userId) 
        .update({'hasSeenSocialFollow': true});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text('Follow Us First', style: TextStyle(color: Colors.black)),
        backgroundColor: Colors.white,
        centerTitle: true,
        elevation: 1,
        leading: BackButton(color: Colors.black),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
          children: [
            Image.asset('assets/images/pul.jpeg', width: 100, height: 100),
            SizedBox(height: 16),
            Text(
              'Welcome to\nPulsePost!',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.blue),
            ),
            SizedBox(height: 8),
            Text(
              'To get started, please follow us on the platforms below. '
              'This helps you stay informed and get priority in tasks.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 14),
            ),
            SizedBox(height: 24),
            Row(children: [
              Text('Progress'),
              Spacer(),
              Text('$doneCount/6'),
            ]),
            SizedBox(height: 6),
            LinearProgressIndicator(
              value: doneCount / 6,
              color: Colors.blueAccent,
              backgroundColor: Colors.grey.shade300,
            ),
            SizedBox(height: 16),

            ..._clicked.keys.map((key) {
              final iconData = {
                'Facebook': FontAwesomeIcons.facebook,
                'Instagram': FontAwesomeIcons.instagram,
                'YouTube': FontAwesomeIcons.youtube,
                'WhatsApp': FontAwesomeIcons.whatsapp,
                'Snapchat': FontAwesomeIcons.snapchat,
                'Threads': FontAwesomeIcons.threads,
              }[key]!;

              final iconColor = {
                'Facebook': Colors.blue.shade800,
                'Instagram': Colors.purple,
                'YouTube': Colors.red,
                'WhatsApp': Colors.green,
                'Snapchat': Colors.yellow.shade700,
                'Threads': Colors.black,
              }[key]!;

              final actionLabel = {
                'Facebook': 'Follow',
                'Instagram': 'Follow',
                'YouTube': 'Subscribe',
                'WhatsApp': 'Join',
                'Snapchat': 'Follow',
                'Threads': 'Follow',
              }[key]!;

              final doneLabel = {
                'Facebook': "I've Followed",
                'Instagram': "I've Followed",
                'YouTube': "I've Subscribed",
                'WhatsApp': "I've Joined",
                'Snapchat': "I've Followed",
                'Threads': "I've Followed",
              }[key]!;

              return Card(
                color: Colors.white,
                margin: const EdgeInsets.symmetric(vertical: 8),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          FaIcon(iconData, size: 32, color: iconColor),
                          SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(key, style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
                                SizedBox(height: 2),
                                Text(
                                  key == 'YouTube'
                                      ? 'Subscribe to our YouTube'
                                      : key == 'WhatsApp'
                                          ? 'Join our WhatsApp Broadcast'
                                          : 'Follow us on $key',
                                  style: TextStyle(fontSize: 12),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 25),
                      Row(
                        children: [
                          SizedBox(
                            width: 102,
                            height: 36,
                            child: OutlinedButton.icon(
                              onPressed: () => _followAndOpen(key),
                              icon: Icon(Icons.person_add, size: 16),
                              label: Text(actionLabel, style: TextStyle(fontSize: 12)),
                              style: OutlinedButton.styleFrom(
                                backgroundColor: Colors.white,
                                foregroundColor: Colors.black,
                                side: BorderSide(color: Colors.grey.shade400),
                                padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(3)),
                              ),
                            ),
                          ),
                          SizedBox(width: 145),
                          SizedBox(
                            width: 100,
                            height: 36,
                            child: ElevatedButton(
                              onPressed: _clicked[key]! ? () {} : null,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: _clicked[key]!
                                    ? Colors.blueAccent
                                    : Colors.grey.shade300,
                                foregroundColor: Colors.white,
                                padding: EdgeInsets.zero,
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(3)),
                              ),
                              child: Text(doneLabel, style: TextStyle(fontSize: 12)),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              );
            }).toList(),

            SizedBox(height: 16),
            Text('Please follow all platforms above to unlock access'),
            SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: doneCount == 6
                    ? () async {
                        await _completeFollowProcess(); 
                        Navigator.pushReplacementNamed(context, '/home');
                      }
                    : null,
                style: ElevatedButton.styleFrom(
                  backgroundColor: doneCount == 6 ? Colors.blueAccent : Colors.grey.shade300,
                  foregroundColor: Colors.white,
                  padding: EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                ),
                child: Text('Complete all follows to continue'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}