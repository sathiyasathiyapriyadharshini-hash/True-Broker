import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../home screen/home page.dart';
import 'chat_screen.dart';

enum MessageStatus { sent, delivered, read }

class MessageScreen extends StatelessWidget {
  const MessageScreen({super.key}) : super();

  final List<Map<String, dynamic>> messages = const [
    {
      "name": "Darlene Steward",
      "msg": "Pls take a look at the images.",
      "time": "18.31",
      "unread": "5",
      "avatar": "assets/home image.png",
      "online": true,
      "status": MessageStatus.read,
    },
    {
      "name": "Fullstack Designers",
      "msg": "Hello guys, we have discussed about ...",
      "time": "16.04",
      "avatar": "assets/home.jpg",
      "online": false,
      "status": MessageStatus.delivered,
    },
    {
      "name": "Lee Williamson",
      "msg": "Yes, that's gonna work, hopefully.",
      "time": "06.12",
      "avatar": "assets/home image.png",
      "online": true,
      "status": MessageStatus.sent,
    },
{
  "name": "Ronald Mccoy",
  "msg": "Thanks dude 😊",
  "time": "Yesterday",
  "avatar": "assets/home.jpg",
  "online": false,
  "status": MessageStatus.sent,
},
    {
      "name": "Albert Bell",
      "msg": "I'm happy this anime has such great...",
      "time": "Yesterday",
      "avatar": "assets/home image.png",
      "online": false,
      "status": MessageStatus.delivered,
    },
  ];

  void _navigateToChatDetail(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const ChatDetailScreen()),
    );
  }

  Widget _buildTick(MessageStatus status) {
    switch (status) {
      case MessageStatus.sent:
        return const Icon(Icons.check, size: 14, color: Colors.grey);
      case MessageStatus.delivered:
        return const Icon(Icons.done_all, size: 14, color: Colors.grey);
      case MessageStatus.read:
        return const Icon(Icons.done_all, size: 14, color: Colors.blue);
    }
  }

  Widget _buildMessageList(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final primaryColor = Theme.of(context).primaryColor;
    final textColor = Theme.of(context).textTheme.bodyLarge?.color ?? Colors.black;
    final hintColor = Theme.of(context).hintColor;

    return ListView.separated(
      padding: const EdgeInsets.symmetric(vertical: 4),
      itemCount: messages.length,
      separatorBuilder: (context, index) => const SizedBox(height: 4),
      itemBuilder: (context, index) {
        final item = messages[index];

        return GestureDetector(
          onTap: () => _navigateToChatDetail(context),
          child: Container(
            margin: EdgeInsets.symmetric(horizontal: screenWidth * 0.04),
            child: ListTile(
              leading: Stack(
                children: [
                  CircleAvatar(
                    backgroundImage: AssetImage(item['avatar']),
                    radius: 20,
                  ),
                  if (item['online'] == true)
                    Positioned(
                      bottom: 2,
                      right: 2,
                      child: Container(
                        width: 8,
                        height: 8,
                        decoration: BoxDecoration(
                          color: Colors.green,
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.white, width: 1.5),
                        ),
                      ),
                    ),
                ],
              ),

              title: Text(
                item['name'],
                style: GoogleFonts.lato(
                  fontWeight: FontWeight.bold,
                  color: primaryColor,
                  fontSize: 14,
                ),
              ),

              subtitle: Padding(
                padding: const EdgeInsets.only(top: 2.0),
                child: Row(
                  children: [
                    _buildTick(item['status']),
                    const SizedBox(width: 4),
                    Expanded(
                      child: Text(
                        item['msg'],
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: GoogleFonts.lato(
                          fontSize: 10.95,
                          color: textColor.withOpacity(0.7),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              trailing: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    item['time'],
                    style: TextStyle(color: hintColor, fontSize: 10.95),
                  ),
                  if (item.containsKey('unread'))
                    Container(
                      margin: const EdgeInsets.only(top: 5),
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      decoration: BoxDecoration(
                        color: const Color(0xff1E8540),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        item['unread'],
                        style: GoogleFonts.lato(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                      ),
                    ),
                ],
              ),

              contentPadding: const EdgeInsets.symmetric(horizontal: 8),
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final primaryColor = Theme.of(context).primaryColor;
    final textColor = Theme.of(context).textTheme.bodyLarge?.color ?? Colors.black;
    final tabCount = 3;

    return DefaultTabController(
      length: tabCount,
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: primaryColor,
          elevation: 0,
          title: Text(
            "Message",
            style: GoogleFonts.lato(
              fontSize: screenWidth * 0.050,
              color: Colors.white,
              fontWeight: FontWeight.w600,
            ),
          ),
          leading: IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.white),
            onPressed: () => Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => const Homescreen()),
            ),
          ),
          actions: const [
            Icon(Icons.search, color: Colors.white),
          ],
          titleSpacing: 0,
        ),

        body: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            Container(
              alignment: Alignment.centerLeft,
              height: 48,
              child: Center(
                child: TabBar(
                  indicatorSize: TabBarIndicatorSize.tab,
                  indicatorColor: primaryColor,
                  labelColor: primaryColor,
                  unselectedLabelColor: textColor.withOpacity(0.6),
                  labelStyle: GoogleFonts.lato(
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                  unselectedLabelStyle: GoogleFonts.lato(
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                  tabs: const [
                    Tab(text: "ALL"),
                    Tab(text: "BUYING"),
                    Tab(text: "SELLING"),
                  ],
                ),
              ),
            ),

            Expanded(
              child: TabBarView(
                children: [
                  _buildMessageList(context),
                  _buildMessageList(context),
                  _buildMessageList(context),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
