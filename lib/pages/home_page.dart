import 'package:flutter/material.dart';
import 'package:portfolio/sections/ai_workflow_section.dart';
import 'package:portfolio/sections/capstone_section.dart';
import 'package:portfolio/sections/footer_section.dart';
import 'package:portfolio/sections/hero_section.dart';
import 'package:portfolio/sections/personal_section.dart';
import 'package:portfolio/sections/skills_section.dart';
import 'package:portfolio/sections/web_section.dart';
import 'package:portfolio/sections/work_section.dart';
import 'package:portfolio/theme/theme.dart';
import 'package:portfolio/widgets/content_wrap.dart';
import 'package:portfolio/widgets/nav_bar.dart';
import 'package:portfolio/widgets/nav_drawer.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

/// Height of the nav bar (the Scaffold's appBar).
const _navBarHeight = 72.0;

class _HomePageState extends State<HomePage> {
  final ScrollController _scrollController = ScrollController();
  bool _isNavBarElevated = false;
  int _selectedLinkIndex = 0;

  // One GlobalKey per nav link, in the same order as `linkList`
  // (About, Work, Projects, Notable, AI Workflow, Web, Skills). Like an
  // HTML `id`:
  // putting the key on a section lets us find it later to scroll to it.
  final List<GlobalKey> _sectionKeys = List.generate(
    linkList.length,
    (_) => GlobalKey(),
  );
  final GlobalKey _footerKey = GlobalKey();
  final GlobalKey _rebuildKey = GlobalKey();

  /// True while a nav click is animating the page, so the scroll listener
  /// doesn't flick the highlight through every section on the way.
  bool _isScrollingToLink = false;

  /// Flutter's version of `element.scrollIntoView({ behavior: 'smooth' })`.
  Future<void> _scrollTo(GlobalKey key) async {
    final sectionContext = key.currentContext;
    if (sectionContext == null) return;

    await Scrollable.ensureVisible(
      sectionContext,
      duration: const Duration(milliseconds: 600),
      curve: Curves.easeInOutCubic,
    );
  }

  Future<void> _scrollToRebuild() async {
    setState(() => _selectedLinkIndex = 2); // Projects
    _isScrollingToLink = true;
    try {
      await _scrollTo(_rebuildKey);
    } finally {
      _isScrollingToLink = false;
    }
  }

  Future<void> _onSelectLink(int index) async {
    setState(() => _selectedLinkIndex = index);
    _isScrollingToLink = true;
    try {
      await _scrollTo(_sectionKeys[index]);
    } finally {
      _isScrollingToLink = false;
    }
  }

  void _scrollToContact() => _scrollTo(_footerKey);

  /// Key on the page's Column, so section tops can be measured inside it.
  final GlobalKey _contentKey = GlobalKey();

  /// Top of each section measured from the top of the page content. Measured
  /// once and reused, so a scroll frame only compares numbers. Measured again
  /// when the page height or window size changes (resize, "Show more work").
  List<double>? _sectionTops;
  double? _measuredMaxExtent;
  double? _measuredViewport;

  List<double>? _measureSectionTops() {
    final content =
        _contentKey.currentContext?.findRenderObject() as RenderBox?;
    if (content == null || !content.attached) return null;
    final tops = <double>[];
    for (final key in _sectionKeys) {
      final box = key.currentContext?.findRenderObject() as RenderBox?;
      if (box == null || !box.attached) return null;
      tops.add(box.localToGlobal(Offset.zero, ancestor: content).dy);
    }
    return tops;
  }

  /// Scroll spy: highlights the nav link of the section being read. That is
  /// the last section whose top has passed a line 30% down the viewport,
  /// or the last link once the page is scrolled to the bottom (the Skills
  /// section is too short to ever reach the line on tall screens).
  void _updateSelectedLinkFromScroll() {
    if (_isScrollingToLink || !_scrollController.hasClients) return;
    final position = _scrollController.position;

    var active = 0;
    if (position.pixels >= position.maxScrollExtent - 2) {
      active = _sectionKeys.length - 1;
    } else {
      if (_sectionTops == null ||
          _measuredMaxExtent != position.maxScrollExtent ||
          _measuredViewport != position.viewportDimension) {
        _sectionTops = _measureSectionTops();
        _measuredMaxExtent = position.maxScrollExtent;
        _measuredViewport = position.viewportDimension;
      }
      final tops = _sectionTops;
      if (tops == null) return;
      final line = position.pixels + position.viewportDimension * 0.3;
      for (final (index, top) in tops.indexed) {
        if (top <= line) active = index;
      }
    }

    if (active != _selectedLinkIndex) {
      setState(() => _selectedLinkIndex = active);
    }
  }

  @override
  void initState() {
    super.initState();

    _scrollController.addListener(() {
      _updateSelectedLinkFromScroll();

      final shouldElevate = _scrollController.offset > 12;

      if (shouldElevate == _isNavBarElevated) return;

      setState(() {
        _isNavBarElevated = shouldElevate;
      });
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: NavDrawer(
        selectedIndex: _selectedLinkIndex,
        onSelectLink: _onSelectLink,
        onClickContact: _scrollToContact,
      ),
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(_navBarHeight),
        child:
            //* ======== Nav bar
            NavBar(
              selectedLinkIndex: _selectedLinkIndex,
              isElevated: _isNavBarElevated,
              onSelectLink: _onSelectLink,
              onClickContact: _scrollToContact,
            ),
      ),
      body: SizedBox(
        width: double.infinity,
        child: SingleChildScrollView(
          controller: _scrollController,
          child: Column(
            key: _contentKey,
            children: [
              //* Hero Section
              RepaintBoundary(
                child: ContentWrap(
                  key: _sectionKeys[0],
                  child: Padding(
                    padding: const EdgeInsets.only(
                      top: AppLayout.heroPaddingTop,
                      bottom: AppLayout.heroPaddingBottom,
                    ),
                    child: HeroSection(
                      onViewWork: () => _onSelectLink(1),
                      onGetInTouch: _scrollToContact,
                    ),
                  ),
                ),
              ),

              //* Work Section
              RepaintBoundary(child: WorkSection(key: _sectionKeys[1])),

              //* Personal Projects Section
              RepaintBoundary(
                child: PersonalSection(
                  key: _sectionKeys[2],
                  rebuildKey: _rebuildKey,
                  onSeeAiWorkflow: () => _onSelectLink(4),
                ),
              ),

              //*Capstone Project Setion
              RepaintBoundary(
                child: CapstoneSection(
                  key: _sectionKeys[3],
                  onSeeRebuild: _scrollToRebuild,
                ),
              ),

              //* My AI Workflow (spec-first + Flowboard)
              RepaintBoundary(child: AiWorkflowSection(key: _sectionKeys[4])),

              //* Web site Freelance
              RepaintBoundary(child: WebSection(key: _sectionKeys[5])),

              //* Skills Section
              RepaintBoundary(child: SkillsSection(key: _sectionKeys[6])),

              //* Footer Section
              RepaintBoundary(child: FooterSection(key: _footerKey)),
            ],
          ),
        ),
      ),
    );
  }
}
