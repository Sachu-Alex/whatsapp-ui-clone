import 'package:flutter/cupertino.dart';

// ─── Models ───────────────────────────────────────────────────────────────────

enum MessageStatus { sent, delivered, read }

enum CallType { voice, video }

enum CallDirection { incoming, outgoing, missed }

class ChatContact {
  final String id;
  final String name;
  final String avatarInitials;
  final Color avatarColor;
  final String lastMessage;
  final String time;
  final int unreadCount;
  final bool isMuted;
  final bool isOnline;
  final bool isGroup;

  const ChatContact({
    required this.id,
    required this.name,
    required this.avatarInitials,
    required this.avatarColor,
    required this.lastMessage,
    required this.time,
    this.unreadCount = 0,
    this.isMuted = false,
    this.isOnline = false,
    this.isGroup = false,
  });
}

class ChatMessage {
  final String id;
  final String text;
  final bool isSent;
  final String time;
  final MessageStatus status;

  const ChatMessage({
    required this.id,
    required this.text,
    required this.isSent,
    required this.time,
    this.status = MessageStatus.read,
  });
}

class StatusItem {
  final String name;
  final String avatarInitials;
  final Color avatarColor;
  final String time;
  final bool isViewed;
  final bool isMe;

  const StatusItem({
    required this.name,
    required this.avatarInitials,
    required this.avatarColor,
    required this.time,
    this.isViewed = false,
    this.isMe = false,
  });
}

class CallItem {
  final String name;
  final String avatarInitials;
  final Color avatarColor;
  final CallType type;
  final CallDirection direction;
  final String time;

  const CallItem({
    required this.name,
    required this.avatarInitials,
    required this.avatarColor,
    required this.type,
    required this.direction,
    required this.time,
  });
}

// ─── Dummy Data ───────────────────────────────────────────────────────────────

final List<ChatContact> dummyChats = const [
  ChatContact(
    id: '1',
    name: 'Mom',
    avatarInitials: 'M',
    avatarColor: Color(0xFFFF6B6B),
    lastMessage: 'Are you coming for dinner tonight?',
    time: '9:41 AM',
    unreadCount: 2,
    isOnline: true,
  ),
  ChatContact(
    id: '2',
    name: 'Alex Johnson',
    avatarInitials: 'AJ',
    avatarColor: Color(0xFF4ECDC4),
    lastMessage: 'Sounds good! See you then 👍',
    time: '9:15 AM',
    unreadCount: 0,
  ),
  ChatContact(
    id: '3',
    name: 'Work Team',
    avatarInitials: 'WT',
    avatarColor: Color(0xFF45B7D1),
    lastMessage: 'Ryan: The PR is ready for review',
    time: 'Yesterday',
    unreadCount: 7,
    isGroup: true,
  ),
  ChatContact(
    id: '4',
    name: 'Sarah Williams',
    avatarInitials: 'SW',
    avatarColor: Color(0xFF96CEB4),
    lastMessage: 'Photo',
    time: 'Yesterday',
    unreadCount: 0,
    isOnline: true,
  ),
  ChatContact(
    id: '5',
    name: 'David Chen',
    avatarInitials: 'DC',
    avatarColor: Color(0xFFDDA0DD),
    lastMessage: 'Let me check and get back to you',
    time: 'Yesterday',
    unreadCount: 0,
  ),
  ChatContact(
    id: '6',
    name: 'Family Group',
    avatarInitials: 'FG',
    avatarColor: Color(0xFFF7DC6F),
    lastMessage: 'Dad: Happy birthday! 🎂',
    time: 'Monday',
    unreadCount: 12,
    isGroup: true,
  ),
  ChatContact(
    id: '7',
    name: 'Jessica Martinez',
    avatarInitials: 'JM',
    avatarColor: Color(0xFFFF9999),
    lastMessage: 'Can we reschedule to 3pm?',
    time: 'Monday',
    unreadCount: 1,
    isMuted: true,
  ),
  ChatContact(
    id: '8',
    name: 'Mike Thompson',
    avatarInitials: 'MT',
    avatarColor: Color(0xFF82E0AA),
    lastMessage: 'Just sent you the document',
    time: 'Sunday',
    unreadCount: 0,
  ),
  ChatContact(
    id: '9',
    name: 'Design Team',
    avatarInitials: 'DT',
    avatarColor: Color(0xFFAED6F1),
    lastMessage: 'Lisa: New mockups are ready!',
    time: 'Sunday',
    unreadCount: 3,
    isGroup: true,
    isMuted: true,
  ),
  ChatContact(
    id: '10',
    name: 'Emily Rodriguez',
    avatarInitials: 'ER',
    avatarColor: Color(0xFFF0B27A),
    lastMessage: 'Thanks for the help yesterday',
    time: 'Sat',
    unreadCount: 0,
  ),
];

