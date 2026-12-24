import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../core/billing/pricing.dart';
import '../../../core/l10n/app_strings.dart';
import '../../../core/theme/app_colors.dart';
import '../../../domain/entities/bmi_category.dart';
import 'gym_info.dart';
import 'gym_media.dart';
import 'landing_visit.dart';
import 'landing_style.dart';

String _t(BuildContext c, String en, String bn) => AppStrings.t(c, en, bn);

/// 12000 → "12,000", in the current language's digits.
String siteMoney(num value) {
  final s = value.round().toString();
  final b = StringBuffer();
  for (var i = 0; i < s.length; i++) {
    if (i > 0 && (s.length - i) % 3 == 0) b.write(',');
    b.write(s[i]);
  }
  return AppStrings.digits(b.toString());
}

class _Card extends StatelessWidget {
  final Widget child;
  final Color color;
  const _Card({required this.child, this.color = AppColors.siteCard});

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.all(Space.s300),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(Space.s200),
          border: Border.all(color: AppColors.siteBorder),
        ),
        child: child,
      );
}

class _IconTile extends StatelessWidget {
  final IconData icon;
  const _IconTile(this.icon);

  @override
  Widget build(BuildContext context) => Container(
        width: Space.s600,
        height: Space.s600,
        decoration: BoxDecoration(
          color: AppColors.purple.withValues(alpha: 0.16),
          borderRadius: BorderRadius.circular(Space.s100),
        ),
        child: Icon(icon, color: AppColors.purpleLight, size: Space.s300),
      );
}

class _SectionIntro extends StatelessWidget {
  final String eyebrow;
  final String heading;
  final String? body;
  const _SectionIntro(
      {required this.eyebrow, required this.heading, this.body});

  @override
  Widget build(BuildContext context) => ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: SiteBreakpoints.proseMax),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SiteEyebrow(eyebrow),
            Semantics(header: true, child: SiteHeading(heading)),
            if (body != null) ...[
              const SizedBox(height: Space.s200),
              BalancedText(body!, style: SiteText.body3, pretty: true),
            ],
          ],
        ),
      );
}

// ───────────────────────────── Benefits ─────────────────────────────

class LandingBenefits extends StatelessWidget {
  final Color color;
  const LandingBenefits({super.key, this.color = AppColors.siteSurface});

  @override
  Widget build(BuildContext context) {
    final items = [
      (
        Icons.fitness_center_rounded,
        _t(context, 'A workout plan for each day',
            'প্রতিদিনের ওয়ার্কআউট প্ল্যান'),
        _t(
            context,
            'Your trainer picks the exercises, sets and reps for every day of the week. Open the app and you know what to do.',
            'আপনার ট্রেইনার সপ্তাহের প্রতিদিনের এক্সারসাইজ, সেট আর রেপ ঠিক করে দেন। অ্যাপ খুললেই জানবেন আজ কী করবেন।'),
      ),
      (
        Icons.restaurant_menu_rounded,
        _t(context, 'A diet chart you can follow', 'মেনে চলার মতো ডায়েট চার্ট'),
        _t(
            context,
            'Daily, weekly or monthly meal plans with times, items and calories, written by your trainer.',
            'সময়, খাবার আর ক্যালরিসহ দৈনিক, সাপ্তাহিক বা মাসিক খাবারের প্ল্যান, আপনার ট্রেইনারের লেখা।'),
      ),
      (
        Icons.monitor_weight_rounded,
        _t(context, 'Progress you can see', 'চোখে দেখা যায় এমন অগ্রগতি'),
        _t(
            context,
            'Log your weight and height. Your BMI and a weight graph update the moment you save.',
            'ওজন আর উচ্চতা লিখুন। সেভ করার সাথে সাথে BMI আর ওজনের গ্রাফ আপডেট হয়।'),
      ),
      (
        Icons.notifications_active_rounded,
        _t(context, 'Reminders before your fee is due',
            'ফি দেওয়ার আগেই রিমাইন্ডার'),
        _t(
            context,
            'Get a notification before your membership runs out, and whenever your trainer changes your plan.',
            'মেম্বারশিপ শেষ হওয়ার আগে, আর ট্রেইনার প্ল্যান বদলালে নোটিফিকেশন পাবেন।'),
      ),
      (
        Icons.account_balance_wallet_rounded,
        _t(context, 'Pay your fee from your phone', 'ফোন থেকেই ফি দিন'),
        _t(
            context,
            'Renew for 1, 3, 6 or 12 months with bKash, Nagad or card, or pay at the front desk.',
            'বিকাশ, নগদ বা কার্ডে ১, ৩, ৬ বা ১২ মাসের জন্য রিনিউ করুন, অথবা ফ্রন্ট ডেস্কে দিন।'),
      ),
    ];
    return SiteSection(
      color: color,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          RevealOnScroll(
            child: _SectionIntro(
              eyebrow: _t(context, 'Why members stay', 'কেন সদস্যরা থাকেন'),
              heading: _t(
                  context,
                  'Everything between you and\nyour goal, in one place',
                  'আপনার লক্ষ্যের সব কিছু\nএক জায়গায়'),
            ),
          ),
          const SizedBox(height: Space.s600),
          SiteGrid(children: [
            for (var i = 0; i < items.length; i++)
              RevealOnScroll(
                delay: Duration(milliseconds: 60 * (i % 3)),
                child: _Card(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _IconTile(items[i].$1),
                      const SizedBox(height: Space.s300),
                      BalancedText(items[i].$2, style: SiteText.title1),
                      const SizedBox(height: Space.s75),
                      BalancedText(items[i].$3,
                          style: SiteText.body6, pretty: true),
                    ],
                  ),
                ),
              ),
          ]),
        ],
      ),
    );
  }
}

