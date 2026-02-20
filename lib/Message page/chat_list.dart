import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../home screen/home page.dart';
import 'chat_screen.dart';

enum MessageStatus { sent, delivered, read }

class MessageScreen extends StatefulWidget {  // Changed to StatefulWidget
  const MessageScreen({super.key}) : super();

  @override
  State<MessageScreen> createState() => _MessageScreenState();
}

class _MessageScreenState extends State<MessageScreen> {
  bool _isSearching = false;
  final TextEditingController _searchController = TextEditingController();
  final FocusNode _searchFocusNode = FocusNode();

  final List<Map<String, dynamic>> _allMessages = const [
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
    {
      "name": "John Properties",
      "msg": "Interested in buying your land in Coimbatore",
      "time": "10:30",
      "unread": "2",
      "avatar": "assets/home.jpg",
      "online": true,
      "status": MessageStatus.read,
    },
    {
      "name": "Sarah Broker",
      "msg": "Your house listing has 5 new views",
      "time": "Yesterday",
      "avatar": "assets/home image.png",
      "online": false,
      "status": MessageStatus.delivered,
    },
    {
      "name": "Mike Realty",
      "msg": "When can we schedule a site visit?",
      "time": "09:15",
      "unread": "1",
      "avatar": "assets/home.jpg",
      "online": true,
      "status": MessageStatus.read,
    },
  ];

  List<Map<String, dynamic>> get _filteredMessages {
    if (_searchController.text.isEmpty) {
      return _allMessages;
    }

    final query = _searchController.text.toLowerCase();
    return _allMessages.where((message) {
      return message['name'].toLowerCase().contains(query) ||
          message['msg'].toLowerCase().contains(query);
    }).toList();
  }

  void _startSearch() {
    setState(() {
      _isSearching = true;
    });
    Future.delayed(const Duration(milliseconds: 50), () {
      _searchFocusNode.requestFocus();
    });
  }

  void _stopSearch() {
    setState(() {
      _isSearching = false;
      _searchController.clear();
    });
    _searchFocusNode.unfocus();
  }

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

  Widget _buildMessageList(BuildContext context, List<Map<String, dynamic>> messages) {
    final screenWidth = MediaQuery.of(context).size.width;
    final theme = Theme.of(context);
    final primaryColor = theme.primaryColor;
    final textColor = theme.textTheme.bodyLarge?.color ?? Colors.black;
    final hintColor = theme.hintColor;

    if (messages.isEmpty && _searchController.text.isNotEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.search_off,
              size: 60,
              color: theme.disabledColor.withOpacity(0.6),
            ),
            const SizedBox(height: 16),
            Text(
              'No messages found',
              style: GoogleFonts.lato(
                fontSize: 16,
                color: theme.disabledColor,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Try different keywords',
              style: GoogleFonts.lato(
                fontSize: 14,
                color: theme.disabledColor.withOpacity(0.7),
              ),
            ),
          ],
        ),
      );
    }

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
                          border: Border.all(color: theme.scaffoldBackgroundColor, width: 1.5),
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
                          fontSize: 11,
                          color: textColor.withOpacity(0.75),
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
                    style: TextStyle(color: hintColor, fontSize: 11),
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
  void dispose() {
    _searchController.dispose();
    _searchFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final theme = Theme.of(context);
    final primaryColor = theme.primaryColor;
    final textColor = theme.textTheme.bodyLarge?.color ?? Colors.black;
    const tabCount = 3;

    return DefaultTabController(
      length: tabCount,
      child: Scaffold(
        backgroundColor: theme.scaffoldBackgroundColor,
        appBar: _isSearching
            ? _buildSearchAppBar(context, primaryColor) // Search mode app bar
            : _buildNormalAppBar(context, screenWidth, primaryColor), // Normal app bar

        body: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (!_isSearching) ...[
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
            ],

            Expanded(
              child: TabBarView(
                children: [
                  _buildMessageList(context, _filteredMessages),
                  _buildMessageList(context, _filteredMessages),
                  _buildMessageList(context, _filteredMessages),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Normal App Bar (with search icon)
  AppBar _buildNormalAppBar(BuildContext context, double screenWidth, Color primaryColor) {
    // Option A: background = primaryColor; icons/title = white always (as requested)
    return AppBar(
      backgroundColor: primaryColor,
      elevation: 0,
      title: Text(
        "Message",
        style: GoogleFonts.lato(
          fontSize: screenWidth * 0.050,
          color: Colors.white, // white always (Option A)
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
      actions: [
        IconButton(
          icon: const Icon(Icons.search, color: Colors.white),
          onPressed: _startSearch,
        ),
      ],
      titleSpacing: 0,
    );
  }

  // Search Mode App Bar (with search field and back arrow)
  AppBar _buildSearchAppBar(BuildContext context, Color primaryColor) {
    // keep same primary background and white icons for consistency
    return AppBar(
      backgroundColor: primaryColor,
      elevation: 0,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back, color: Colors.white),
        onPressed: _stopSearch,
      ),
      title: Container(
        height: 40,
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.95),
          borderRadius: BorderRadius.circular(20),
        ),
        child: TextField(
          controller: _searchController,
          focusNode: _searchFocusNode,
          autofocus: true,
          decoration: InputDecoration(
            hintText: 'Search messages or contacts...',
            hintStyle: GoogleFonts.lato(
              color: Colors.grey[600],
              fontSize: 14,
            ),
            border: InputBorder.none,
            contentPadding: const EdgeInsets.only(left: 16, top: 11, bottom: 11),
            suffixIcon: _searchController.text.isNotEmpty
                ? IconButton(
                    icon: const Icon(Icons.clear, color: Colors.grey, size: 20),
                    onPressed: () {
                      _searchController.clear();
                      setState(() {});
                    },
                  )
                : null,
          ),
          style: GoogleFonts.lato(
            color: Colors.black,
            fontSize: 14,
          ),
          onChanged: (value) {
            setState(() {}); // Trigger rebuild for filtering
          },
        ),
      ),
    );
  }
}
