import 'package:flutter/cupertino.dart';
import '../data/dummy_data.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import '../widgets/chat_tile.dart';
import 'chat_screen.dart';
import 'status_screen.dart';
import 'calls_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentTab = 0;

  @override
  Widget build(BuildContext context) {
    return CupertinoTabScaffold(
      tabBar: CupertinoTabBar(
        currentIndex: _currentTab,
        onTap: (index) => setState(() => _currentTab = index),
        activeColor: AppColors.whatsappGreen,
        inactiveColor: AppColors.iosSecondaryLabel,
        backgroundColor: AppColors.navBarBackground,
        border: const Border(
          top: BorderSide(color: AppColors.iosSeparator, width: 0.4),
        ),
        items: const [
          BottomNavigationBarItem(
            icon: Icon(CupertinoIcons.chat_bubble_2_fill),
            label: 'Chats',
          ),
          BottomNavigationBarItem(
            icon: Icon(CupertinoIcons.circle_fill),
            label: 'Status',
          ),
          BottomNavigationBarItem(
            icon: Icon(CupertinoIcons.person_3_fill),
            label: 'Communities',
          ),
          BottomNavigationBarItem(
            icon: Icon(CupertinoIcons.phone_fill),
            label: 'Calls',
          ),
          BottomNavigationBarItem(
            icon: Icon(CupertinoIcons.settings_solid),
            label: 'Settings',
          ),
        ],
      ),
      tabBuilder: (context, index) {
        switch (index) {
          case 0:
            return CupertinoTabView(
              builder: (_) => const _ChatsTab(),
            );
          case 1:
            return CupertinoTabView(
              builder: (_) => const StatusScreen(),
            );
          case 2:
            return CupertinoTabView(
              builder: (_) => const _CommunitiesTab(),
            );
          case 3:
            return CupertinoTabView(
              builder: (_) => const CallsScreen(),
            );
          case 4:
            return CupertinoTabView(
              builder: (_) => const _SettingsTab(),
            );
          default:
            return CupertinoTabView(
              builder: (_) => const _ChatsTab(),
            );
        }
      },
    );
  }
}

// ─── Chats Tab ─────────────────────────────────────────────────────────────

class _ChatsTab extends StatefulWidget {
  const _ChatsTab();

  @override
  State<_ChatsTab> createState() => _ChatsTabState();
}

class _ChatsTabState extends State<_ChatsTab> {
  final TextEditingController _searchController = TextEditingController();
  String _query = '';