// ─────────────────────────── Tagline reveal ───────────────────────────

/// Big statement whose words light up one by one as it scrolls up the
/// screen. With reduced motion the full text shows straight away.
class LandingTagline extends StatefulWidget {
  final Color color;
  const LandingTagline({super.key, this.color = AppColors.siteBlack});

  @override
  State<LandingTagline> createState() => _LandingTaglineState();
}

class _LandingTaglineState extends State<LandingTagline> {
  ScrollPosition? _position;
  double _progress = 0;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final p = Scrollable.maybeOf(context)?.position;
    if (p != _position) {
      _position?.removeListener(_update);
      _position = p;
      _position?.addListener(_update);
    }
    WidgetsBinding.instance.addPostFrameCallback((_) => _update());
  }

  void _update() {
    if (!mounted) return;
    final box = context.findRenderObject() as RenderBox?;
    if (box == null || !box.hasSize || !box.attached) return;
    final vh = MediaQuery.sizeOf(context).height;
    final top = box.localToGlobal(Offset.zero).dy;
    // Words start lighting when the block's top passes 80% of the screen and
    // are all lit once it reaches 30%.
    final p = ((vh * 0.8 - top) / (vh * 0.5)).clamp(0.0, 1.0);
    if ((p - _progress).abs() > 0.001) setState(() => _progress = p);
  }

  @override
  void dispose() {
    _position?.removeListener(_update);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final text = _t(
        context,
        'Show up. Follow the plan.\nWatch the numbers move.',
        'আসুন। প্ল্যান মেনে চলুন।\nসংখ্যাগুলো বদলাতে দেখুন।');
    final total = text.split(RegExp(r'\s+')).length;
    final lit = context.reduceMotion ? total : (_progress * total).floor();
    final style = context.siteCompact
        ? SiteText.heading3
        : context.siteWide
            ? SiteText.heading1
            : SiteText.heading2;

    return SiteSection(
      color: widget.color,
      vertical: Space.s900 + Space.s400,
      child: Align(
        alignment: Alignment.centerLeft,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 880),
          child: Semantics(
            label: text.replaceAll('\n', ' '),
            excludeSemantics: true,
            child: LayoutBuilder(builder: (context, box) {
              // Set like a balanced heading: the written lines where they
              // fit, otherwise one even paragraph, so no word sits alone.
              final set = balanceLines(context, text, style, box.maxWidth);
              final gap = siteSpaceWidth(context, style);
              var index = 0;
              return ConstrainedBox(
                constraints: BoxConstraints(maxWidth: set.width),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    for (final line in set.text.split('\n'))
                      Wrap(
                        spacing: gap,
                        children: [
                          for (final word in line.split(' '))
                            _Word(word, style: style, on: index++ < lit),
                        ],
                      ),
                  ],
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}

class _Word extends StatelessWidget {
  final String text;
  final TextStyle style;
  final bool on;
  const _Word(this.text, {required this.style, required this.on});

  @override
  Widget build(BuildContext context) => TweenAnimationBuilder<double>(
        tween: Tween(end: on ? 1 : 0.3),
        duration: siteMove,
        curve: siteCurve,
        builder: (_, a, __) => Text(
          text,
          style:
              style.copyWith(color: AppColors.siteWhite.withValues(alpha: a)),
        ),
      );
}

// ──────────────────────────── How it works ────────────────────────────

class LandingHowItWorks extends StatelessWidget {
  final Color color;
  const LandingHowItWorks({super.key, this.color = AppColors.siteSurface});

  @override
  Widget build(BuildContext context) {
    final steps = [
      (
        _t(context, 'Create your account', 'অ্যাকাউন্ট খুলুন'),
        _t(
            context,
            'Sign up with your name and phone number, and choose your gym branch.',
            'নাম আর ফোন নম্বর দিয়ে সাইন আপ করুন, তারপর আপনার জিম শাখা বেছে নিন।'),
      ),
      (
        _t(context, 'Get your plan', 'প্ল্যান নিন'),
        _t(
            context,
            'Your trainer builds your weekly workouts and your diet chart in the app.',
            'আপনার ট্রেইনার অ্যাপেই আপনার সাপ্তাহিক ওয়ার্কআউট আর ডায়েট চার্ট বানিয়ে দেন।'),
      ),
      (
        _t(context, 'Train and track', 'ট্রেনিং করুন, হিসাব রাখুন'),
        _t(
            context,
            'Follow the day\'s plan, log your weight and watch your graph change.',
            'দিনের প্ল্যান মেনে চলুন, ওজন লিখুন আর গ্রাফ বদলাতে দেখুন।'),
      ),
    ];
    return SiteSection(
      color: color,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          RevealOnScroll(
            child: _SectionIntro(
              eyebrow: _t(context, 'How it works', 'যেভাবে কাজ করে'),
              heading: _t(context, 'Three steps to your first session',
                  'প্রথম সেশনের তিনটি ধাপ'),
            ),
          ),
          const SizedBox(height: Space.s600),
          SiteGrid(children: [
            for (var i = 0; i < steps.length; i++)
              RevealOnScroll(
                delay: Duration(milliseconds: 60 * i),
                child: _Card(
                  color: AppColors.siteCard,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(AppStrings.digits('0${i + 1}'),
                          style: SiteText.heading3
                              .copyWith(color: AppColors.purpleLight)),
                      const SizedBox(height: Space.s300),
                      BalancedText(steps[i].$1, style: SiteText.title1),
                      const SizedBox(height: Space.s75),
                      BalancedText(steps[i].$2,
                          style: SiteText.body6, pretty: true),
                    ],
                  ),
                ),
              ),
          ]),
        ],
      ),
    );
  }
}