final Map<String, List<ChatMessage>> dummyMessages = {
  '1': const [
    ChatMessage(
      id: 'm1',
      text: 'Hi honey! How are you doing?',
      isSent: false,
      time: '9:30 AM',
    ),
    ChatMessage(
      id: 'm2',
      text: 'I\'m good Mom, just got out of a meeting.',
      isSent: true,
      time: '9:32 AM',
      status: MessageStatus.read,
    ),
    ChatMessage(
      id: 'm3',
      text: 'That\'s great! Are you eating well?',
      isSent: false,
      time: '9:33 AM',
    ),
    ChatMessage(
      id: 'm4',
      text: 'Yes, I cooked last night actually 😄',
      isSent: true,
      time: '9:35 AM',
      status: MessageStatus.read,
    ),
    ChatMessage(
      id: 'm5',
      text: 'Are you coming for dinner tonight?',
      isSent: false,
      time: '9:41 AM',
    ),
    ChatMessage(
      id: 'm6',
      text: 'I\'ll try! What are you making?',
      isSent: false,
      time: '9:41 AM',
    ),
  ],
  '2': const [
    ChatMessage(
      id: 'm1',
      text: 'Hey, are we still on for tomorrow?',
      isSent: true,
      time: '9:00 AM',
      status: MessageStatus.read,
    ),
    ChatMessage(
      id: 'm2',
      text: 'Yes for sure! Same place as last time?',
      isSent: false,
      time: '9:05 AM',
    ),
    ChatMessage(
      id: 'm3',
      text: 'Yeah works for me. 7pm?',
      isSent: true,
      time: '9:08 AM',
      status: MessageStatus.read,
    ),
    ChatMessage(
      id: 'm4',
      text: 'Sounds good! See you then 👍',
      isSent: false,
      time: '9:15 AM',
    ),
  ],
};

final List<StatusItem> dummyStatuses = const [
  StatusItem(
    name: 'My Status',
    avatarInitials: 'Me',
    avatarColor: Color(0xFF25D366),
    time: 'Tap to add status update',
    isMe: true,
  ),
  StatusItem(
    name: 'Mom',
    avatarInitials: 'M',
    avatarColor: Color(0xFFFF6B6B),
    time: '2 minutes ago',
  ),
  StatusItem(
    name: 'Alex Johnson',
    avatarInitials: 'AJ',
    avatarColor: Color(0xFF4ECDC4),
    time: '15 minutes ago',
  ),
  StatusItem(
    name: 'Sarah Williams',
    avatarInitials: 'SW',
    avatarColor: Color(0xFF96CEB4),
    time: '1 hour ago',
  ),
  StatusItem(
    name: 'David Chen',
    avatarInitials: 'DC',
    avatarColor: Color(0xFFDDA0DD),
    time: '3 hours ago',
    isViewed: true,
  ),
  StatusItem(
    name: 'Jessica Martinez',
    avatarInitials: 'JM',
    avatarColor: Color(0xFFFF9999),
    time: '5 hours ago',
    isViewed: true,
  ),
];

final List<CallItem> dummyCalls = const [
  CallItem(
    name: 'Mom',
    avatarInitials: 'M',
    avatarColor: Color(0xFFFF6B6B),
    type: CallType.voice,
    direction: CallDirection.incoming,
    time: 'Today, 9:30 AM',
  ),
  CallItem(
    name: 'Alex Johnson',
    avatarInitials: 'AJ',
    avatarColor: Color(0xFF4ECDC4),
    type: CallType.video,
    direction: CallDirection.outgoing,
    time: 'Today, 8:15 AM',
  ),
  CallItem(
    name: 'Sarah Williams',
    avatarInitials: 'SW',
    avatarColor: Color(0xFF96CEB4),
    type: CallType.voice,
    direction: CallDirection.missed,
    time: 'Yesterday, 7:45 PM',
  ),
  CallItem(
    name: 'David Chen',
    avatarInitials: 'DC',
    avatarColor: Color(0xFFDDA0DD),
    type: CallType.video,
    direction: CallDirection.incoming,
    time: 'Yesterday, 3:22 PM',
  ),
  CallItem(
    name: 'Mike Thompson',
    avatarInitials: 'MT',
    avatarColor: Color(0xFF82E0AA),
    type: CallType.voice,
    direction: CallDirection.outgoing,
    time: 'Monday, 11:00 AM',
  ),
  CallItem(
    name: 'Jessica Martinez',
    avatarInitials: 'JM',
    avatarColor: Color(0xFFFF9999),
    type: CallType.voice,
    direction: CallDirection.missed,
    time: 'Monday, 9:15 AM',
  ),
  CallItem(
    name: 'Emily Rodriguez',
    avatarInitials: 'ER',
    avatarColor: Color(0xFFF0B27A),
    type: CallType.video,
    direction: CallDirection.outgoing,
    time: 'Sunday, 4:30 PM',
  ),
];
