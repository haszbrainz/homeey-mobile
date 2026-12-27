import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:homeey_mobile/core/di/injection.dart';
import 'package:homeey_mobile/core/network/whatsapp_api_client.dart';
import 'package:homeey_mobile/core/theme/homeey_theme.dart';
import 'package:homeey_mobile/shared/presentation/widgets/glass_card.dart';
import 'package:homeey_mobile/shared/presentation/widgets/primary_cta_button.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

/// Clean 20px bottom sheet that previews the resident's own WhatsApp recap
/// and sends it straight to the user's saved WhatsApp number via backend API
/// (no Chrome redirect, no sending to manager).
Future<void> showWhatsappRecapSheet(
  BuildContext context, {
  required String title,
  required String subtitle,
  required String message,
  required String event,
  String? entityId,
  String? userPhoneWa,
  required bool consentWa,
}) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    builder: (_) => _WhatsappRecapSheetBody(
      title: title,
      subtitle: subtitle,
      message: message,
      event: event,
      entityId: entityId,
      userPhoneWa: userPhoneWa,
      consentWa: consentWa,
    ),
  );
}

class _WhatsappRecapSheetBody extends StatefulWidget {
  const _WhatsappRecapSheetBody({
    required this.title,
    required this.subtitle,
    required this.message,
    required this.event,
    this.entityId,
    this.userPhoneWa,
    required this.consentWa,
  });

  final String title;
  final String subtitle;
  final String message;
  final String event;
  final String? entityId;
  final String? userPhoneWa;
  final bool consentWa;

  @override
  State<_WhatsappRecapSheetBody> createState() =>
      _WhatsappRecapSheetBodyState();
}

class _WhatsappRecapSheetBodyState extends State<_WhatsappRecapSheetBody> {
  bool _isSending = false;
  String? _inlineError;

  String get _cleanPhone => widget.userPhoneWa?.trim() ?? '';
  bool get _hasPhone => _cleanPhone.isNotEmpty;

  Future<void> _sendDirectly() async {
    if (!_hasPhone || !widget.consentWa) return;
    setState(() {
      _isSending = true;
      _inlineError = null;
    });

    final result = await sl<WhatsappApiClient>().sendRecapToSelf(
      event: widget.event,
      message: widget.message,
      entityId: widget.entityId,
    );

    if (!mounted) return;
    setState(() => _isSending = false);

    if (result.ok) {
      final messenger = ScaffoldMessenger.of(context);
      Navigator.of(context).pop();
      messenger.showSnackBar(SnackBar(content: Text(result.message)));
    } else {
      setState(() => _inlineError = result.message);
    }
  }

  Future<void> _copy() async {
    final messenger = ScaffoldMessenger.of(context);
    await Clipboard.setData(ClipboardData(text: widget.message));
    if (mounted) {
      Navigator.of(context).pop();
    }
    messenger.showSnackBar(
      const SnackBar(content: Text('Teks rekap disalin ke papan klip.')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final hc = context.hc;
    final canSend = _hasPhone && widget.consentWa && !_isSending;

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 4, 16, 20),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: .min,
            crossAxisAlignment: .stretch,
            children: [
              Text(
                widget.title,
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              const SizedBox(height: 4),
              Text(
                widget.subtitle,
                style: Theme.of(context).textTheme.bodySmall,
              ),
              const SizedBox(height: 12),
              GlassCard(
                backgroundColor: (!_hasPhone || !widget.consentWa)
                    ? hc.warnBg
                    : hc.primarySoft,
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 12,
                ),
                child: Row(
                  children: [
                    Icon(
                      LucideIcons.messageCircle,
                      size: 18,
                      color: (!_hasPhone || !widget.consentWa)
                          ? hc.warnInk
                          : hc.primary,
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        !_hasPhone
                            ? 'Nomor WhatsApp Anda belum diisi. Atur dulu di menu Profil.'
                            : !widget.consentWa
                            ? 'Kabar lewat WhatsApp sedang dimatikan di menu Profil.'
                            : 'Akan dikirim ke +$_cleanPhone',
                        style: Theme.of(context).textTheme.labelSmall?.copyWith(
                          fontSize: 13,
                          fontWeight: .w600,
                          color: (!_hasPhone || !widget.consentWa)
                              ? hc.warnInk
                              : hc.primary,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              ConstrainedBox(
                constraints: const BoxConstraints(maxHeight: 220),
                child: GlassCard(
                  padding: const EdgeInsets.all(14),
                  child: SingleChildScrollView(
                    child: SelectableText(
                      widget.message,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: hc.ink,
                        height: 1.5,
                      ),
                    ),
                  ),
                ),
              ),
              if (_inlineError != null) ...[
                const SizedBox(height: 12),
                GlassCard(
                  backgroundColor: hc.errorSoft,
                  padding: const EdgeInsets.all(12),
                  child: Text(
                    _inlineError!,
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      color: hc.error,
                      fontWeight: .w600,
                    ),
                  ),
                ),
              ],
              const SizedBox(height: 16),
              PrimaryCtaButton(
                label: 'Kirim ke WhatsApp saya',
                icon: LucideIcons.send,
                isLoading: _isSending,
                onPressed: canSend ? _sendDirectly : null,
              ),
              const SizedBox(height: 10),
              PrimaryCtaButton(
                label: 'Salin teks rekap',
                icon: LucideIcons.copy,
                variant: .outlined,
                onPressed: _isSending ? null : _copy,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