// ──────────────────────────── BMI checker ────────────────────────────

class LandingBmiCheck extends StatefulWidget {
  final VoidCallback onJoin;
  final Color color;
  const LandingBmiCheck(
      {super.key, required this.onJoin, this.color = AppColors.siteSurface});

  @override
  State<LandingBmiCheck> createState() => _LandingBmiCheckState();
}

class _LandingBmiCheckState extends State<LandingBmiCheck> {
  final _height = TextEditingController();
  final _weight = TextEditingController();
  double? _bmi;
  String? _error;

  @override
  void dispose() {
    _height.dispose();
    _weight.dispose();
    super.dispose();
  }

  void _check() {
    final h = double.tryParse(_height.text.trim());
    final w = double.tryParse(_weight.text.trim());
    setState(() {
      if (h == null || h < 50 || h > 250) {
        _bmi = null;
        _error = _t(context, 'Enter your height in cm, between 50 and 250.',
            'উচ্চতা সেন্টিমিটারে লিখুন, ৫০ থেকে ২৫০ এর মধ্যে।');
      } else if (w == null || w < 10 || w > 300) {
        _bmi = null;
        _error = _t(context, 'Enter your weight in kg, between 10 and 300.',
            'ওজন কেজিতে লিখুন, ১০ থেকে ৩০০ এর মধ্যে।');
      } else {
        _error = null;
        _bmi = BmiCategory.bmiOf(heightCm: h, weightKg: w);
      }
    });
  }

