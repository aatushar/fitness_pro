import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../../../core/l10n/app_strings.dart';
import '../../../core/theme/app_colors.dart';
import 'gym_info.dart';
import 'gym_media.dart';
import 'landing_hero.dart';
import 'landing_style.dart';

String _t(BuildContext c, String en, String bn) => AppStrings.t(c, en, bn);

/// One contact line. A `{{placeholder}}` value shows, marked, only in debug
/// builds; release builds leave the line out.
class GymContactLine extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  const GymContactLine(
      {super.key,
      required this.icon,
      required this.label,
      required this.value});

  /// Whether this line has anything to show in this build.
  static bool shows(String value) => GymInfo.isSet(value) || kDebugMode;

  @override
  Widget build(BuildContext context) {
    final set = GymInfo.isSet(value);
    return Padding(
      padding: const EdgeInsets.only(bottom: Space.s200),
      child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Container(
          width: Space.s500,
          height: Space.s500,
          decoration: BoxDecoration(
            color: AppColors.purple.withValues(alpha: 0.16),
            borderRadius: BorderRadius.circular(Space.s100),
          ),
          child: Icon(icon, size: 20, color: AppColors.purpleLight),
        ),
        const SizedBox(width: Space.s200),
        Expanded(
          child:
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(label, style: SiteText.caption3),
            const SizedBox(height: Space.s25),
            SelectableText(
              set
                  ? value
                  : _t(context, '$value  (fill in gym_info.dart)',
                      '$value  (gym_info.dart এ লিখুন)'),
              style: set
                  ? SiteText.title3
                  : SiteText.title3.copyWith(color: AppColors.warning),
            ),
          ]),
        ),
      ]),
    );
  }
}

/// Where the gym is and how to reach it, beside a photo of the gym.
class LandingVisit extends StatelessWidget {
  final GymMedia? media;
  final Color color;
  const LandingVisit(
      {super.key, this.media, this.color = AppColors.siteSurface});

  @override
  Widget build(BuildContext context) {
    final lines = [
      (Icons.place_outlined, _t(context, 'Address', 'ঠিকানা'), GymInfo.address),
      (Icons.call_outlined, _t(context, 'Phone', 'ফোন'), GymInfo.phone),
      (
        Icons.schedule_rounded,
        _t(context, 'Opening hours', 'খোলার সময়'),
        GymInfo.openingHours
      ),
      (
        Icons.mail_outline_rounded,
        _t(context, 'Email', 'ইমেইল'),
        GymInfo.email
      ),
    ].where((l) => GymContactLine.shows(l.$3));

    final directions = gymDirectionsUrl;
    final info = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SiteEyebrow(_t(context, 'Visit us', 'চলে আসুন')),
        Semantics(
          header: true,
          child: SiteHeading(_t(context, 'Train with us\nin ${GymInfo.city}',
              '${GymInfo.cityBn}য় আমাদের সাথে\nট্রেনিং করুন')),
        ),
        const SizedBox(height: Space.s200),
        BalancedText(
          _t(
              context,
              '${GymInfo.name}. Come and see the floor, meet a trainer and ask about membership.',
              '${GymInfo.name}। জিমটা ঘুরে দেখুন, ট্রেইনারের সাথে কথা বলুন আর মেম্বারশিপের কথা জেনে নিন।'),
          style: SiteText.body3,
          pretty: true,
        ),
        const SizedBox(height: Space.s400),
        for (final (icon, label, value) in lines)
          GymContactLine(icon: icon, label: label, value: value),
        const SizedBox(height: Space.s200),
        Wrap(spacing: Space.s100, runSpacing: Space.s100, children: [
          SiteButton(
            label: _t(context, 'Facebook page', 'ফেসবুক পেজ'),
            icon: Icons.facebook_rounded,
            outlined: true,
            onPressed: () => openSiteLink(GymInfo.facebookUrl),
          ),
          if (GymInfo.isSet(GymInfo.phone))
            SiteButton(
              label: _t(context, 'Call', 'কল করুন'),
              icon: Icons.call_rounded,
              outlined: true,
              onPressed: () => openSiteLink(
                  'tel:${GymInfo.phone.replaceAll(RegExp(r'[^0-9+]'), '')}',
                  sameTab: true),
            ),
          if (directions != null)
            SiteButton(
              label: _t(context, 'Get directions', 'পথ দেখুন'),
              icon: Icons.directions_rounded,
              outlined: true,
              onPressed: () => openSiteLink(directions),
            ),
        ]),
      ],
    );

    final photo = media?.visitPhoto;
    final picture = ClipRRect(
      borderRadius: BorderRadius.circular(Space.s300),
      child: AspectRatio(
        aspectRatio: 4 / 5,
        child: photo == null
            ? const CustomPaint(painter: GymLightsPainter())
            : GradedPhoto(photo,
                semanticLabel: _t(context, 'Inside ${GymInfo.name}',
                    '${GymInfo.name} এর ভেতরে')),
      ),
    );

    return SiteSection(
      color: color,
      child: RevealOnScroll(
        child: context.siteWide
            ? Row(crossAxisAlignment: CrossAxisAlignment.center, children: [
                Expanded(flex: 6, child: info),
                const SizedBox(width: Space.s800),
                Expanded(flex: 5, child: picture),
              ])
            : Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                info,
                const SizedBox(height: Space.s600),
                ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 480),
                  child: picture,
                ),
              ]),
      ),
    );
  }
}
