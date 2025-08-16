
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';


class ContactUsSection extends StatelessWidget {
  final String description;
  final String phone;
  final String address;
  final String websiteUrl;
  final String facebookUrl;
  final String twitterUrl;
  final String instagramUrl;
  final String WhatsappUrl;
  final String gmailUrl;

  const ContactUsSection({
    Key? key,
    required this.description,
    required this.phone,
    required this.address,
    this.facebookUrl = '',
    this.websiteUrl = '',
    this.twitterUrl = '',
    this.instagramUrl = '',
    this.WhatsappUrl = '',
    this.gmailUrl ='',
  }) : super(key: key);

 Future<void> _launchUrl(BuildContext context, String url) async {
  final uri = Uri.parse(url);
  try {
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      throw 'Could not launch $url';
    }
  } catch (e) {
    ScaffoldMessenger.of(context)
      .showSnackBar(SnackBar(content: Text('Could not open $url')));
  }
}

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.grey.shade200,
      padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Text(
              'Contact Us',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
            ),
          ),
          const SizedBox(height: 8),
          Center(child: Text(description)),
          const SizedBox(height: 8),
          Center(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                children: [
                  const SizedBox(width: 18),
              
                  const Icon(Icons.phone, size: 20,color: Colors.blue,),
                  const SizedBox(width: 1),
                  Text(phone),
                  const SizedBox(width: 28),
              
                  const Icon(Icons.location_on, size: 20,color: Colors.green,),
                  const SizedBox(width: 8),
                  Expanded(child: Text(address)),
                ],
              ),
            ),
          ),
         
          const SizedBox(height: 5),
          Center(
            child: Row(
              
              children: [
                  const SizedBox(width: 70),
                if (facebookUrl.isNotEmpty)
                  IconButton(
                    icon: const FaIcon(FontAwesomeIcons.facebook, color: Colors.blue),
                    onPressed: () => _launchUrl(context,facebookUrl),
                  ),
                if (twitterUrl.isNotEmpty)
                  IconButton(
                    icon: const FaIcon(FontAwesomeIcons.xTwitter, color: Colors.lightBlue),
                    onPressed: () => _launchUrl(context,twitterUrl),
                  ),
                if (instagramUrl.isNotEmpty)
                  IconButton(
                    icon: const FaIcon(FontAwesomeIcons.instagram, color: Colors.purple),
                    onPressed: () => _launchUrl(context,instagramUrl),
                  ),
                if (WhatsappUrl.isNotEmpty)
                  IconButton(
                    icon: const FaIcon(FontAwesomeIcons.whatsapp, color: Color.fromARGB(255, 19, 201, 50)),
                    onPressed: () => _launchUrl(context,WhatsappUrl),
                  ),
                 if (gmailUrl.isNotEmpty)
                  IconButton(
                    icon: const FaIcon(FontAwesomeIcons.envelope, color: Colors.red),
                    onPressed: () {
                      final mailUri = Uri(
                        scheme: 'mailto',
                        path: gmailUrl,
                       
                      );
                      _launchUrl(context, mailUri.toString());
                    },
                  ),
            
              ],
            ),
          ),
           const SizedBox(height: 10),
            const SizedBox(width: 10),
          
          
          if (websiteUrl.isNotEmpty)
            Row(
              children: [
                const SizedBox(width:100),
                const Icon(Icons.web, size: 20 ,color: Colors.red,),
                const SizedBox(width: 8),
                GestureDetector(
                  onTap: () => _launchUrl(context,websiteUrl),
                  child: Text(
                    "www.BMWUS.com",
                    style: TextStyle(
                      color: Colors.blue,
                      decoration: TextDecoration.underline,
                    ),
                  ),
                ),
              ],
            ),
        ],
      ),
    );
  }
}