  InputDecoration _field(String label, String suffix) => InputDecoration(
        labelText: label,
        suffixText: suffix,
        labelStyle: SiteText.body6,
        suffixStyle: SiteText.body6,
        filled: true,
        fillColor: AppColors.siteCardHigh,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(Space.s100),
          borderSide: const BorderSide(color: AppColors.siteBorder),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(Space.s100),
          borderSide: const BorderSide(color: AppColors.siteBorder),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(Space.s100),
          borderSide: const BorderSide(color: AppColors.purpleLight, width: 2),
        ),
      );

  @override
  Widget build(BuildContext context) {
    final digitsOnly = [FilteringTextInputFormatter.allow(RegExp(r'[0-9.]'))];
    final fields = [
      TextField(
        controller: _height,
        keyboardType: const TextInputType.numberWithOptions(decimal: true),
        inputFormatters: digitsOnly,
        style: SiteText.title3,
        cursorColor: AppColors.purpleLight,
        decoration: _field(_t(context, 'Height', 'উচ্চতা'), 'cm'),
        onSubmitted: (_) => _check(),
      ),
      TextField(
        controller: _weight,
        keyboardType: const TextInputType.numberWithOptions(decimal: true),
        inputFormatters: digitsOnly,
        style: SiteText.title3,
        cursorColor: AppColors.purpleLight,
        decoration: _field(_t(context, 'Weight', 'ওজন'), 'kg'),
        onSubmitted: (_) => _check(),
      ),
    ];

    final bmi = _bmi;
    final cat = bmi == null ? null : BmiCategory.fromBmi(bmi);
    final tint = switch (cat) {
      BmiCategory.normal => AppColors.success,
      BmiCategory.underweight => AppColors.info,
      BmiCategory.overweight => AppColors.warning,
      BmiCategory.obese => AppColors.danger,
      null => AppColors.siteMuted,
    };

    return SiteSection(
      color: widget.color,
      child: _BesidePhone(
        screen: 'progress',
        label:
            _t(context, 'Weight progress in the app', 'অ্যাপে ওজনের অগ্রগতি'),
        child: RevealOnScroll(
          child: _Card(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _SectionIntro(
                  eyebrow: _t(context, 'Try it now', 'এখনই দেখুন'),
                  heading: _t(context, 'Check your BMI', 'আপনার BMI দেখুন'),
                  body: _t(
                      context,
                      'The same check members use in the app. Nothing you type here is saved.',
                      'অ্যাপে সদস্যরা যেটা ব্যবহার করেন, সেই একই হিসাব। এখানে যা লিখবেন তা সেভ হয় না।'),
                ),
                const SizedBox(height: Space.s400),
                SiteGrid(columns: 2, minItemWidth: 220, children: fields),
                const SizedBox(height: Space.s300),
                Wrap(
                  spacing: Space.s300,
                  runSpacing: Space.s200,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    SiteButton(
                      label: _t(context, 'Check my BMI', 'আমার BMI দেখুন'),
                      outlined: true,
                      onPressed: _check,
                    ),
                    if (bmi != null)
                      Semantics(
                        liveRegion: true,
                        child: Text.rich(
                          TextSpan(children: [
                            TextSpan(
                                text: AppStrings.digits(bmi.toStringAsFixed(1)),
                                style: SiteText.heading5.copyWith(color: tint)),
                            TextSpan(
                                text: '  ${cat!.label}',
                                style: SiteText.title3),
                          ]),
                        ),
                      ),
                  ],
                ),
                if (_error != null) ...[
                  const SizedBox(height: Space.s100),
                  Semantics(
                    liveRegion: true,
                    child: Text(_error!,
                        style:
                            SiteText.body6.copyWith(color: AppColors.danger)),
                  ),
                ],
                if (bmi != null) ...[
                  const SizedBox(height: Space.s200),
                  Wrap(
                    spacing: Space.s100,
                    runSpacing: Space.s75,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      Text(
                          _t(
                              context,
                              'Want a plan for it? Your trainer can help.',
                              'এর জন্য প্ল্যান চান? আপনার ট্রেইনার সাহায্য করবেন।'),
                          style: SiteText.body6),
                      TextButton(
                        onPressed: widget.onJoin,
                        style: TextButton.styleFrom(
                            foregroundColor: AppColors.purpleLight),
                        child: Text(_t(context, 'Join us', 'যোগ দিন'),
                            style: SiteText.buttonSm
                                .copyWith(color: AppColors.purpleLight)),
                      ),
                    ],
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// [child] with a phone showing the app's [screen] beside it on wide
/// screens; on narrower ones the phone is left out to keep the page short.
class _BesidePhone extends StatelessWidget {
  final String screen;
  final String label;
  final Widget child;
  const _BesidePhone(
      {required this.screen, required this.label, required this.child});

  @override
  Widget build(BuildContext context) {
    if (!context.siteWide) return child;
    return Row(crossAxisAlignment: CrossAxisAlignment.center, children: [
      Expanded(child: child),
      const SizedBox(width: Space.s700),
      RevealOnScroll(
        delay: const Duration(milliseconds: 120),
        child: PhoneFrame(
            screen: appScreen(context, screen),
            width: 250,
            semanticLabel: label),
      ),
    ]);
  }
}

// ────────────────────────────── Plans ──────────────────────────────

class LandingPlans extends StatelessWidget {
  final VoidCallback onJoin;
  final Color color;
  const LandingPlans(
      {super.key, required this.onJoin, this.color = AppColors.siteBlack});

  @override
  Widget build(BuildContext context) {
    String title(int m) => m == 1
        ? _t(context, '1 month', '১ মাস')
        : _t(context, '$m months', '$m মাস');
    final included = [
      _t(context, 'Full gym access', 'পুরো জিম ব্যবহার'),
      _t(context, 'Workout plan from your trainer',
          'ট্রেইনারের ওয়ার্কআউট প্ল্যান'),
      _t(context, 'Diet chart', 'ডায়েট চার্ট'),
      _t(context, 'BMI and weight tracking', 'BMI আর ওজনের হিসাব'),
    ];

    return SiteSection(
      color: color,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          RevealOnScroll(
            child: _SectionIntro(
              eyebrow: _t(context, 'Membership', 'মেম্বারশিপ'),
              heading: _t(context, 'One price per month,\npick how long',
                  'প্রতি মাসে একই দাম,\nসময়টা আপনি বেছে নিন'),
              body: _t(
                  context,
                  '৳${siteMoney(kPricePerMonthBdt)} a month on every plan. Pay online with bKash, Nagad or card, or at the front desk.',
                  'সব প্ল্যানে মাসে ৳${siteMoney(kPricePerMonthBdt)}। বিকাশ, নগদ, কার্ডে অনলাইনে অথবা ফ্রন্ট ডেস্কে দিন।'),
            ),
          ),
          const SizedBox(height: Space.s600),
          SiteGrid(columns: 4, minItemWidth: 240, children: [
            for (var i = 0; i < kSubscriptionDurations.length; i++)
              RevealOnScroll(
                delay: Duration(milliseconds: 60 * i),
                child: _PlanCard(
                  title: title(kSubscriptionDurations[i]),
                  price:
                      '৳${siteMoney(kPricePerMonthBdt * kSubscriptionDurations[i])}',
                  included: included,
                  highlight: i == kSubscriptionDurations.length - 1,
                  onJoin: onJoin,
                ),
              ),
          ]),
        ],
      ),
    );
  }
}

class _PlanCard extends StatelessWidget {
  final String title;
  final String price;
  final List<String> included;
  final bool highlight;
  final VoidCallback onJoin;
  const _PlanCard({
    required this.title,
    required this.price,
    required this.included,
    required this.highlight,
    required this.onJoin,
  });

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.all(Space.s300),
        decoration: BoxDecoration(
          color: AppColors.siteCard,
          borderRadius: BorderRadius.circular(Space.s200),
        ),
        // Painted over the card, so the thicker border of the highlighted
        // plan does not push its content out of line with the other plans.
        foregroundDecoration: BoxDecoration(
          borderRadius: BorderRadius.circular(Space.s200),
          border: Border.all(
              color: highlight ? AppColors.purpleLight : AppColors.siteBorder,
              width: highlight ? 2 : 1),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: SiteText.title2),
            const SizedBox(height: Space.s200),
            Text(price, style: SiteText.heading3),
            const SizedBox(height: Space.s300),
            for (final item in included)
              Padding(
                padding: const EdgeInsets.only(bottom: Space.s75),
                child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Padding(
                        padding: EdgeInsets.only(top: Space.s25),
                        child: Icon(Icons.check_rounded,
                            size: 16, color: AppColors.purpleLight),
                      ),
                      const SizedBox(width: Space.s75),
                      Expanded(child: Text(item, style: SiteText.body6)),
                    ]),
              ),
            const SizedBox(height: Space.s200),
            SizedBox(
              width: double.infinity,
              child: SiteButton(
                label: _t(context, 'Join us', 'যোগ দিন'),
                outlined: !highlight,
                onPressed: onJoin,
              ),
            ),
          ],
        ),
      );
}

