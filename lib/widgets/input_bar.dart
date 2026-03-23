import 'package:flutter/cupertino.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';

class InputBar extends StatefulWidget {
  final void Function(String text) onSend;

  const InputBar({super.key, required this.onSend});

  @override
  State<InputBar> createState() => _InputBarState();
}

class _InputBarState extends State<InputBar> {
  final TextEditingController _controller = TextEditingController();
  bool _hasText = false;

  @override
  void initState() {
    super.initState();
    _controller.addListener(() {
      final hasText = _controller.text.trim().isNotEmpty;
      if (hasText != _hasText) {
        setState(() => _hasText = hasText);
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _send() {
    final text = _controller.text.trim();
    if (text.isEmpty) return;
    widget.onSend(text);
    _controller.clear();
  }

  @override
  Widget build(BuildContext context) {
    // Respect keyboard safe area
    final bottomPadding = MediaQuery.of(context).padding.bottom;

    return Container(
      decoration: BoxDecoration(
        color: AppColors.inputBarBackground,
        border: const Border(
          top: BorderSide(color: AppColors.iosSeparator, width: 0.4),
        ),
      ),
      padding: EdgeInsets.only(
        left: 8,
        right: 8,
        top: 8,
        bottom: 8 + bottomPadding,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          // Attachment icon
          _BarIcon(
            icon: CupertinoIcons.plus_circle_fill,
            color: AppColors.whatsappGreen,
            size: 30,
            onTap: () {},
          ),
          const SizedBox(width: 6),
          // Expanding text field
          Expanded(
            child: Container(
              constraints: const BoxConstraints(minHeight: 36, maxHeight: 120),
              decoration: BoxDecoration(
                color: AppColors.inputFieldFill,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: AppColors.iosSeparator,
                  width: 0.5,
                ),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  // Camera icon inside field
                  Padding(
                    padding: const EdgeInsets.only(left: 10, bottom: 8),
                    child: GestureDetector(
                      onTap: () {},
                      child: const Icon(
                        CupertinoIcons.camera_fill,
                        size: 22,
                        color: AppColors.whatsappGreen,
                      ),
                    ),
                  ),
                  const SizedBox(width: 6),
                  Expanded(
                    child: CupertinoTextField(
                      controller: _controller,
                      placeholder: 'Message',
                      placeholderStyle: AppTextStyles.inputHint,
                      style: AppTextStyles.inputText,
                      minLines: 1,
                      maxLines: 5,
                      keyboardType: TextInputType.multiline,
                      textInputAction: TextInputAction.newline,
                      decoration: null,
                      padding: const EdgeInsets.symmetric(
                        vertical: 8,
                        horizontal: 0,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                ],
              ),
            ),
          ),
          const SizedBox(width: 6),
          // Mic / Send button
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 150),
            transitionBuilder: (child, animation) => ScaleTransition(
              scale: animation,
              child: child,
            ),
            child: _hasText
                ? _BarIcon(
                    key: const ValueKey('send'),
                    icon: CupertinoIcons.arrow_up_circle_fill,
                    color: AppColors.whatsappGreen,
                    size: 30,
                    onTap: _send,
                  )
                : _BarIcon(
                    key: const ValueKey('mic'),
                    icon: CupertinoIcons.mic_fill,
                    color: AppColors.whatsappGreen,
                    size: 30,
                    onTap: () {},
                  ),
          ),
        ],
      ),
    );
  }
}

class _BarIcon extends StatelessWidget {
  final IconData icon;
  final Color color;
  final double size;
  final VoidCallback onTap;

  const _BarIcon({
    super.key,
    required this.icon,
    required this.color,
    required this.size,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.all(2),
        child: Icon(icon, color: color, size: size),
      ),
    );
  }
}
