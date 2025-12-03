import 'package:flutter/material.dart';

class Notificationscreen extends StatefulWidget {
  const Notificationscreen({super.key});

  @override
  State<Notificationscreen> createState() => _NotificationscreenState();
}

class _NotificationscreenState extends State<Notificationscreen> {
  bool hasNotifications = true;

  final List<Map<String, dynamic>> notifications = [
    {
      'title': 'Your form has been approved!',
      'message':
      'Great news! Your property listing has been approved.You can now proceed to manage or promote it.',
      'isRead': true,
      'date': DateTime.now().subtract(const Duration(days: 2)),
    },
    {
      'title': 'Submission Received!',
      'message': 'Form submitted! We\'re reviewing it now.',
      'isRead': true,
      'date': DateTime.now().subtract(const Duration(hours: 5)),
    },
  ];

  String _getTimeAgo(DateTime date) {
    final now = DateTime.now();
    final difference = now.difference(date);

    if (difference.inDays > 0) {
      return '${difference.inDays} days ago';
    } else if (difference.inHours > 0) {
      return '${difference.inHours} h ago';
    } else if (difference.inMinutes > 0) {
      return '${difference.inMinutes} m ago';
    } else {
      return 'Just now';
    }
  }

  Widget _buildNoNotificationsScreen(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(
            'assets/icons/notifica.png',
            width: screenWidth * 0.2,
            height: screenWidth * 0.2,
            color: Theme.of(context).hintColor,
          ),
          SizedBox(height: screenHeight * 0.02),
          Text(
            'No Notifications',
            style: TextStyle(
              fontSize: screenWidth * 0.05,
              color: Theme.of(context).primaryColor,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: screenHeight * 0.01),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.1),
            child: Text(
              'We\'ll let you know when there will be\nsomething to update you.',
              style: TextStyle(
                fontSize: screenWidth * 0.04,
                color: Theme.of(context).textTheme.bodySmall?.color ?? Theme.of(context).hintColor,
              ),
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(

      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        title: Text(
          'Notifications',
          style: TextStyle(
            fontSize: screenWidth * 0.045,
            fontWeight: FontWeight.bold,
            color: Colors.white
          ),
        ),
        backgroundColor: Color(0xFF742B88),
        foregroundColor: Colors.white,
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back,
            size: screenWidth * 0.06,
            color: Colors.white,
          ),
          onPressed: () => Navigator.pop(context),
        ),
        titleSpacing: 0,
      ),
      body: hasNotifications && notifications.isNotEmpty
          ? ListView.separated(
        padding: EdgeInsets.symmetric(vertical: screenHeight * 0.01),
        itemCount: notifications.length,
        separatorBuilder: (context, index) => Padding(
          padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.04),
          child: Divider(
            height: 1,
            thickness: 0.5,
            color: Theme.of(context).dividerColor,
          ),
        ),
        itemBuilder: (context, index) {
          final notification = notifications[index];
          return _buildNotificationItem(
            context,
            title: notification['title'],
            message: notification['message'],
            isRead: notification['isRead'],
            timeAgo: _getTimeAgo(notification['date']),
          );
        },
      )
          : _buildNoNotificationsScreen(context),
    );
  }

  Widget _buildNotificationItem(
      BuildContext context, {
        required String title,
        required String message,
        required bool isRead,
        required String timeAgo,
      }) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;


    final Color iconColor = isRead
        ? Theme.of(context).hintColor
        : Theme.of(context).primaryColor;

    final Color titleColor = Theme.of(context).primaryColor;

    final Color messageColor = isRead
        ? Theme.of(context).textTheme.bodySmall?.color ?? Theme.of(context).hintColor
        : Theme.of(context).textTheme.bodyMedium?.color ?? Colors.white;

    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: screenWidth * 0.03,
        vertical: screenHeight * 0.015,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.only(
              left: screenWidth * 0.02,
              right: screenWidth * 0.03,
              top: screenHeight * 0.005,
            ),
            child: Image.asset(
              isRead
                  ? 'assets/icons/notifi.png'
                  : 'assets/icons/notifi.png',
              width: screenWidth * 0.07,
              height: screenWidth * 0.07,
              color: iconColor,
            ),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    if (!isRead)
                      Padding(
                        padding: EdgeInsets.only(right: screenWidth * 0.02),
                        child: Icon(
                          Icons.circle,
                          color: Colors.blue,
                          size: screenWidth * 0.04,
                        ),
                      ),
                    Expanded(
                      child: Text(
                        title,
                        style: TextStyle(
                          fontSize: screenWidth * 0.038,
                          fontWeight: FontWeight.bold,
                          color: titleColor,
                        ),
                      ),
                    ),
                    Text(
                      timeAgo,
                      style: TextStyle(
                        fontSize: screenWidth * 0.032,

                        color: Theme.of(context).hintColor,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: screenHeight * 0.005),
                Text(
                  message,
                  style: TextStyle(
                    fontSize: screenWidth * 0.035,
                    color: messageColor,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}