// ─────────────────────────────── FAQ ───────────────────────────────

class LandingFaq extends StatelessWidget {
  final Color color;
  const LandingFaq({super.key, this.color = AppColors.siteBlack});

  @override
  Widget build(BuildContext context) {
    final faqs = [
      (
        _t(context, 'How do I join?', 'কীভাবে যোগ দেব?'),
        _t(
            context,
            'Tap Join us, create an account with your name and phone number, and choose your gym branch. The front desk confirms your membership.',
            'যোগ দিন চাপুন, নাম আর ফোন নম্বর দিয়ে অ্যাকাউন্ট খুলুন, তারপর জিম শাখা বেছে নিন। ফ্রন্ট ডেস্ক আপনার মেম্বারশিপ নিশ্চিত করবে।'),
      ),
      (
        _t(context, 'Who makes my workout plan?',
            'আমার ওয়ার্কআউট প্ল্যান কে বানায়?'),
        _t(
            context,
            'Your assigned trainer. They set the exercises for each day of the week and can change them as you progress.',
            'আপনার নির্ধারিত ট্রেইনার। তিনি সপ্তাহের প্রতিদিনের এক্সারসাইজ ঠিক করেন, আর আপনার অগ্রগতি দেখে বদলাতে পারেন।'),
      ),
      (
        _t(context, 'What does the diet chart include?',
            'ডায়েট চার্টে কী থাকে?'),
        _t(
            context,
            'Meals with their times, items and calories, plus a daily calorie and water target. Your trainer can write it for a day, a week or a month.',
            'প্রতিটি খাবারের সময়, কী খাবেন আর ক্যালরি, সাথে দৈনিক ক্যালরি আর পানির লক্ষ্য। ট্রেইনার এটা এক দিন, এক সপ্তাহ বা এক মাসের জন্য লিখতে পারেন।'),
      ),
      (
        _t(context, 'How do I pay my fee?', 'ফি কীভাবে দেব?'),
        _t(
            context,
            'In the app with bKash, Nagad or card, for 1, 3, 6 or 12 months. You can also pay at the front desk.',
            'অ্যাপে বিকাশ, নগদ বা কার্ডে, ১, ৩, ৬ বা ১২ মাসের জন্য। ফ্রন্ট ডেস্কেও দিতে পারবেন।'),
      ),
      (
        _t(context, 'Will I know when my membership ends?',
            'মেম্বারশিপ শেষ হলে কি জানতে পারব?'),
        _t(
            context,
            'Yes. The app sends a notification before it runs out, and your dashboard shows the date.',
            'হ্যাঁ। শেষ হওয়ার আগে অ্যাপ নোটিফিকেশন পাঠায়, আর ড্যাশবোর্ডে তারিখ দেখা যায়।'),
      ),
      (
        _t(context, 'Which devices does it work on?', 'কোন ডিভাইসে চলে?'),
        _t(
            context,
            'On Android you can download the app from this page, and any web browser works today. The iPhone app is coming to the App Store soon.',
            'অ্যান্ড্রয়েডে এই পেজ থেকেই অ্যাপটি ডাউনলোড করতে পারবেন, আর যেকোনো ওয়েব ব্রাউজারে এখনই চলে। আইফোনের অ্যাপ শীঘ্রই অ্যাপ স্টোরে আসছে।'),
      ),
      (
        _t(context, 'Can I use it in Bangla?', 'বাংলায় ব্যবহার করা যাবে?'),
        _t(context, 'Yes. Switch between Bangla and English at any time.',
            'হ্যাঁ। যেকোনো সময় বাংলা আর ইংরেজির মধ্যে বদলাতে পারবেন।'),
      ),
      (
        _t(context, 'Where is the gym?', 'জিমটা কোথায়?'),
        GymInfo.isSet(GymInfo.address)
            ? _t(
                context,
                '${GymInfo.address}. Opening hours and directions are in the Visit us section.',
                '${GymInfo.address}। খোলার সময় আর পথের দিশা "চলে আসুন" অংশে আছে।')
            : _t(
                context,
                'In ${GymInfo.city}. Message us on our Facebook page and we will send you the location.',
                '${GymInfo.cityBn}তে। আমাদের ফেসবুক পেজে মেসেজ দিন, আমরা লোকেশন পাঠিয়ে দেব।'),
      ),
    ];
    return SiteSection(
      color: color,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          RevealOnScroll(
            child: _SectionIntro(
              eyebrow: _t(context, 'Questions', 'প্রশ্ন'),
              heading: _t(context, 'Before you join', 'যোগ দেওয়ার আগে'),
            ),
          ),
          const SizedBox(height: Space.s500),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 840),
            child: Column(children: [
              for (final f in faqs) _FaqItem(question: f.$1, answer: f.$2),
            ]),
          ),
        ],
      ),
    );
  }
}

