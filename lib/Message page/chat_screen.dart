import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import 'package:flutter_sound/flutter_sound.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';

class ChatDetailScreen extends StatefulWidget {
  const ChatDetailScreen({super.key});

  @override
  State<ChatDetailScreen> createState() => _ChatDetailScreenState();
}

class _ChatDetailScreenState extends State<ChatDetailScreen>
    with WidgetsBindingObserver {
  final TextEditingController _controller = TextEditingController();
  final ImagePicker _picker = ImagePicker();
  final ScrollController _scrollController = ScrollController();
  final FocusNode _focusNode = FocusNode();

  List<String> _selectedImagePaths = [];
  int _nextMessageId = 3;

  bool _chatOpened = false;
  bool _showChatSuggestions = false;

  bool _isPanelExpanded = false;
  String _currentOfferAmount = '5,500';
  String _activeTab = 'none';

  final FlutterSoundRecorder _recorder = FlutterSoundRecorder();
  final FlutterSoundPlayer _player = FlutterSoundPlayer();

  bool _isRecording = false;
  String? _recordingPath;
  Timer? _recordTimer;
  int _recordSeconds = 0;
  bool _isPlaying = false;
  String? _currentlyPlayingPath;
  StreamSubscription? _playerSubscription;
  int _playPosition = 0;
  int _playDuration = 0;
  double _dragStartX = 0;
  double _dragCurrentX = 0;
  bool _canCancel = false;
  bool isUserOnline = true;

  final List<Map<String, dynamic>> _messages = [
    {
      "id": 1,
      "text": "Hi guys, I’m excited about the trip!",
      "isMe": false,
      "time": "4:04 PM",
      "imagePath": null,
      "reaction": null,
      "audioPath": null,
      "audioDuration": 0,
      "isOffer": false,
      "offerAmount": null,
      "deliveryStatus": null,
    },
    {
      "id": 2,
      "text": "That’s a very nice place! You made a good decision",
      "isMe": true,
      "time": "4:04 PM",
      "imagePath": null,
      "reaction": null,
      "audioPath": null,
      "audioDuration": 0,
      "isOffer": false,
      "offerAmount": null,
      "deliveryStatus": 'read',
    },
  ];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _initAudio();
    _focusNode.addListener(_onFocusChanged);
  }

  Future<void> _initAudio() async {
    final status = await Permission.microphone.request();
    if (!status.isGranted) {
      return;
    }

    await _recorder.openRecorder();
    await _player.openPlayer();
  }

  void _onFocusChanged() {
    if (_focusNode.hasFocus) {
      setState(() {
        _showChatSuggestions = false;
      });
      Future.delayed(const Duration(milliseconds: 200), _scrollToBottom);
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _controller.dispose();
    _scrollController.dispose();
    _focusNode.removeListener(_onFocusChanged);
    _focusNode.dispose();
    _recorder.closeRecorder();
    _player.closePlayer();
    _recordTimer?.cancel();
    _playerSubscription?.cancel();
    super.dispose();
  }

  @override
  void didChangeMetrics() {
    super.didChangeMetrics();
    if (mounted) {
      final bottomInset = MediaQuery.of(context).viewInsets.bottom;
      if (bottomInset > 0) {
        setState(() {
          _showChatSuggestions = false;
        });
      }
    }
  }

  String _formatTime12(DateTime dt) {
    final hour = dt.hour % 12;
    final displayHour = hour == 0 ? 12 : hour;
    final minute = dt.minute.toString().padLeft(2, '0');
    final period = dt.hour >= 12 ? 'PM' : 'AM';
    return '$displayHour:$minute $period';
  }

  String _formatDuration(int secs) {
    final m = secs ~/ 60;
    final s = secs % 60;
    return '${m.toString().padLeft(2, '0')}:${s.toString().padLeft(2, '0')}';
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeOut,
        );
      }
    });
  }

  void _viewImageFullScreen(BuildContext ctx, String path) {
    Navigator.of(ctx).push(
      MaterialPageRoute(
        builder: (_) => Scaffold(
          backgroundColor: Colors.black,
          appBar: AppBar(
            backgroundColor: Colors.black,
            iconTheme: const IconThemeData(color: Colors.white),
            titleSpacing: 0,
          ),
          body: Center(child: Image.file(File(path))),
        ),
      ),
    );
  }

  Future<void> _pickMultipleImagesAndSetForSending() async {
    final List<XFile>? images = await _picker.pickMultiImage();
    if (images != null && images.isNotEmpty && mounted) {
      setState(() {
        _selectedImagePaths = images.map((e) => e.path).toList();
        _controller.clear();
        Future.delayed(const Duration(milliseconds: 100), _scrollToBottom);
      });
    }
  }

  void _sendMessageOrVoice() {
    if (_isRecording) {
      _stopRecordingAndSend();
    } else {
      final trimmed = _controller.text.trim();
      if (trimmed.isEmpty && _selectedImagePaths.isEmpty) return;

      final now = DateTime.now();

      if (_selectedImagePaths.isNotEmpty && mounted) {
        setState(() {
          for (final path in _selectedImagePaths) {
            _messages.add({
              "id": _nextMessageId++,
              "text": null,
              "isMe": true,
              "time": _formatTime12(now),
              "imagePath": path,
              "reaction": null,
              "audioPath": null,
              "audioDuration": 0,
              "isOffer": false,
              "offerAmount": null,
              "deliveryStatus": 'sent',
            });
          }
          _selectedImagePaths.clear();
        });
      } else if (mounted) {
        setState(() {
          _messages.add({
            "id": _nextMessageId++,
            "text": trimmed,
            "isMe": true,
            "time": _formatTime12(now),
            "imagePath": null,
            "reaction": null,
            "audioPath": null,
            "audioDuration": 0,
            "isOffer": false,
            "offerAmount": null,
            "deliveryStatus": 'sent',
          });
        });
      }

      _controller.clear();
      _focusNode.unfocus();
      _scrollToBottom();
      _simulateDeliveryStatus(_nextMessageId - 1);
    }
  }

  void _simulateDeliveryStatus(int messageId) {
    final index = _messages.indexWhere((m) => m['id'] == messageId);
    if (index == -1) return;

    Future.delayed(const Duration(seconds: 1), () {
      if (mounted && _messages[index]['deliveryStatus'] == 'sent') {
        setState(() => _messages[index]['deliveryStatus'] = 'delivered');
      }
    });

    Future.delayed(const Duration(seconds: 2), () {
      if (mounted &&
          _messages[index]['deliveryStatus'] == 'delivered' &&
          isUserOnline) {
        setState(() => _messages[index]['deliveryStatus'] = 'read');
      }
    });
  }

  Future<void> _stopRecordingAndSend() async {
    await _recorder.stopRecorder();
    _recordTimer?.cancel();

    if (_recordingPath != null &&
        File(_recordingPath!).existsSync() &&
        mounted) {
      final now = DateTime.now();
      final duration = _formatDuration(_recordSeconds);

      setState(() {
        _messages.add({
          "id": _nextMessageId++,
          "text": "Voice message ($duration)",
          "isMe": true,
          "time": _formatTime12(now),
          "imagePath": null,
          "reaction": null,
          "audioPath": _recordingPath,
          "audioDuration": _recordSeconds,
          "isOffer": false,
          "offerAmount": null,
          "deliveryStatus": 'sent',
        });
        _selectedImagePaths.clear();
        _controller.clear();
      });
      _scrollToBottom();
      _simulateDeliveryStatus(_nextMessageId - 1);
    }

    _resetRecordingState();
  }

  Future<void> _startRecording() async {
    final dir = await getTemporaryDirectory();
    _recordingPath =
        '${dir.path}/voice_${DateTime.now().millisecondsSinceEpoch}.aac';

    await _recorder.startRecorder(toFile: _recordingPath, codec: Codec.aacMP4);

    _recordTimer?.cancel();
    _recordSeconds = 0;
    _recordTimer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (mounted) setState(() => _recordSeconds = t.tick);
    });

    setState(() => _isRecording = true);
  }

  void _cancelRecording() {
    if (_isRecording) {
      _recorder.stopRecorder();
      _recordTimer?.cancel();
      if (_recordingPath != null) {
        try {
          File(_recordingPath!).deleteSync();
        } catch (_) {}
      }
      _resetRecordingState();
    }
  }

  void _resetRecordingState() {
    if (mounted) {
      setState(() {
        _isRecording = false;
        _recordSeconds = 0;
        _recordingPath = null;
        _canCancel = false;
      });
    }
  }

  Future<void> _togglePlayback(String path, int totalSecs) async {
    if (_currentlyPlayingPath == path && _isPlaying) {
      await _player.pausePlayer();
      if (mounted) setState(() => _isPlaying = false);
    } else if (_currentlyPlayingPath == path && !_isPlaying) {
      await _player.resumePlayer();
      if (mounted) setState(() => _isPlaying = true);
    } else {
      await _player.startPlayer(
        fromURI: path,
        codec: Codec.aacADTS,
        whenFinished: () {
          if (mounted) {
            setState(() {
              _isPlaying = false;
              _playPosition = 0;
              _currentlyPlayingPath = null;
            });
          }
        },
      );

      _playerSubscription?.cancel();
      _playerSubscription = _player.onProgress?.listen((e) {
        if (mounted) {
          setState(() {
            _playPosition = e.position.inSeconds;
            _playDuration = e.duration.inSeconds;
          });
        }
      });

      if (mounted) {
        setState(() {
          _isPlaying = true;
          _currentlyPlayingPath = path;
          _playDuration = totalSecs;
        });
      }
    }
  }

  void _addReaction(int index, String emoji) {
    if (mounted) {
      setState(() {
        if (_messages[index]["reaction"] == emoji) {
          _messages[index]["reaction"] = null;
        } else {
          _messages[index]["reaction"] = emoji;
        }
      });
    }
  }

  void _showLongPressOptions(BuildContext context, int index) {
    final textColor =
        Theme.of(context).textTheme.bodyLarge?.color ?? Colors.black;
    showModalBottomSheet(
      context: context,
      builder: (_) => Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: ['👍', '❤', '😂', '😁', '😭', '😡']
                  .map(
                    (e) => IconButton(
                      icon: Text(e, style: const TextStyle(fontSize: 24)),
                      onPressed: () {
                        _addReaction(index, e);
                        Navigator.pop(context);
                      },
                    ),
                  )
                  .toList(),
            ),
          ),
          const Divider(),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _optionBtn(Icons.forward, 'Forward', textColor, () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Forwarding #${index + 1}')),
                  );
                  Navigator.pop(context);
                }),
                _optionBtn(Icons.copy, 'Copy', textColor, () {
                  final msg = _messages[index];
                  if (msg['text'] != null && msg['audioPath'] == null) {
                    ScaffoldMessenger.of(
                      context,
                    ).showSnackBar(const SnackBar(content: Text('Copied')));
                  }
                  Navigator.pop(context);
                }),
                _optionBtn(Icons.bookmark, 'Save', textColor, () {
                  ScaffoldMessenger.of(
                    context,
                  ).showSnackBar(const SnackBar(content: Text('Saved')));
                  Navigator.pop(context);
                }),
              ],
            ),
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.delete, color: Colors.red),
            title: const Text('Delete', style: TextStyle(color: Colors.red)),
            onTap: () {
              if (mounted) setState(() => _messages.removeAt(index));
              Navigator.pop(context);
            },
          ),
        ],
      ),
    );
  }

  Widget _optionBtn(IconData icon, String label, Color txt, VoidCallback tap) {
    return InkWell(
      onTap: tap,
      child: Column(
        children: [
          Icon(icon, color: txt.withOpacity(.9)),
          const SizedBox(height: 4),
          Text(
            label,
            style: GoogleFonts.lato(fontSize: 12, color: txt.withOpacity(.9)),
          ),
        ],
      ),
    );
  }

  Widget _buildOfferMessageBubble(Map<String, dynamic> msg, double width) {
    final primary = Theme.of(context).primaryColor;
    final txtClr = Theme.of(context).textTheme.bodyLarge?.color ?? Colors.black;
    final String amount = msg["offerAmount"] ?? "N/A";
    final String? text = msg["text"];
    final String time = msg["time"];

    return AnimatedOpacity(
      opacity: 1.0,
      duration: const Duration(milliseconds: 300),
      child: Padding(
        padding: const EdgeInsets.only(bottom: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Flexible(
                  child: Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: primary.withOpacity(0.95),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: primary, width: 2),
                      boxShadow: [
                        BoxShadow(
                          color: primary.withOpacity(0.25),
                          blurRadius: 4,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '🎉 New Offer Sent',
                          style: GoogleFonts.lato(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        const Divider(color: Colors.white70, height: 10),
                        Text(
                          '₹ $amount',
                          style: GoogleFonts.lato(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        if (text != null && text.isNotEmpty) ...[
                          const SizedBox(height: 8),
                          Text(
                            text,
                            style: GoogleFonts.lato(
                              fontSize: 14,
                              color: Colors.white70,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 6),
                const CircleAvatar(
                  radius: 16,
                  backgroundImage: AssetImage("assets/home image.png"),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.only(top: 4, right: 44),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    time,
                    style: GoogleFonts.lato(
                      fontSize: 11,
                      color: txtClr.withOpacity(.6),
                    ),
                  ),
                  const SizedBox(width: 4),
                  _buildTicks(msg['deliveryStatus']),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTicks(String? status) {
    if (status == null) return const SizedBox.shrink();

    IconData icon;
    Color color;
    switch (status) {
      case 'sent':
        icon = Icons.check;
        color = Colors.grey;
        break;
      case 'delivered':
        icon = Icons.done_all;
        color = Colors.grey;
        break;
      case 'read':
        icon = Icons.done_all;
        color = Colors.blue;
        break;
      default:
        return const SizedBox.shrink();
    }

    return Padding(
      padding: const EdgeInsets.only(left: 4),
      child: Icon(icon, size: 16, color: color),
    );
  }

  Widget _buildMessage(
    Map<String, dynamic> msg,
    int idx,
    double width,
    double height,
  ) {
    final bool isOffer = msg["isOffer"] ?? false;
    if (isOffer) {
      return _buildOfferMessageBubble(msg, width);
    }

    final bool isMe = msg["isMe"];
    final String? imgPath = msg["imagePath"];
    final String? txt = msg["text"];
    final String? reaction = msg["reaction"];
    final String? audioPath = msg["audioPath"];
    final int audioDur = (msg["audioDuration"] ?? 0) as int;
    final String? deliveryStatus = msg["deliveryStatus"];

    final bool isAud = audioPath != null;
    final bool isImg = imgPath != null && !isAud;

    final theme = Theme.of(context);
    final primary = theme.primaryColor;
    final txtClr = theme.textTheme.bodyLarge?.color ?? Colors.black;
    final dark = theme.brightness == Brightness.dark;

    // Purple-tinted grey for received bubble:
    final Color receivedBubbleColor = dark
        ? const Color(0xFF4B3A52)
        : const Color(0xFFF2EAF6);
    final Color partnerClr = isMe ? primary : receivedBubbleColor;

    Widget content;
    if (isImg) {
      content = GestureDetector(
        onTap: () => _viewImageFullScreen(context, imgPath!),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: Image.file(
            File(imgPath!),
            width: width * 0.6,
            height: height * 0.18,
            fit: BoxFit.cover,
          ),
        ),
      );
    } else if (isAud) {
      final playing = _currentlyPlayingPath == audioPath && _isPlaying;
      final pos = _currentlyPlayingPath == audioPath ? _playPosition : 0;
      final dur = audioDur > 0 ? audioDur : 1;

      content = GestureDetector(
        onTap: () => _togglePlayback(audioPath!, audioDur),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              playing ? Icons.pause_circle_filled : Icons.play_circle_fill,
              color: isMe ? Colors.white : primary,
              size: 28,
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    height: 4,
                    decoration: BoxDecoration(
                      color: isMe ? Colors.white70 : Colors.grey.shade400,
                      borderRadius: BorderRadius.circular(2),
                    ),
                    child: Stack(
                      children: [
                        FractionallySizedBox(
                          widthFactor: pos / dur,
                          child: Container(color: primary),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        _formatDuration(pos),
                        style: GoogleFonts.lato(
                          fontSize: 11,
                          color: isMe ? Colors.white70 : txtClr,
                        ),
                      ),
                      Text(
                        txt ?? 'Voice Message',
                        style: GoogleFonts.lato(
                          fontSize: 12,
                          color: isMe ? Colors.white70 : txtClr,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      );
    } else {
      content = Text(
        txt ?? '',
        style: GoogleFonts.lato(
          fontSize: 14,
          color: isMe ? Colors.white : txtClr,
        ),
      );
    }

    final bubble = GestureDetector(
      onLongPress: () => _showLongPressOptions(context, idx),
      child: Padding(
        padding: const EdgeInsets.only(bottom: 12),
        child: Column(
          crossAxisAlignment: isMe
              ? CrossAxisAlignment.end
              : CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: isMe
                  ? MainAxisAlignment.end
                  : MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                if (!isMe) ...[
                  const CircleAvatar(
                    radius: 16,
                    backgroundImage: AssetImage("assets/home.jpg"),
                  ),
                  const SizedBox(width: 6),
                ],
                Flexible(
                  child: Container(
                    padding: (isImg || isAud)
                        ? const EdgeInsets.all(8)
                        : const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: isMe ? primary : partnerClr,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [content],
                    ),
                  ),
                ),
                if (isMe) ...[
                  const SizedBox(width: 6),
                  const CircleAvatar(
                    radius: 16,
                    backgroundImage: AssetImage("assets/home image.png"),
                  ),
                ],
              ],
            ),
            Padding(
              padding: EdgeInsets.only(
                top: 4,
                left: isMe ? 0 : 44,
                right: isMe ? 44 : 0,
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    msg['time'],
                    style: GoogleFonts.lato(
                      fontSize: 11,
                      color: txtClr.withOpacity(.6),
                    ),
                  ),
                  if (isMe) ...[
                    const SizedBox(width: 4),
                    _buildTicks(deliveryStatus),
                  ],
                ],
              ),
            ),
            if (reaction != null)
              Padding(
                padding: EdgeInsets.only(
                  top: 4,
                  left: isMe ? 0 : 44,
                  right: isMe ? 44 : 0,
                ),
                child: Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: Theme.of(context).cardColor,
                    borderRadius: BorderRadius.circular(10),
                    boxShadow: [
                      BoxShadow(
                        color: Theme.of(
                          context,
                        ).shadowColor.withOpacity(dark ? .8 : .5),
                        blurRadius: 2,
                        spreadRadius: 1,
                      ),
                    ],
                  ),
                  child: Text(reaction, style: const TextStyle(fontSize: 14)),
                ),
              ),
          ],
        ),
      ),
    );

    return bubble;
  }

  Widget _recordingPanel() {
    if (!_isRecording) return const SizedBox.shrink();

    return Container(
      margin: const EdgeInsets.only(bottom: 6),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.black87,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          if (_canCancel)
            const Icon(Icons.keyboard_arrow_left, color: Colors.red, size: 24),
          Text(
            _formatDuration(_recordSeconds),
            style: const TextStyle(color: Colors.white, fontSize: 15),
          ),
          const SizedBox(width: 8),
          const Icon(Icons.mic, color: Colors.red, size: 20),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              _canCancel ? 'Release to cancel' : 'Slide left to cancel',
              style: const TextStyle(color: Colors.white70, fontSize: 13),
              textAlign: TextAlign.center,
            ),
          ),
          IconButton(
            icon: const Icon(Icons.delete, color: Colors.white70, size: 22),
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(),
            onPressed: _cancelRecording,
          ),
        ],
      ),
    );
  }

  void _showOfferPanel() {
    if (mounted) setState(() => _isPanelExpanded = true);
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return AnimatedPadding(
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeOut,
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
          ),
          child: DraggableScrollableSheet(
            initialChildSize: 0.40,
            maxChildSize: 0.85,
            minChildSize: 0.30,
            expand: false,
            builder: (_, controller) {
              return Container(
                clipBehavior: Clip.hardEdge,
                decoration: BoxDecoration(
                  color: Theme.of(context).cardColor,
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(20),
                  ),
                ),
                child: SingleChildScrollView(
                  controller: controller,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const SizedBox(height: 8),
                      Container(
                        width: 45,
                        height: 4,
                        decoration: BoxDecoration(
                          color: Theme.of(context).dividerColor,
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                      const SizedBox(height: 8),
                      _buildModalPanelHeaderForOffer(),
                      _buildOfferPanelContent(),
                    ],
                  ),
                ),
              );
            },
          ),
        );
      },
    ).then((_) {
      if (mounted) setState(() => _isPanelExpanded = false);
    });
  }

  Widget _buildModalPanelHeaderForOffer() {
    final primary = Theme.of(context).primaryColor;
    return Container(
      height: 50,
      decoration: BoxDecoration(
        color: primary,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: Center(
        child: Text(
          'MAKE OFFER',
          style: GoogleFonts.lato(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
      ),
    );
  }

  Widget _buildOfferPanelContent() {
    final primary = Theme.of(context).primaryColor;
    final offerAmounts = ['5,500', '5,200', '4,800', '4,600', '4,200'];

    final amountController = TextEditingController(
      text: '₹ $_currentOfferAmount',
    );

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Quick amount buttons
          SizedBox(
            height: 40,
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: offerAmounts.map((amount) {
                  final isSelected = _currentOfferAmount == amount;
                  return GestureDetector(
                    onTap: () {
                      setState(() => _currentOfferAmount = amount);
                      amountController.text = '₹ $amount';
                      amountController.selection = TextSelection.fromPosition(
                        TextPosition(offset: amountController.text.length),
                      );
                    },
                    child: Container(
                      margin: const EdgeInsets.only(right: 8),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? primary.withOpacity(0.1)
                            : Theme.of(context).cardColor,
                        border: Border.all(
                          color: isSelected
                              ? primary
                              : const Color.fromARGB(255, 88, 86, 86),
                          width: isSelected ? 2 : 1,
                        ),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        '₹ $amount',
                        style: GoogleFonts.lato(
                          fontSize: 14,
                          color: primary,
                          fontWeight: isSelected
                              ? FontWeight.bold
                              : FontWeight.normal,
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
          ),
          const SizedBox(height: 12),

          // Amount input field
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: Theme.of(context).dividerColor.withOpacity(0.03),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: Colors.grey.shade300),
            ),
            child: TextField(
              controller: amountController,
              scrollPadding: const EdgeInsets.only(bottom: 120),
              style: GoogleFonts.lato(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: primary,
              ),
              keyboardType: TextInputType.numberWithOptions(decimal: true),
              decoration: InputDecoration(
                hintText: '₹ Enter amount',
                hintStyle: GoogleFonts.lato(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.grey.shade500,
                ),
                border: InputBorder.none,
                isDense: true,
                contentPadding: EdgeInsets.zero,
              ),
              onChanged: (value) {
                final cleanValue = value.replaceAll('₹', '').trim();
                if (cleanValue.isNotEmpty) {
                  setState(() => _currentOfferAmount = cleanValue);
                }
              },
            ),
          ),
          const SizedBox(height: 20),

          // Centered SEND button (removed the text field row)
          Center(
            child: GestureDetector(
              onTap: () {
                final editedAmount = amountController.text
                    .replaceAll('₹', '')
                    .trim();
                final finalAmount = editedAmount.isNotEmpty
                    ? editedAmount
                    : _currentOfferAmount;
                final now = DateTime.now();

                setState(() {
                  _messages.add({
                    "id": _nextMessageId++,
                    "text":
                        "Made an offer of ₹$finalAmount", // You can customize this message
                    "isMe": true,
                    "time": _formatTime12(now),
                    "imagePath": null,
                    "reaction": null,
                    "audioPath": null,
                    "audioDuration": 0,
                    "isOffer": true,
                    "offerAmount": finalAmount,
                    "deliveryStatus": 'sent',
                  });
                });

                Navigator.pop(context);
                _scrollToBottom();
                _simulateDeliveryStatus(_nextMessageId - 1);
              },
              child: Container(
                width: 180, // Increased width
                height: 60, // Increased height
                decoration: BoxDecoration(
                  color: primary,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: primary.withOpacity(0.3),
                      blurRadius: 8,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                alignment: Alignment.center,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.send, color: Colors.white, size: 20),
                    const SizedBox(width: 8),
                    Text(
                      'SEND OFFER',
                      style: GoogleFonts.lato(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 16, // Increased font size
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 10),

          // Optional: Add a note field if you want
          // TextField(
          //   decoration: InputDecoration(
          //     hintText: 'Add a note (optional)',
          //     border: OutlineInputBorder(
          //       borderRadius: BorderRadius.circular(8),
          //     ),
          //   ),
          //   maxLines: 2,
          // ),
        ],
      ),
    );
  }

  Widget _buildChatSuggestions(double width) {
    final suggestions = [
      'Is it available?',
      "What's your location?",
      'Make an offer',
      'Are you there?',
      'Please reply',
      'When did you buy this?',
    ];

    final theme = Theme.of(context);

    return AnimatedContainer(
      duration: const Duration(milliseconds: 180),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      color: theme.scaffoldBackgroundColor,
      child: Wrap(
        spacing: 10,
        runSpacing: 10,
        children: suggestions.map((s) {
          return GestureDetector(
            onTap: () {
              _controller.text = s;
              _sendMessageOrVoice();
            },
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              decoration: BoxDecoration(
                color: theme.cardColor,
                borderRadius: BorderRadius.circular(8),
                boxShadow: [
                  BoxShadow(
                    color: theme.shadowColor.withOpacity(0.05),
                    blurRadius: 4,
                    offset: const Offset(0, 2),
                  ),
                ],
                border: Border.all(color: Colors.grey.shade300),
              ),
              child: Text(s, style: GoogleFonts.lato(fontSize: 14)),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildRecordingIndicator() {
    if (!_isRecording) return const SizedBox.shrink();
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      color: Colors.black87,
      child: Row(
        children: [
          Text(
            _formatDuration(_recordSeconds),
            style: const TextStyle(color: Colors.white),
          ),
          const SizedBox(width: 8),
          const Icon(Icons.mic, color: Colors.red),
          const Spacer(),
          IconButton(
            icon: const Icon(Icons.delete, color: Colors.white70),
            onPressed: _cancelRecording,
          ),
        ],
      ),
    );
  }

  Widget _buildCollapsedFooter(double height) {
    final primary = Theme.of(context).primaryColor;
    final keyboardOpen = MediaQuery.of(context).viewInsets.bottom > 0;
    final footerHeight = height * 0.085;

    return Container(
      height: footerHeight,
      decoration: BoxDecoration(color: primary),
      child: Column(
        children: [
          const Icon(Icons.keyboard_arrow_up, color: Colors.white, size: 20),
          Expanded(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Expanded(
                  child: InkWell(
                    onTap: () {
                      final keyboard =
                          MediaQuery.of(context).viewInsets.bottom > 0;
                      if (keyboard) {
                        _focusNode.requestFocus();
                        return;
                      }

                      setState(() {
                        _chatOpened = !_chatOpened;
                        if (_chatOpened) {
                          _showChatSuggestions = true;
                        } else {
                          _showChatSuggestions = false;
                          _focusNode.unfocus();
                        }
                      });
                    },
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'CHAT',
                          style: GoogleFonts.lato(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Container(
                          height: 3,
                          width: 50,
                          color: _chatOpened
                              ? Colors.white
                              : Colors.transparent,
                        ),
                      ],
                    ),
                  ),
                ),
                Expanded(
                  child: InkWell(
                    onTap: () {
                      setState(() => _activeTab = 'offer');
                      _showOfferPanel();
                    },
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'MAKE OFFER',
                          style: GoogleFonts.lato(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Container(
                          height: 3,
                          width: 80,
                          color: _activeTab == 'offer'
                              ? Colors.white
                              : Colors.transparent,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;
    final theme = Theme.of(context);
    final primary = theme.primaryColor;
    final scaffoldBg = theme.scaffoldBackgroundColor;
    final keyboardOpen = MediaQuery.of(context).viewInsets.bottom > 0;
    final suggestionHeight =
        _chatOpened && _showChatSuggestions && !keyboardOpen ? 120.0 : 0.0;
    final inputBarHeight = _chatOpened ? 64.0 : 0.0;
    final footerHeight = height * 0.085;
    final listBottomPadding =
        (keyboardOpen ? MediaQuery.of(context).viewInsets.bottom : 0) +
        suggestionHeight +
        inputBarHeight +
        footerHeight +
        12.0;

    return Scaffold(
      resizeToAvoidBottomInset: true,
      backgroundColor: scaffoldBg,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        backgroundColor: primary, // Option A: primary background
        title: Row(
          children: [
            const CircleAvatar(backgroundImage: AssetImage("assets/home.jpg")),
            const SizedBox(width: 10),
            Text(
              "Luxury Family Home",
              style: GoogleFonts.lato(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: Colors.white,
              ),
            ), // white always
          ],
        ),
        actions: const [
          Icon(Icons.more_vert, color: Colors.white),
          SizedBox(width: 8),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: NotificationListener<SizeChangedLayoutNotification>(
                onNotification: (_) {
                  Future.delayed(
                    const Duration(milliseconds: 200),
                    _scrollToBottom,
                  );
                  return true;
                },
                child: ListView.builder(
                  controller: _scrollController,
                  padding: EdgeInsets.only(
                    left: 12,
                    right: 12,
                    top: 12,
                    bottom: listBottomPadding,
                  ),
                  itemCount: _messages.length,
                  itemBuilder: (_, i) =>
                      _buildMessage(_messages[i], i, width, height),
                ),
              ),
            ),

            if (_chatOpened && _showChatSuggestions && !keyboardOpen)
              _buildChatSuggestions(width),

            if (_chatOpened && _selectedImagePaths.isNotEmpty)
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 8,
                ),
                color: theme.scaffoldBackgroundColor,
                child: SizedBox(
                  height: 70,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: _selectedImagePaths.length,
                    separatorBuilder: (_, __) => const SizedBox(width: 8),
                    itemBuilder: (_, idx) {
                      final p = _selectedImagePaths[idx];
                      return Stack(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(8),
                            child: Image.file(
                              File(p),
                              width: 90,
                              height: 70,
                              fit: BoxFit.cover,
                            ),
                          ),
                          Positioned(
                            top: 4,
                            right: 4,
                            child: GestureDetector(
                              onTap: () => setState(() {
                                _selectedImagePaths.removeAt(idx);
                              }),
                              child: Container(
                                decoration: BoxDecoration(
                                  color: Colors.black54,
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                padding: const EdgeInsets.all(4),
                                child: const Icon(
                                  Icons.close,
                                  color: Colors.white,
                                  size: 14,
                                ),
                              ),
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                ),
              ),

            _buildRecordingIndicator(),

            if (_chatOpened)
              Container(
                color: theme.cardColor,
                padding: EdgeInsets.only(
                  left: 12,
                  right: 12,
                  top: 8,
                  bottom: keyboardOpen ? 8 : 12,
                ),
                child: Row(
                  children: [
                    // Find this section in your build method (around line ~835):
                    Expanded(
                      child: Container(
                        constraints: const BoxConstraints(minHeight: 44),
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        decoration: BoxDecoration(
                          color: Colors.white, // keeps card color
                          borderRadius: BorderRadius.circular(28),
                          border: Border.all(color: Colors.grey.shade300),
                        ),
                        child: Row(
                          children: [
                            // REMOVE or COMMENT OUT this IconButton
                            // IconButton(icon: Icon(Icons.edit, size: 20, color: theme.iconTheme.color), onPressed: () {}),
                            Expanded(
                              child: TextField(
                                focusNode: _focusNode,
                                controller: _controller,
                                style: GoogleFonts.lato(
                                  fontSize: 15,
                                  color: theme.textTheme.bodyLarge?.color,
                                ),
                                decoration: InputDecoration(
                                  hintText: 'Type here',
                                  hintStyle: GoogleFonts.lato(
                                    color: Colors.grey.shade600,
                                  ),

                                  // ❌ REMOVE ALL BORDERS PERMANENTLY
                                  border: InputBorder.none,
                                  enabledBorder: InputBorder.none,
                                  focusedBorder: InputBorder.none,
                                  disabledBorder: InputBorder.none,
                                  errorBorder: InputBorder.none,
                                  focusedErrorBorder: InputBorder.none,

                                  isDense: true,
                                  contentPadding: const EdgeInsets.symmetric(
                                    vertical: 10,
                                  ),
                                ),

                                onTap: () {
                                  setState(() {
                                    _showChatSuggestions = false;
                                  });
                                },
                                onSubmitted: (_) => _sendMessageOrVoice(),
                              ),
                            ),
                            IconButton(
                              icon: Icon(
                                Icons.attach_file,
                                color: theme.iconTheme.color,
                              ),
                              onPressed: _pickMultipleImagesAndSetForSending,
                            ),

                            // FIXED Voice Recording Button
                            GestureDetector(
                              onTap: () async {
                                if (_isRecording) return;
                                await _startRecording();
                                _dragStartX = 0;
                              },
                              onLongPressMoveUpdate: (details) {
                                if (!_isRecording) return;
                                _dragCurrentX = details.globalPosition.dx;
                                final diff = _dragCurrentX - _dragStartX;
                                setState(() => _canCancel = diff < -50);
                              },
                              onLongPressEnd: (details) async {
                                if (!_isRecording) return;
                                final diff = _dragCurrentX - _dragStartX;
                                if (diff < -80) {
                                  _cancelRecording();
                                } else {
                                  await _stopRecordingAndSend();
                                }
                              },
                              onLongPressCancel: _cancelRecording,
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 6,
                                ),
                                child: Icon(
                                  _isRecording ? Icons.mic : Icons.mic_none,
                                  color: _isRecording
                                      ? Colors.red
                                      : Theme.of(context).iconTheme.color,
                                  size: 28,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    GestureDetector(
                      onTap: _sendMessageOrVoice,
                      child: CircleAvatar(
                        backgroundColor: primary,
                        radius: 22,
                        child: const Icon(Icons.send, color: Colors.white),
                      ),
                    ),
                  ],
                ),
              ),

            _buildCollapsedFooter(height),
          ],
        ),
      ),
    );
  }
}
