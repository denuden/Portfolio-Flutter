import 'package:flutter/material.dart';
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
  // (About, Work, Projects, Notable, Web, Skills). Like an HTML `id`:
  // putting the key on a section lets us find it later to scroll to it.
  final List<GlobalKey> _sectionKeys = List.generate(
    linkList.length,
    (_) => GlobalKey(),
  );
  final GlobalKey _footerKey = GlobalKey();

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
      final viewport = context.findRenderObject() as RenderBox?;
      if (viewport == null) return;
      // Measured from the top of the page, so the app bar height is included.
      final line =
          viewport.localToGlobal(Offset.zero).dy +
          _navBarHeight +
          position.viewportDimension * 0.3;
      for (final (index, key) in _sectionKeys.indexed) {
        final box = key.currentContext?.findRenderObject() as RenderBox?;
        if (box == null || !box.attached) continue;
        if (box.localToGlobal(Offset.zero).dy <= line) active = index;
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
            children: [
              //* Hero Section
              ContentWrap(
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

              //* Work Section
              WorkSection(key: _sectionKeys[1]),

              //* Personal Projects Section
              PersonalSection(key: _sectionKeys[2]),

              //*Capstone Project Setion
              CapstoneSection(key: _sectionKeys[3]),

              //* Web site Freelance
              WebSection(key: _sectionKeys[4]),

              //* Skills Section
              SkillsSection(key: _sectionKeys[5]),

              //* Footer Section
              FooterSection(key: _footerKey),
            ],
          ),
        ),
      ),
    );
  }
}