class _FaqItem extends StatefulWidget {
  final String question;
  final String answer;
  const _FaqItem({required this.question, required this.answer});

  @override
  State<_FaqItem> createState() => _FaqItemState();
}

class _FaqItemState extends State<_FaqItem> {
  bool _open = false;

  @override
  Widget build(BuildContext context) => Container(
        margin: const EdgeInsets.only(bottom: Space.s100),
        decoration: BoxDecoration(
          color: AppColors.siteCard,
          borderRadius: BorderRadius.circular(Space.s200),
          border: Border.all(color: AppColors.siteBorder),
        ),
        child: Column(children: [
          Semantics(
            expanded: _open,
            button: true,
            child: InkWell(
              borderRadius: BorderRadius.circular(Space.s200),
              onTap: () => setState(() => _open = !_open),
              child: Padding(
                padding: const EdgeInsets.all(Space.s300),
                child: Row(children: [
                  Expanded(
                      child: BalancedText(widget.question,
                          style: SiteText.title2)),
                  const SizedBox(width: Space.s200),
                  AnimatedRotation(
                    turns: _open ? 0.125 : 0,
                    duration: siteMove,
                    curve: siteCurve,
                    child: const Icon(Icons.add_rounded,
                        color: AppColors.siteMuted),
                  ),
                ]),
              ),
            ),
          ),
          AnimatedSize(
            duration: siteMove,
            curve: siteCurve,
            alignment: Alignment.topCenter,
            child: _open
                ? Padding(
                    padding: const EdgeInsets.fromLTRB(
                        Space.s300, 0, Space.s300, Space.s300),
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: BalancedText(widget.answer,
                          style: SiteText.body3, pretty: true),
                    ),
                  )
                : const SizedBox(width: double.infinity),
          ),
        ]),
      );
}

