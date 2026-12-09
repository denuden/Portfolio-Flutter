import 'package:google_fonts/google_fonts.dart';
import 'package:flutter/material.dart';
import 'package:portfolio/theme/theme.dart';
import 'package:portfolio/widgets/content_wrap.dart';
import 'package:portfolio/widgets/dialog/gallery_dialog.dart';
import 'package:portfolio/widgets/work_pill.dart';

/// Scheducator gallery, in order. The first one is the cover. The video goes
/// last so the gallery opens on a screenshot and the video only downloads
/// when someone reaches it.
const _capstoneImages = [
  'assets/capstone/scheducator/schedule-builder.png',
  'assets/capstone/scheducator/overview.png',
  'assets/capstone/scheducator/subjects.png',
  'assets/capstone/scheducator/class-program-pdf.png',
  'assets/capstone/scheducator/manage-users.png',
  'assets/capstone/scheducator/manage-rooms.png',
  'assets/capstone/scheducator/login.png',
  'assets/capstone/scheducator/demo.mp4',
];

final _screenshotCount = _capstoneImages
    .where((asset) => !isVideoAsset(asset))
    .length;
final _videoCount = _capstoneImages.where(isVideoAsset).length;

class CapstoneSection extends StatefulWidget {
  /// Scrolls the page up to the rebuilt app's card in Personal Projects.
  final VoidCallback onSeeRebuild;
  const CapstoneSection({super.key, required this.onSeeRebuild});

  @override
  State<CapstoneSection> createState() => _CapstoneSectionState();
}

class _CapstoneSectionState extends State<CapstoneSection> {
  bool _hovering = false;

