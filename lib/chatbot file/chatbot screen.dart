import 'package:flutter/material.dart';
import 'package:google_generative_ai/google_generative_ai.dart';

class Message {
  final String text;
  final bool isUser;

  Message(this.text, this.isUser);
}


class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final TextEditingController _controller = TextEditingController();
  final List<Message> _messages = [];
  bool _isLoading = false;


  static const String _apiKey = 'AIzaSyCczoRdaKOh_RXraa-lroYvg7ehQ3gqqPA';


  late final GenerativeModel _model;
  late final ChatSession _chat;

  @override
  void initState() {
    super.initState();

    _model = GenerativeModel(model: 'gemini-2.5-flash', apiKey: _apiKey);
    _chat = _model.startChat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }


  void _sendMessage() async {
    final userMessage = _controller.text.trim();
    _controller.clear();

    if (userMessage.isEmpty || _isLoading) return;


    setState(() {
      _messages.insert(0, Message(userMessage, true));
      _isLoading = true;
    });

    try {
      final response = await _chat.sendMessage(Content.text(userMessage));

      setState(() {
        _messages.insert(0, Message(response.text ?? 'Error: No response text', false));
      });
    } catch (e) {
      setState(() {
        _messages.insert(0, Message('API Error: $e', false));
      });
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Chatbot',style: TextStyle(fontSize: 18,color: Colors.white),),
        titleSpacing: 0,
        backgroundColor: Color(0xff742B88),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: Column(
        children: <Widget>[

          Expanded(
            child: ListView.builder(
              reverse: true,
              padding: const EdgeInsets.all(8.0),
              itemCount: _messages.length,
              itemBuilder: (_, index) => _buildMessageBubble(_messages[index]),
            ),
          ),

          if (_isLoading)
            const Padding(
              padding: EdgeInsets.all(8.0),
              child: LinearProgressIndicator(),
            ),
          const Divider(height: 1.0),

          _buildTextComposer(),
        ],
      ),
    );
  }


  Widget _buildMessageBubble(Message message) {
    return Align(
      alignment: message.isUser ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 4.0),
        padding: const EdgeInsets.all(10.0),
        decoration: BoxDecoration(
          color: message.isUser ? Colors.blueAccent : Colors.grey[300],
          borderRadius: BorderRadius.circular(15),

        ),
        child: Text(
          message.text,
          style: TextStyle(
            color: message.isUser ? Colors.white : Colors.black,
          ),
        ),
      ),
    );
  }

  Widget _buildTextComposer() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 8.0),
      child: Row(
        children: <Widget>[
          Expanded(
            child: TextField(
              controller: _controller,
              onSubmitted: (_) => _sendMessage(),
              decoration: const InputDecoration.collapsed(
                hintText: 'Send a message',
              ),
              enabled: !_isLoading,
            ),
          ),
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 4.0),
            child: IconButton(
              icon: const Icon(Icons.send),
              onPressed: _isLoading ? null : _sendMessage,
              color: Colors.blueAccent,
            ),
          ),
        ],
      ),
    );
  }
}