// ──────────────────────────── Final CTA ────────────────────────────

class LandingFinalCta extends StatelessWidget {
  final VoidCallback onJoin;
  final Color color;
  const LandingFinalCta(
      {super.key, required this.onJoin, this.color = AppColors.siteSurface});

  @override
  Widget build(BuildContext context) => SiteSection(
        color: color,
        child: RevealOnScroll(
          child: Column(children: [
            Semantics(
              header: true,
              child: SiteHeading(
                _t(context, 'Your first plan is\none sign up away',
                    'আপনার প্রথম প্ল্যান\nএকটা সাইন আপ দূরে'),
                align: TextAlign.center,
              ),
            ),
            const SizedBox(height: Space.s200),
            ConstrainedBox(
              constraints:
                  const BoxConstraints(maxWidth: SiteBreakpoints.proseMax),
              child: BalancedText(
                _t(
                    context,
                    'Create your account, choose your branch and your trainer takes it from there.',
                    'অ্যাকাউন্ট খুলুন, শাখা বেছে নিন, বাকিটা আপনার ট্রেইনার দেখবেন।'),
                align: TextAlign.center,
                style: SiteText.body3,
                pretty: true,
              ),
            ),
            const SizedBox(height: Space.s400),
            SiteButton(
              label: _t(context, 'Join us', 'যোগ দিন'),
              icon: Icons.arrow_forward_rounded,
              large: true,
              onPressed: onJoin,
            ),
          ]),
        ),
      );
}

// ────────────────────────────── Footer ──────────────────────────────

