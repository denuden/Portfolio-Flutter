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

  /// Flutter's version of `element.scrollIntoView({ behavior: 'smooth' })`.
  void _scrollTo(GlobalKey key) {
    final sectionContext = key.currentContext;
    if (sectionContext == null) return;

    Scrollable.ensureVisible(
      sectionContext,
      duration: const Duration(milliseconds: 600),
      curve: Curves.easeInOutCubic,
    );
  }

  void _onSelectLink(int index) {
    setState(() => _selectedLinkIndex = index);
    _scrollTo(_sectionKeys[index]);
  }

  void _scrollToContact() => _scrollTo(_footerKey);
  @override
  void initState() {
    super.initState();

    _scrollController.addListener(() {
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
        preferredSize: Size.fromHeight(72),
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
