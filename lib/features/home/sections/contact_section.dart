import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_icons.dart';
import '../../../core/constants/app_links.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/data/contact_repository.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/launcher.dart';
import '../../../core/utils/responsive.dart';
import '../../../core/widgets/basics.dart';

class ContactSection extends StatelessWidget {
  const ContactSection({super.key});

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final desktop = Responsive.isDesktop(context);
    final mobile = Responsive.isMobile(context);

    final left = Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 520),
        child: Text(AppStrings.contactIntro, style: AppText.body(context, 16.5)),
      ),
      const SizedBox(height: 24),
      // Big email: the one thing people should notice.
      Wrap(crossAxisAlignment: WrapCrossAlignment.center, spacing: 6, children: [
        MouseRegion(
          cursor: SystemMouseCursors.click,
          child: GestureDetector(
            onTap: () => Launcher.open(context, AppLinks.mailto),
            child: Text(AppLinks.email,
                style: AppText.heading(context, mobile ? 22 : 30).copyWith(
                  decoration: TextDecoration.underline,
                  decorationColor: c.line,
                  decorationThickness: 2,
                )),
          ),
        ),
        IconButton(
          tooltip: AppStrings.copy,
          onPressed: () => Launcher.copy(context, AppLinks.email),
          icon: Icon(AppIcons.copy, size: 18, color: c.muted),
        ),
      ]),
      const SizedBox(height: 24),
      _Line(AppStrings.contactPhone, AppLinks.phone,
          onTap: () => Launcher.open(context, AppLinks.tel),
          onCopy: () => Launcher.copy(context, AppLinks.phone)),
      _Line(AppStrings.contactWhatsapp, AppLinks.phone, onTap: () => Launcher.open(context, AppLinks.whatsapp)),
      _Line(AppStrings.contactLinkedin, AppStrings.linkedinHandle, onTap: () => Launcher.open(context, AppLinks.linkedin)),
      _Line(AppStrings.contactGithub, AppStrings.githubHandle, onTap: () => Launcher.open(context, AppLinks.github)),
      const _Line(AppStrings.contactLocation, '${AppStrings.location} · ${AppStrings.timezone}'),
    ]);

    return PageBox(
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const SectionTitle(AppStrings.contactTitle),
        if (desktop)
          Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Expanded(flex: 6, child: left),
            const SizedBox(width: 56),
            const Expanded(flex: 5, child: _MessageForm()),
          ])
        else ...[
          left,
          const SizedBox(height: 36),
          const _MessageForm(),
        ],
      ]),
    );
  }
}

class _Line extends StatelessWidget {
  const _Line(this.label, this.value, {this.onTap, this.onCopy});
  final String label;
  final String value;
  final VoidCallback? onTap;
  final VoidCallback? onCopy;

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    return Container(
      constraints: const BoxConstraints(maxWidth: 520),
      padding: const EdgeInsets.symmetric(vertical: 10),
      decoration: BoxDecoration(border: Border(bottom: BorderSide(color: c.line))),
      child: Row(children: [
        SizedBox(width: 110, child: Text(label, style: AppText.small(context, 14))),
        Expanded(
          child: Align(
            alignment: Alignment.centerLeft,
            child: onTap == null
                ? Text(value, style: AppText.body(context, 15).copyWith(color: c.ink))
                : TextLink(value, onTap: onTap!, size: 15),
          ),
        ),
        if (onCopy != null)
          IconButton(
            visualDensity: VisualDensity.compact,
            tooltip: AppStrings.copy,
            onPressed: onCopy,
            icon: Icon(AppIcons.copy, size: 16, color: c.muted),
          ),
      ]),
    );
  }
}

class _MessageForm extends StatefulWidget {
  const _MessageForm();

  @override
  State<_MessageForm> createState() => _MessageFormState();
}

class _MessageFormState extends State<_MessageForm> {
  final _form = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _msg = TextEditingController();
  bool _sending = false;
  String? _status; // message shown under the button
  final _repo = const ContactRepository();

  static final _emailRe = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _msg.dispose();
    super.dispose();
  }

  /// Sends through the API; falls back to the visitor's mail app if the
  /// server can't be reached (e.g. local testing before publishing).
  Future<void> _send() async {
    if (_sending || !_form.currentState!.validate()) return;
    setState(() {
      _sending = true;
      _status = null;
    });
    final name = _name.text.trim(), email = _email.text.trim(), msg = _msg.text.trim();
    final result = await _repo.send(name: name, email: email, message: msg);
    if (!mounted) return;

    if (result == ContactResult.sent) {
      _name.clear();
      _email.clear();
      _msg.clear();
      setState(() {
        _sending = false;
        _status = AppStrings.formThanks;
      });
      return;
    }

    final subject = '${AppStrings.formSubjectPrefix} $name';
    final uri = Uri(
      scheme: 'mailto',
      path: AppLinks.email,
      query: 'subject=${Uri.encodeComponent(subject)}&body=${Uri.encodeComponent('$msg\n\n$name\n$email')}',
    );
    await Launcher.open(context, uri.toString());
    if (!mounted) return;
    setState(() {
      _sending = false;
      _status = AppStrings.formFallback;
    });
  }

  Widget _label(String t) => Padding(
        padding: const EdgeInsets.only(bottom: 6),
        child: Text(t, style: AppText.small(context, 13.5).copyWith(color: context.c.ink)),
      );

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final style = AppText.body(context, 15).copyWith(color: c.ink);
    return OutlineCard(
      padding: EdgeInsets.all(Responsive.isMobile(context) ? 18 : 26),
      child: Form(
        key: _form,
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(AppStrings.formTitle, style: AppText.title(context, 17)),
          const SizedBox(height: 20),
          _label(AppStrings.formName),
          TextFormField(
            controller: _name,
            style: style,
            textInputAction: TextInputAction.next,
            decoration: const InputDecoration(hintText: AppStrings.formNameHint),
            validator: (v) => (v == null || v.trim().isEmpty) ? AppStrings.formNameError : null,
          ),
          const SizedBox(height: 16),
          _label(AppStrings.formEmail),
          TextFormField(
            controller: _email,
            style: style,
            keyboardType: TextInputType.emailAddress,
            textInputAction: TextInputAction.next,
            decoration: const InputDecoration(hintText: AppStrings.formEmailHint),
            validator: (v) => (v == null || !_emailRe.hasMatch(v.trim())) ? AppStrings.formEmailError : null,
          ),
          const SizedBox(height: 16),
          _label(AppStrings.formMessage),
          TextFormField(
            controller: _msg,
            style: style,
            minLines: 4,
            maxLines: 6,
            decoration: const InputDecoration(hintText: AppStrings.formMessageHint),
            validator: (v) => (v == null || v.trim().length < 10) ? AppStrings.formMessageError : null,
          ),
          const SizedBox(height: 20),
          AppButton(_sending ? AppStrings.formSending : AppStrings.formSend, icon: AppIcons.send, expand: true, onTap: _send),
          if (_status != null) ...[
            const SizedBox(height: 14),
            Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              const Icon(AppIcons.check, size: 18, color: AppColors.live),
              const SizedBox(width: 8),
              Expanded(child: Text(_status!, style: AppText.small(context, 13.5))),
            ]),
          ],
        ]),
      ),
    );
  }
}