  List<ChatContact> get _filtered {
    if (_query.isEmpty) return dummyChats;
    final q = _query.toLowerCase();
    return dummyChats
        .where((c) =>
            c.name.toLowerCase().contains(q) ||
            c.lastMessage.toLowerCase().contains(q))
        .toList();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      backgroundColor: AppColors.iosBackground,
      navigationBar: CupertinoNavigationBar(
        backgroundColor: AppColors.navBarBackground,
        border: const Border(
          bottom: BorderSide(color: AppColors.iosSeparator, width: 0.4),
        ),
        leading: CupertinoButton(
          padding: EdgeInsets.zero,
          onPressed: () {},
          child: Text('Edit', style: AppTextStyles.navBarAction),
        ),
        middle: Text('Chats', style: AppTextStyles.navBarTitle),
        trailing: CupertinoButton(
          padding: EdgeInsets.zero,
          onPressed: () {},
          child: const Icon(
            CupertinoIcons.square_pencil,
            color: AppColors.whatsappGreen,
            size: 24,
          ),
        ),
      ),
      child: SafeArea(
        child: Column(
          children: [
            _SearchBar(
              controller: _searchController,
              onChanged: (v) => setState(() => _query = v),
            ),
            Expanded(
              child: _filtered.isEmpty
                  ? Center(
                      child: Text(
                        'No chats found',
                        style: AppTextStyles.lastMessage,
                      ),
                    )
                  : ListView.builder(
                      physics: const BouncingScrollPhysics(),
                      itemCount: _filtered.length,
                      itemBuilder: (context, index) {
                        final contact = _filtered[index];
                        return ChatTile(
                          contact: contact,
                          onTap: () => Navigator.of(context).push(
                            CupertinoPageRoute(
                              builder: (_) =>
                                  ChatScreen(contact: contact),
                            ),
                          ),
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

class _SearchBar extends StatelessWidget {
  final TextEditingController controller;
  final ValueChanged<String> onChanged;

  const _SearchBar({
    required this.controller,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.navBarBackground,
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
      child: CupertinoSearchTextField(
        controller: controller,
        onChanged: onChanged,
        placeholder: 'Search',
        backgroundColor: AppColors.searchBarFill,
        style: AppTextStyles.inputText,
        placeholderStyle: AppTextStyles.inputHint,
        borderRadius: BorderRadius.circular(10),
        padding: const EdgeInsetsDirectional.fromSTEB(5.5, 8, 5.5, 8),
        prefixIcon: const Icon(
          CupertinoIcons.search,
          color: AppColors.iosSecondaryLabel,
          size: 16,
        ),
        suffixIcon: const Icon(
          CupertinoIcons.xmark_circle_fill,
          color: AppColors.iosSecondaryLabel,
          size: 16,
        ),
      ),
    );
  }
}

// ─── Placeholder Tabs ──────────────────────────────────────────────────────

class _CommunitiesTab extends StatelessWidget {
  const _CommunitiesTab();

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      backgroundColor: AppColors.iosBackground,
      navigationBar: CupertinoNavigationBar(
        backgroundColor: AppColors.navBarBackground,
        border: const Border(
          bottom: BorderSide(color: AppColors.iosSeparator, width: 0.4),
        ),
        middle: Text('Communities', style: AppTextStyles.navBarTitle),
      ),
      child: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                CupertinoIcons.person_3_fill,
                size: 64,
                color: AppColors.iosSystemGrey4,
              ),
              const SizedBox(height: 16),
              Text(
                'Communities',
                style: AppTextStyles.chatName.copyWith(
                  color: AppColors.iosSecondaryLabel,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Stay connected with groups that\nmatter to you',
                textAlign: TextAlign.center,
                style: AppTextStyles.lastMessage,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SettingsTab extends StatelessWidget {
  const _SettingsTab();

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      backgroundColor: AppColors.iosBackground,
      navigationBar: CupertinoNavigationBar(
        backgroundColor: AppColors.navBarBackground,
        border: const Border(
          bottom: BorderSide(color: AppColors.iosSeparator, width: 0.4),
        ),
        middle: Text('Settings', style: AppTextStyles.navBarTitle),
      ),
      child: SafeArea(
        child: ListView(
          physics: const BouncingScrollPhysics(),
          children: [
            // Profile cell
            Container(
              color: CupertinoColors.white,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Row(
                children: [
                  Container(
                    width: 62,
                    height: 62,
                    decoration: const BoxDecoration(
                      color: Color(0xFF34C759),
                      shape: BoxShape.circle,
                    ),
                    child: const Center(
                      child: Text(
                        'Me',
                        style: TextStyle(
                          fontFamily: '.SF Pro Text',
                          fontSize: 22,
                          fontWeight: FontWeight.w600,
                          color: CupertinoColors.white,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Your Name', style: AppTextStyles.chatName),
                        const SizedBox(height: 2),
                        Text(
                          'Hey there! I am using WhatsApp.',
                          style: AppTextStyles.lastMessage,
                        ),
                      ],
                    ),
                  ),
                  const Icon(
                    CupertinoIcons.qrcode,
                    color: AppColors.whatsappGreen,
                    size: 24,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),
            _SettingsTileGroup(tiles: const [
              _SettingsTile(
                icon: CupertinoIcons.bell_fill,
                iconColor: Color(0xFFFF3B30),
                label: 'Notifications',
              ),
              _SettingsTile(
                icon: CupertinoIcons.lock_fill,
                iconColor: Color(0xFF34C759),
                label: 'Privacy',
              ),
            ]),
            const SizedBox(height: 32),
            _SettingsTileGroup(tiles: const [
              _SettingsTile(
                icon: CupertinoIcons.chat_bubble_2_fill,
                iconColor: Color(0xFF34C759),
                label: 'Chats',
              ),
              _SettingsTile(
                icon: CupertinoIcons.arrow_2_circlepath,
                iconColor: Color(0xFF007AFF),
                label: 'Storage and Data',
              ),
            ]),
            const SizedBox(height: 32),
            _SettingsTileGroup(tiles: const [
              _SettingsTile(
                icon: CupertinoIcons.question_circle_fill,
                iconColor: Color(0xFF34C759),
                label: 'Help',
              ),
            ]),
          ],
        ),
      ),
    );
  }
}

class _SettingsTileGroup extends StatelessWidget {
  final List<_SettingsTile> tiles;

  const _SettingsTileGroup({required this.tiles});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: CupertinoColors.white,
      child: Column(
        children: [
          for (int i = 0; i < tiles.length; i++) ...[
            tiles[i],
            if (i < tiles.length - 1)
              Padding(
                padding: const EdgeInsets.only(left: 56),
                child: Container(
                  height: 0.4,
                  color: AppColors.iosSeparator,
                ),
              ),
          ],
        ],
      ),
    );
  }
}

class _SettingsTile extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String label;

  const _SettingsTile({
    required this.icon,
    required this.iconColor,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {},
      behavior: HitTestBehavior.opaque,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Row(
          children: [
            Container(
              width: 29,
              height: 29,
              decoration: BoxDecoration(
                color: iconColor,
                borderRadius: BorderRadius.circular(7),
              ),
              child: Icon(icon, color: CupertinoColors.white, size: 17),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(label, style: AppTextStyles.callName),
            ),
            const Icon(
              CupertinoIcons.chevron_right,
              size: 16,
              color: AppColors.iosTertiaryLabel,
            ),
          ],
        ),
      ),
    );
  }
}
