import 'package:flutter/material.dart';
import 'package:portfolio/asset/info.dart';
import 'package:portfolio/theme/theme.dart';
import 'package:portfolio/widgets/content_wrap.dart';
import 'package:portfolio/widgets/dialog/gallery_dialog.dart';
import 'package:portfolio/widgets/personal_projects_card.dart';
import 'package:url_launcher/url_launcher.dart';

class PersonalSection extends StatelessWidget {
  /// Put on the first in-use project's card, so "See the rebuild" in the
  /// Capstone section can scroll to it. A GlobalKey can only be used once.
  final GlobalKey rebuildKey;

  /// Scrolls the page down to the AI Workflow section (intro pointer).
  final VoidCallback onSeeAiWorkflow;

  const PersonalSection({
    super.key,
    required this.rebuildKey,
    required this.onSeeAiWorkflow,
  });

  @override
  Widget build(BuildContext context) {
    final isMobile = AppLayout.isMobile(context);

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(vertical: AppLayout.sectionPaddingY),
      decoration: BoxDecoration(
        color: AppColors.background,
        border: Border.symmetric(
          horizontal: BorderSide(color: AppColors.border, width: 1),
        ),
      ),

      child: ContentWrap(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("PERSONAL PROJECTS", style: AppText.sectionEyebrow),
            const SizedBox(height: 10),

            Text(
              "Built, and rebuilt, on my own time",
              style: Theme.of(context).textTheme.headlineMedium,
            ),

            const SizedBox(height: 12),

            ConstrainedBox(
              constraints: BoxConstraints(maxWidth: 600),
              child: Text(
                "Each one started as my own design and code, the oldest back in 2023. Since November 2026 I've revisited them with a spec-first Claude Code workflow: one got new features, one was rebuilt from scratch, and the rest got reviewed and polished, with every change checked by me before it's merged. The code is public to read, except Scheducator, which stays private because it's built for one school.",
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ),
            TextButton.icon(
              onPressed: onSeeAiWorkflow,
              iconAlignment: IconAlignment.end,
              icon: const Icon(Icons.arrow_downward, size: 16),
              label: const Text('How that workflow runs'),
              style: TextButton.styleFrom(
                // 48px tall tap target; the theme shrinks buttons to 0.
                minimumSize: const Size(48, 48),
                textStyle: Theme.of(
                  context,
                ).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600),
              ),
            ),

            //*Cards
            const SizedBox(height: 42),

            _projectCards(context),

            //* template strip
            const SizedBox(height: 22),
            Container(
              padding: EdgeInsets.symmetric(vertical: 22, horizontal: 26),
              decoration: BoxDecoration(
                gradient: AppGradients.webStrip,
                border: Border.all(width: 1, color: AppColors.border),
                borderRadius: BorderRadius.circular(AppRadius.card),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 22,
                children: [
                  //?BODY
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Container(
                        width: 42,
                        height: 42,
                        decoration: BoxDecoration(
                          color: AppColors.ink,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Center(
                          child: Icon(
                            Icons.layers,
                            size: 20,
                            color: Colors.white,
                          ),
                        ),
                      ),

                      const SizedBox(width: 16),

                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'DenuBoilerplateCompose — my starter template',
                              style: Theme.of(context).textTheme.bodyMedium
                                  ?.copyWith(
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.ink,
                                  ),
                            ),
                            Text(
                              'Package Structure, Hilt, Room Database, Retrofit, Pagination, Type-safe Navigation, WorkManager, DataStore, Dialogs, and other utilities/helpers, wired up and ready to build on',
                              style: Theme.of(context).textTheme.bodyMedium
                                  ?.copyWith(
                                    color: AppColors.inkSoft,
                                    fontSize: 12.5,
                                  ),
                            ),
                          ],
                        ),
                      ),

                      //? Button for web
                      if (!isMobile)
                        OutlinedButton(
                          onPressed: () {
                            launchUrl(
                              Uri.parse(
                                "https://github.com/denuden/DenuBoilerplateCompose",
                              ),
                            );
                          },
                          child: Text("View template →"),
                        ),
                    ],
                  ),

                  //? Button for mobile
                  if (isMobile)
                    OutlinedButton(
                      onPressed: () {
                        launchUrl(
                          Uri.parse(
                            "https://github.com/denuden/DenuBoilerplateCompose",
                          ),
                        );
                      },
                      child: Text("View template →"),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _projectCards(BuildContext context) {
    final isMobile = AppLayout.isMobile(context);

    final rebuildIndex = personalProjects.indexWhere((p) => p.isInUse);
    final cards = [
      for (final (index, project) in personalProjects.indexed)
        PersonalProjectsCard(
          key: index == rebuildIndex ? rebuildKey : null,
          title: project.title,

          // The card preview only shows pictures; videos play in the gallery.
          numberOfMoreImages:
              project.images.where((asset) => !isVideoAsset(asset)).length - 3,
          numberOfMoreVideos: project.images.where(isVideoAsset).length,
          description: project.summary,
          skills: project.cardSkills,
          isInUse: project.isInUse,
          imageAssets: project.images
              .where((asset) => !isVideoAsset(asset))
              .take(3)
              .toList(),
          onClickViewGallery: () => showGalleryDialog(
            context,
            title: project.title,
            description: project.details,
            skills: project.gallerySkills,
            imageAssets: project.images,
            codeUrl: project.codeUrl,
            creditLabel: project.creditLabel,
            creditUrl: project.creditUrl,
            isWebAsset: project.isWebAsset,
          ),
          onClickViewCode: switch (project.codeUrl) {
            final url? => () => launchUrl(Uri.parse(url)),
            null => null,
          },
        ),
    ];

    if (isMobile) {
      return Column(spacing: 22, children: cards);
    }

    return IntrinsicHeight(
      child: Row(
        spacing: 22,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [for (final card in cards) Expanded(child: card)],
      ),
    );
  }
}
