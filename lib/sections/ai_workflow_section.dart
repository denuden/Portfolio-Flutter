import 'package:flutter/material.dart';
import 'package:portfolio/asset/info.dart';
import 'package:portfolio/theme/theme.dart';
import 'package:portfolio/widgets/ai_text_block.dart';
import 'package:portfolio/widgets/content_wrap.dart';
import 'package:portfolio/widgets/dialog/gallery_dialog.dart';
import 'package:portfolio/widgets/work_pill.dart';

/// My own Claude Code plugin: what it holds, its checkpoints, and a gallery
/// of its Flowboard. The plugin repo is private, so the gallery gets no
/// codeUrl (no Code button).
class AiWorkflowSection extends StatefulWidget {
  const AiWorkflowSection({super.key});

  @override
  State<AiWorkflowSection> createState() => _AiWorkflowSectionState();
}

class _AiWorkflowSectionState extends State<AiWorkflowSection> {
  bool _hovering = false;

  void _showGallery() {
    showGalleryDialog(
      context,
      title: 'SPEC-FIRST + FLOWBOARD',
      description:
          "The Flowboard of the change that added this section to the portfolio, from plan to PR.",
      skills: aiWorkflowSkills,
      imageAssets: aiWorkflowImages,
      isWebAsset: true,
    );
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = AppLayout.isMobile(context);
    final width = MediaQuery.sizeOf(context).width;
    // Below 1100px the side-by-side card leaves big gaps around the 16:10
    // screenshot, so it stacks like on mobile.
    final stackCard = width < 1100;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppLayout.sectionPaddingY),
      child: ContentWrap(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(aiWorkflowEyebrow, style: AppText.sectionEyebrow),
            const SizedBox(height: 10),
            Text(
              aiWorkflowTitle,
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: 12),
            ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 640),
              child: Text(aiWorkflowIntro),
            ),

            const SizedBox(height: 32),

            //* Screenshot + what the plugin holds
            Container(
              clipBehavior: Clip.antiAlias,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(AppRadius.card),
                gradient: AppGradients.mediaPlaceholder,
              ),
              // Border in foregroundDecoration so the clipped child can't
              // paint over it (see docs/notes/in-use-projects.md).
              foregroundDecoration: BoxDecoration(
                border: Border.all(width: 1, color: AppColors.border),
                borderRadius: BorderRadius.circular(AppRadius.card),
              ),
              child: stackCard
                  ? Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [_screenshotFrame(), _parts(isMobile)],
                    )
                  : Row(
                      // Centered: the parts column is taller than the 16:10
                      // screenshot, so top-aligned left it floating.
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Expanded(flex: 5, child: _screenshotFrame()),
                        Expanded(flex: 4, child: _parts(isMobile)),
                      ],
                    ),
            ),

            const SizedBox(height: AppLayout.gridGap),

            _checkpoints(context, isMobile, width),
          ],
        ),
      ),
    );
  }

  Widget _screenshotFrame() {
    // InkWell gives keyboard focus and Enter to open; Semantics names it for
    // screen readers (the "View gallery" pill only shows on hover).
    return Semantics(
      button: true,
      label: 'Open the Flowboard gallery',
      child: InkWell(
        onTap: _showGallery,
        onHover: (hovering) => setState(() => _hovering = hovering),
        mouseCursor: SystemMouseCursors.click,
        // The hover colour is painted square, past the card's round corners.
        hoverColor: Colors.transparent,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Container(
                clipBehavior: Clip.antiAlias,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: AppColors.surface,
                  border: Border.all(width: 1, color: AppColors.border),
                ),
                child: AspectRatio(
                  aspectRatio: 16 / 10,
                  child: Image.asset(
                    aiWorkflowImages.first,
                    // Decode near display size, like the Capstone preview.
                    cacheWidth: (800 * MediaQuery.devicePixelRatioOf(context))
                        .round(),
                    width: double.infinity,
                    fit: BoxFit.cover,
                    alignment: Alignment.topLeft,
                    errorBuilder: (context, error, stackTrace) => const Center(
                      child: Icon(
                        Icons.image_not_supported,
                        color: AppColors.slate,
                        size: 20,
                      ),
                    ),
                  ),
                ),
              ),
              Positioned(
                bottom: -6,
                left: 0,
                child: _pill('${aiWorkflowImages.length} screenshots'),
              ),
              Positioned(
                bottom: -6,
                right: 0,
                child: IgnorePointer(
                  child: AnimatedOpacity(
                    opacity: _hovering ? 1 : 0,
                    duration: const Duration(milliseconds: 200),
                    child: _pill('View gallery ↗'),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _pill(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 10),
      decoration: BoxDecoration(
        color: AppColors.darkPill,
        borderRadius: BorderRadius.circular(100),
      ),
      child: Text(
        text,
        style: AppText.mono.copyWith(fontSize: 10.5, color: Colors.white),
      ),
    );
  }

  Widget _parts(bool isMobile) {
    return Container(
      padding: EdgeInsets.all(isMobile ? 22 : 28),
      color: AppColors.surface,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 12,
        children: [
          Text(
            'CLAUDE CODE PLUGIN · PRIVATE REPO',
            style: AppText.mono.copyWith(
              fontSize: 11.5,
              letterSpacing: 1.4,
              color: AppColors.teal,
            ),
          ),
          for (final part in aiWorkflowParts)
            Text.rich(
              TextSpan(
                children: [
                  TextSpan(
                    text: '${part.title}  ',
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      color: AppColors.ink,
                    ),
                  ),
                  TextSpan(text: part.text),
                ],
              ),
              style: Theme.of(context).textTheme.bodySmall,
            ),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: [
              for (final skill in aiWorkflowSkills) WorkPill(title: skill),
            ],
          ),
          OutlinedButton(
            onPressed: _showGallery,
            child: const Text('View the Flowboard ↗'),
          ),
        ],
      ),
    );
  }

  /// Dark panel with the five checkpoints, styled like the Work section's
  /// team panel (same AiTextBlock), but its own content.
  Widget _checkpoints(BuildContext context, bool isMobile, double width) {
    // 5 across only from 1100px; below that a block would be ~140px wide,
    // so rows of 3 + 2.
    final columns = isMobile ? 1 : (width < 1100 ? 3 : aiWorkflowSteps.length);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppColors.ink,
        borderRadius: BorderRadius.circular(AppRadius.card),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 16,
        children: [
          Text(
            'FROM PLAN TO PR · NOTHING MOVES ON WITHOUT ME',
            style: AppText.sectionEyebrow.copyWith(color: AppColors.amber),
          ),
          Column(
            spacing: 12,
            children: [
              for (var i = 0; i < aiWorkflowSteps.length; i += columns)
                IntrinsicHeight(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    spacing: 12,
                    children: [
                      for (final step in aiWorkflowSteps.skip(i).take(columns))
                        Expanded(
                          child: AiTextBlock(
                            number: step.number,
                            title: step.title,
                            description: step.text,
                          ),
                        ),
                      // Empty cells keep a short last row (2 of 3) the same width.
                      for (var j = aiWorkflowSteps.length - i; j < columns; j++)
                        const Expanded(child: SizedBox()),
                    ],
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