  void showGallery() {
    showGalleryDialog(
      context,
      title: 'SCHEDUCATOR',
      description:
          "My capstone project: a web-based schedule designer built for New Cabalan National High School, presented as research at IRCITE 2023, the International Research Conference on Information Technology Education.",
      skills: [
        'WEB APP',
        'ANGULAR',
        'IONIC',
        'LARAVEL API',
        'MYSQL',
        'TAILWIND',
        'CAPSTONE RESEARCH',
        'IRCITE 2023',
      ],
      imageAssets: _capstoneImages,
      isWebAsset: true,
    );
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = AppLayout.isMobile(context);

    return SizedBox(
      width: double.infinity,
      child: ContentWrap(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 32),

            Text('FROM COLLEGE', style: AppText.sectionEyebrow),
            const SizedBox(height: 12),
            Text(
              'Capstone Project',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: 12),
            ConstrainedBox(
              constraints: BoxConstraints(maxWidth: 600),
              child: Text(
                'My final-year project at Gordon College, where I finished BS Information Technology in 2023.',
              ),
            ),

            const SizedBox(height: 32),

            Container(
              clipBehavior: Clip.antiAlias,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),

                gradient: AppGradients.mediaPlaceholder,
              ),
              foregroundDecoration: BoxDecoration(
                border: Border.all(width: 1, color: AppColors.border),
                borderRadius: BorderRadius.circular(16),
              ),

              child: isMobile
                  ? Column(children: [_screenshotFrame(), _details(isMobile)])
                  : Row(
                      children: [
                        Expanded(flex: 5, child: _screenshotFrame()),
                        Expanded(flex: 4, child: _details(isMobile)),
                      ],
                    ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _screenshotFrame() {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovering = true),
      onExit: (_) => setState(() => _hovering = false),
      child: GestureDetector(
        onTap: () {
          showGallery();
        },
        child: Container(
          padding: EdgeInsets.all(14),
          decoration: BoxDecoration(gradient: AppGradients.mediaPlaceholder),

          child: Stack(
            clipBehavior: Clip.none,
            children: [
              //* Images in a row
              Container(
                clipBehavior: Clip.antiAlias,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: AppColors.surface,
                  border: Border.all(width: 1, color: AppColors.border),
                ),

                child: Stack(
                  children: [
                    // The Container above already clips to the rounded
                    // corners, so no second ClipRRect here.
                    Image.asset(
                      _capstoneImages.first,
                      // Decode near display size (frame is up to ~770px wide),
                      // not the full ~1860px PNG.
                      cacheWidth: (800 * MediaQuery.devicePixelRatioOf(context))
                          .round(),
                      // Fill the frame; cacheWidth alone would size it to the decode.
                      width: double.infinity,
                      fit: BoxFit.cover,
                      alignment: Alignment.topCenter,
                      errorBuilder: (context, error, stackTrace) =>
                          const Center(
                            child: Icon(
                              Icons.image_not_supported,
                              color: AppColors.slate,
                              size: 20,
                            ),
                          ),
                    ),
                  ],
                ),
              ),

              //* hovered button
              Positioned(
                bottom: -6,
                right: 0,
                child: IgnorePointer(
                  child: AnimatedOpacity(
                    opacity: _hovering ? 1 : 0,
                    duration: const Duration(milliseconds: 200),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        vertical: 5,
                        horizontal: 10,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.darkPill,
                        borderRadius: BorderRadius.circular(100),
                      ),
                      child: Text(
                        'View gallery ↗',
                        style: AppText.chip.copyWith(
                          fontSize: 11,
                          color: AppColors.white,
                        ),
                      ),
                    ),
                  ),
                ),
              ),

              //* ==== num screenshos
              Positioned(
                bottom: -6,
                left: 0,
                child: Container(
                  padding: EdgeInsets.symmetric(vertical: 5, horizontal: 10),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(100),
                    color: AppColors.darkPill,
                  ),
                  child: Text(
                    [
                      '$_screenshotCount screenshots',
                      if (_videoCount > 0)
                        '$_videoCount ${_videoCount == 1 ? 'video' : 'videos'}',
                    ].join(' · '),
                    style: AppText.mono.copyWith(
                      fontSize: 10.5,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _details(bool isMobile) {
    return Container(
      padding: isMobile ? EdgeInsetsGeometry.all(22) : EdgeInsets.all(28),
      decoration: BoxDecoration(color: AppColors.surface),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 12,
        children: [
          Text(
            'Capstone · Research'.toUpperCase(),
            style: AppText.mono.copyWith(
              fontSize: 11.5,
              letterSpacing: 1.4,
              color: AppColors.teal,
            ),
          ),
          Text('Scheducator', style: Theme.of(context).textTheme.titleMedium),
          Text(
            'A web-based schedule designer built for New Cabalan National High School, presented as capstone research at IRCITE 2023, the International Research Conference on Information Technology Education.',
            style: Theme.of(context).textTheme.bodySmall,
          ),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: [
              for (final skill in [
                'WEB APP',
                'ANGULAR',
                'IONIC',
                'LARAVEL API',
                'MYSQL',
                'TAILWIND',
                'CAPSTONE RESEARCH',
                'IRCITE 2023',
              ])
                WorkPill(title: skill),
            ],
          ),

          Divider(color: AppColors.border, height: 1, thickness: 1),

          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 10,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Container(
                width: 24,
                height: 24,
                decoration: BoxDecoration(
                  color: AppColors.tealSoft,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(Icons.school, color: AppColors.teal, size: 14),
              ),
              Flexible(
                child: Text(
                  'BS Information Technology, cum laude',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    fontSize: 13.4,
                    color: AppColors.ink,
                  ),
                ),
              ),
            ],
          ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 10,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Container(
                width: 24,
                height: 24,
                decoration: BoxDecoration(
                  color: AppColors.tealSoft,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(
                  Icons.emoji_events,
                  color: AppColors.amberDeep,
                  size: 14,
                ),
              ),
              Flexible(
                child: Text(
                  'Student Programmer of the Year 2023',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    fontSize: 13.4,
                    color: AppColors.ink,
                  ),
                ),
              ),
            ],
          ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 10,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Container(
                width: 24,
                height: 24,
                decoration: BoxDecoration(
                  color: AppColors.tealSoft,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(Icons.mic, color: AppColors.teal, size: 14),
              ),
              Flexible(
                child: Text(
                  'Presented at IRCITE 2023',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    fontSize: 13.4,
                    color: AppColors.ink,
                  ),
                ),
              ),
            ],
          ),
          Divider(color: AppColors.border, height: 1, thickness: 1),

          const SizedBox(height: 1),

          Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(12, 8, 12, 0),
            decoration: BoxDecoration(
              color: AppColors.inUseRebuildColor,
              borderRadius: BorderRadius.circular(AppRadius.banner),
            ),
            // Text above the button: side by side, the button squeezed the
            // sentence to ~130px on phones and in the narrow desktop column.
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'I later rebuilt it in Flutter as an offline Windows app for more accessibility for users.',
                  style: Theme.of(
                    context,
                  ).textTheme.bodySmall?.copyWith(color: AppColors.ink),
                ),
                TextButton.icon(
                  onPressed: widget.onSeeRebuild,
                  iconAlignment: IconAlignment.end,
                  icon: const Icon(Icons.arrow_upward, size: 16),
                  label: const Text('See the rebuild'),
                  style:
                      TextButton.styleFrom(
                        // 48px tall tap target; the theme shrinks buttons to 0.
                        minimumSize: const Size(48, 48),
                      ).copyWith(
                        textStyle: WidgetStateProperty.resolveWith((states) {
                          final base = GoogleFonts.inter(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                          );
                          return states.contains(WidgetState.hovered) ||
                                  states.contains(WidgetState.focused)
                              ? base.copyWith(
                                  decoration: TextDecoration.underline,
                                )
                              : base;
                        }),
                      ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 1),

          TextButton(
            onPressed: () {
              showGallery();
            },
            child: Text('View gallery'),
          ),
        ],
      ),
    );
  }
}