class LandingFooter extends StatelessWidget {
  final List<(String, VoidCallback)> links;
  final String? logo;
  const LandingFooter({super.key, required this.links, this.logo});

  @override
  Widget build(BuildContext context) {
    Widget info(IconData icon, String label, String value) {
      final set = GymInfo.isSet(value);
      return Padding(
        padding: const EdgeInsets.only(bottom: Space.s100),
        child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Icon(icon, size: 18, color: AppColors.siteMuted),
          const SizedBox(width: Space.s100),
          Expanded(
            child: Semantics(
              label: '$label: $value',
              excludeSemantics: true,
              child: SelectableText(
                value,
                style: set
                    ? SiteText.body6
                    : SiteText.body6.copyWith(color: AppColors.warning),
              ),
            ),
          ),
        ]),
      );
    }

    final lines = [
      (Icons.place_outlined, _t(context, 'Address', 'ঠিকানা'), GymInfo.address),
      (Icons.call_outlined, _t(context, 'Phone', 'ফোন'), GymInfo.phone),
      (
        Icons.mail_outline_rounded,
        _t(context, 'Email', 'ইমেইল'),
        GymInfo.email
      ),
      (
        Icons.schedule_rounded,
        _t(context, 'Opening hours', 'খোলার সময়'),
        GymInfo.openingHours
      ),
    ].where((l) => GymContactLine.shows(l.$3));

    final contact = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(_t(context, 'Visit or call', 'আসুন বা ফোন করুন'),
            style: SiteText.title3),
        const SizedBox(height: Space.s200),
        for (final (icon, label, value) in lines) info(icon, label, value),
        info(Icons.location_city_rounded, _t(context, 'City', 'শহর'),
            _t(context, GymInfo.city, GymInfo.cityBn)),
      ],
    );
    final nav = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(_t(context, 'On this page', 'এই পেজে'), style: SiteText.title3),
        const SizedBox(height: Space.s100),
        for (final l in links)
          TextButton(
            onPressed: l.$2,
            style: TextButton.styleFrom(
              foregroundColor: AppColors.siteWhite,
              padding: const EdgeInsets.symmetric(vertical: Space.s75),
              alignment: Alignment.centerLeft,
            ),
            child: Text(l.$1, style: SiteText.body6),
          ),
      ],
    );
    final brand = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(children: [
          GymMark(logo: logo, size: Space.s500),
          const SizedBox(width: Space.s100),
          Expanded(child: Text(GymInfo.name, style: SiteText.heading6)),
        ]),
        const SizedBox(height: Space.s200),
        Text(
            _t(
                context,
                'Body building in ${GymInfo.city}, with your plan in the ${GymInfo.appName} app.',
                '${GymInfo.cityBn}য় বডি বিল্ডিং, আপনার প্ল্যান ফিটনেস প্রো অ্যাপে।'),
            style: SiteText.body6),
        const SizedBox(height: Space.s200),
        SiteIconLink(
          icon: Icons.facebook_rounded,
          label: _t(context, '${GymInfo.name} on Facebook',
              'ফেসবুকে ${GymInfo.name}'),
          onTap: () => openSiteLink(GymInfo.facebookUrl),
        ),
      ],
    );

    return SiteSection(
      color: AppColors.siteBlack,
      vertical: Space.s700,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          context.siteWide
              ? Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Expanded(flex: 2, child: brand),
                  const SizedBox(width: Space.s400),
                  Expanded(flex: 2, child: contact),
                  Expanded(child: nav),
                ])
              : Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  brand,
                  const SizedBox(height: Space.s500),
                  contact,
                  const SizedBox(height: Space.s300),
                  nav,
                ]),
          const SizedBox(height: Space.s500),
          const Divider(color: AppColors.siteBorder, height: 1),
          const SizedBox(height: Space.s300),
          Wrap(
            spacing: Space.s300,
            runSpacing: Space.s75,
            alignment: WrapAlignment.spaceBetween,
            children: [
              Text(
                AppStrings.digits(_t(
                    context,
                    '© 2026 ${GymInfo.name}. All rights reserved.',
                    '© ২০২৬ ${GymInfo.name}। সর্বস্বত্ব সংরক্ষিত।')),
                style: SiteText.caption5,
              ),
              Text(
                _t(context, 'Member app: ${GymInfo.appName}',
                    'সদস্য অ্যাপ: ${GymInfo.appName}'),
                style: SiteText.caption5,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
