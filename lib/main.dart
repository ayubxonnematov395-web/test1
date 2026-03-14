import 'package:flutter/material.dart';

void main() {
  runApp(const FamilyTreeApp());
}

class AppImages {
  static const israel   = 'assets/images/israel.jpg';
  static const chrystal = 'assets/images/chrystal.jpg';
  static const joe      = 'assets/images/joe.jpg';
  static const samuelJ  = 'assets/images/samuel_j.jpg';
  static const bato     = 'assets/images/bato.jpg';
  static const house    = 'assets/images/house.jpg';
}

class AppAvatar extends StatelessWidget {
  final String? assetPath;
  final String? initial;
  final Color bgColor;
  final double radius;

  const AppAvatar({
    super.key,
    this.assetPath,
    this.initial,
    required this.bgColor,
    this.radius = 28,
  });

  @override
  Widget build(BuildContext context) {
    if (assetPath != null) {
      return CircleAvatar(
        radius: radius,
        backgroundColor: bgColor,
        backgroundImage: AssetImage(assetPath!),
        onBackgroundImageError: (_, __) {},
      );
    }
    return CircleAvatar(
      radius: radius,
      backgroundColor: bgColor,
      child: initial != null
          ? Text(initial!,
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: radius * 0.55,
              ))
          : Icon(Icons.person, color: Colors.white, size: radius * 0.9),
    );
  }
}

PreferredSizeWidget _buildAppBar(String title) => AppBar(
      backgroundColor: const Color(0xFFF5F5F8),
      elevation: 0,
      scrolledUnderElevation: 0,
      title: Text(title,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 26)),
      actions: [
        Container(
          margin: const EdgeInsets.only(right: 8),
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: Colors.grey),
          ),
          child: const Text('948 M', style: TextStyle(fontSize: 13)),
        ),
        const Padding(
          padding: EdgeInsets.only(right: 16),
          child: Icon(Icons.person_outline),
        ),
      ],
    );

class AppCard extends StatelessWidget {
  final Widget child;
  final EdgeInsets? margin;
  final EdgeInsets? padding;

  const AppCard({super.key, required this.child, this.margin, this.padding});

  @override
  Widget build(BuildContext context) => Container(
        margin: margin,
        padding: padding ?? const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: const [
            BoxShadow(
              // ✅ withOpacity o'rniga to'g'ridan-to'g'ri Color
              color: Color(0x0D000000),
              blurRadius: 8,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: child,
      );
}

class ImgPlaceholder extends StatelessWidget {
  final double height;
  final double? width;
  const ImgPlaceholder({super.key, required this.height, this.width});

  @override
  Widget build(BuildContext context) => Container(
        height: height,
        width: width,
        decoration: BoxDecoration(
          color: const Color(0xFFEEEEEE),
          borderRadius: BorderRadius.circular(12),
        ),
        child: const Icon(Icons.image_outlined, color: Colors.grey, size: 36),
      );
}

class AppFab extends StatelessWidget {
  final VoidCallback onTap;
  const AppFab({super.key, required this.onTap});

  @override
  Widget build(BuildContext context) => FloatingActionButton(
        onPressed: onTap,
        backgroundColor: const Color(0xFFE8E4FF),
        elevation: 4,
        child: const Icon(Icons.add, color: Color(0xFF6C63FF), size: 28),
      );
}

// ─── APP ───

class FamilyTreeApp extends StatelessWidget {
  const FamilyTreeApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
        title: 'Family Tree',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF6C63FF)),
          useMaterial3: true,
          scaffoldBackgroundColor: const Color(0xFFF5F5F8),
        ),
        home: const MainScreen(),
      );
}

// ─── MAIN SCREEN ───

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _idx = 0;

  final _screens = const [
    StoriesScreen(),
    FamilyTreeScreen(),
    ActivitiesScreen(),
    PeopleScreen(),
  ];

  @override
  Widget build(BuildContext context) => Scaffold(
        body: _screens[_idx],
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: _idx,
          onTap: (i) => setState(() => _idx = i),
          type: BottomNavigationBarType.fixed,
          selectedItemColor: const Color(0xFF6C63FF),
          unselectedItemColor: Colors.grey,
          backgroundColor: Colors.white,
          elevation: 12,
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.menu_book_outlined),
              activeIcon: Icon(Icons.menu_book),
              label: 'Stories',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.people_alt_outlined),
              activeIcon: Icon(Icons.people_alt),
              label: 'Family Tree',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.star_border_rounded),
              activeIcon: Icon(Icons.star_rounded),
              label: 'Activities',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person_outline),
              activeIcon: Icon(Icons.person),
              label: 'People',
            ),
          ],
        ),
      );
}

// ═══════════════════════════════════════
// 1. STORIES
// ═══════════════════════════════════════

class _StoryData {
  final String title, assetPath, location, date, ago;
  const _StoryData({
    required this.title,
    required this.assetPath,
    required this.location,
    required this.date,
    required this.ago,
  });
}

const _stories = [
  _StoryData(
    title: 'bebu tjdieb 4i37vt fjdi73vfbcux73 fjdue',
    assetPath: AppImages.bato,
    location: 'HW6F+RG4, Kokand, Uzbekistan',
    date: '24/02/2026',
    ago: 'Posted: 3d ago',
  ),
  _StoryData(
    title:
        'soiduf gsdfng hsdfg dfg7 s0dfg 9sdf87g 9sd8fug sdfgn sldkfgn.sdkfg/sm/dfg,.sdmf.gm sdfg dfgy dofgnhld fjghd .fgh dfgh fg sgh sfgh',
    assetPath: AppImages.house,
    location: '',
    date: '23/02/2026',
    ago: 'Posted: 4d ago',
  ),
];

class StoriesScreen extends StatelessWidget {
  const StoriesScreen({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        backgroundColor: const Color(0xFFF5F5F8),
        appBar: _buildAppBar('Stories'),
        body: ListView.builder(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 90),
          itemCount: _stories.length,
          itemBuilder: (_, i) => _StoryCard(data: _stories[i]),
        ),
        floatingActionButton: AppFab(onTap: () {}),
      );
}

class _StoryCard extends StatelessWidget {
  final _StoryData data;
  const _StoryCard({super.key, required this.data});

  @override
  Widget build(BuildContext context) => AppCard(
        margin: const EdgeInsets.only(bottom: 14),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(data.title,
              style: const TextStyle(
                  color: Color(0xFF6C63FF),
                  fontWeight: FontWeight.w500,
                  fontSize: 13)),
          const SizedBox(height: 12),
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.asset(
              data.assetPath,
              height: 180,
              width: double.infinity,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => const ImgPlaceholder(height: 180),
            ),
          ),
          if (data.location.isNotEmpty) ...[
            const SizedBox(height: 10),
            Row(children: [
              const Icon(Icons.location_on_outlined, size: 14, color: Colors.grey),
              const SizedBox(width: 4),
              Flexible(
                child: Text(data.location,
                    style: const TextStyle(fontSize: 12, color: Colors.grey),
                    overflow: TextOverflow.ellipsis),
              ),
            ]),
          ],
          const SizedBox(height: 6),
          Row(children: [
            const Icon(Icons.calendar_today_outlined, size: 13, color: Colors.grey),
            const SizedBox(width: 4),
            Text(data.date, style: const TextStyle(fontSize: 12, color: Colors.grey)),
            const SizedBox(width: 14),
            const Icon(Icons.access_time_outlined, size: 13, color: Colors.grey),
            const SizedBox(width: 4),
            Text(data.ago, style: const TextStyle(fontSize: 12, color: Colors.grey)),
          ]),
        ]),
      );
}

// ═══════════════════════════════════════
// 2. FAMILY TREE
// ═══════════════════════════════════════

class FamilyTreeScreen extends StatelessWidget {
  const FamilyTreeScreen({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        backgroundColor: const Color(0xFFF5F5F8),
        appBar: _buildAppBar('Family Tree'),
        body: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 30),
          child: Column(children: [
            Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  const _FtLabel("Father's Side"),
                  const SizedBox(height: 8),
                  _FtSmallCard(
                    name: 'Israel Nero...',
                    years: '1838 - 1934',
                    role: 'Grandfather',
                    assetPath: AppImages.israel,
                    bg: const Color(0xFFD6E8FF),
                  ),
                  const SizedBox(height: 8),
                  _FtSmallCard(
                    name: 'Emeline ...',
                    years: '',
                    role: 'Grandmother',
                    initial: 'E',
                    bg: const Color(0xFFFFD6E8),
                    initBg: const Color(0xFFFF6CA0),
                  ),
                ]),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  const _FtLabel("Mother's Side"),
                  const SizedBox(height: 8),
                  _FtSmallCard(
                    name: 'Samuel K...',
                    years: '1867 - 1935',
                    role: 'Grandfather',
                    initial: 'S',
                    bg: const Color(0xFFD6E8FF),
                    initBg: const Color(0xFF6C9FFF),
                  ),
                  const SizedBox(height: 8),
                  _FtSmallCard(
                    name: 'Gertrude ...',
                    years: '1880 - 1975',
                    role: 'Grandmother',
                    initial: 'G',
                    bg: const Color(0xFFFFD6E8),
                    initBg: const Color(0xFFFF6CA0),
                  ),
                ]),
              ),
            ]),
            const SizedBox(height: 20),
            Row(children: [
              Expanded(
                child: _FtLargeCard(
                  name: 'Samuel Joseph ...',
                  years: '1893 - 1993',
                  role: 'Father',
                  assetPath: AppImages.samuelJ,
                  bg: const Color(0xFFD6E8FF),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _FtLargeCard(
                  name: 'Chrystal Lee Ja...',
                  years: '1907 - 1992',
                  role: 'Mother',
                  assetPath: AppImages.chrystal,
                  bg: const Color(0xFFFFD6E8),
                ),
              ),
            ]),
            const SizedBox(height: 20),
            Center(
              child: SizedBox(
                width: 190,
                child: _FtLargeCard(
                  name: 'Joe Jackson',
                  years: '1928 - 2018',
                  role: '',
                  assetPath: AppImages.joe,
                  bg: const Color(0xFFD6E8FF),
                ),
              ),
            ),
          ]),
        ),
      );
}

class _FtLabel extends StatelessWidget {
  final String text;
  const _FtLabel(this.text);

  @override
  Widget build(BuildContext context) =>
      Text(text, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13));
}

class _FtSmallCard extends StatelessWidget {
  final String name, years, role;
  final String? assetPath, initial;
  final Color bg;
  final Color? initBg;

  const _FtSmallCard({
    required this.name,
    required this.years,
    required this.role,
    required this.bg,
    this.assetPath,
    this.initial,
    this.initBg,
  });

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(12)),
        child: Row(children: [
          AppAvatar(
            assetPath: assetPath,
            initial: initial,
            bgColor: initBg ?? bg,
            radius: 22,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(name,
                  style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13),
                  overflow: TextOverflow.ellipsis),
              if (years.isNotEmpty)
                Text(years, style: const TextStyle(fontSize: 11, color: Colors.black54)),
              Text(role, style: const TextStyle(fontSize: 11, color: Colors.black54)),
            ]),
          ),
        ]),
      );
}

class _FtLargeCard extends StatelessWidget {
  final String name, years, role;
  final String? assetPath;
  final Color bg;

  const _FtLargeCard({
    required this.name,
    required this.years,
    required this.role,
    required this.bg,
    this.assetPath,
  });

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 12),
        decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(20)),
        child: Column(children: [
          AppAvatar(
            assetPath: assetPath,
            bgColor: const Color(0xFFCCCCCC),
            radius: 44,
          ),
          const SizedBox(height: 12),
          Text(name,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
              textAlign: TextAlign.center),
          const SizedBox(height: 4),
          if (years.isNotEmpty)
            Text(years, style: const TextStyle(color: Colors.black54, fontSize: 12)),
          if (role.isNotEmpty)
            Text(role, style: const TextStyle(color: Colors.black54, fontSize: 12)),
        ]),
      );
}

// ═══════════════════════════════════════
// 3. ACTIVITIES
// ═══════════════════════════════════════

enum _ActType { deleted, photo, edit }

class _ActData {
  final String title, person, time;
  final _ActType type;
  final String? assetPath;

  const _ActData({
    required this.title,
    required this.person,
    required this.time,
    required this.type,
    this.assetPath,
  });
}

const _activitiesData = [
  _ActData(
    title: "Emeline Jackson's photo was deleted.",
    person: 'Bagalas',
    time: 'Wed',
    type: _ActType.deleted,
  ),
  _ActData(
    title: "Israel Nero Jackson's photo was updated.",
    person: 'Bagalas',
    time: 'Wed',
    type: _ActType.photo,
    assetPath: AppImages.israel,
  ),
  _ActData(
    title: "Israel Nero Jackson's photo changed.",
    person: 'Bagalas',
    time: 'Wed',
    type: _ActType.edit,
  ),
  _ActData(
    title: "Chrystal Lee Jackson's photo was updated.",
    person: 'Bagalas',
    time: 'Wed',
    type: _ActType.photo,
    assetPath: AppImages.chrystal,
  ),
  _ActData(
    title: "Chrystal Lee Jackson's photo changed.",
    person: 'Bagalas',
    time: 'Wed',
    type: _ActType.edit,
  ),
];

class ActivitiesScreen extends StatelessWidget {
  const ActivitiesScreen({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        backgroundColor: const Color(0xFFF5F5F8),
        appBar: _buildAppBar('Activities'),
        body: ListView.builder(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 30),
          itemCount: _activitiesData.length,
          itemBuilder: (_, i) => _ActCard(data: _activitiesData[i]),
        ),
      );
}

class _ActCard extends StatelessWidget {
  final _ActData data;
  const _ActCard({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    // ✅ switch expression o'rniga oddiy if/else
    IconData icon;
    Color color;
    if (data.type == _ActType.deleted) {
      icon = Icons.delete_outline;
      color = Colors.red;
    } else if (data.type == _ActType.photo) {
      icon = Icons.camera_alt_outlined;
      color = Colors.blue;
    } else {
      icon = Icons.edit_outlined;
      color = Colors.orange;
    }

    return AppCard(
      margin: const EdgeInsets.only(bottom: 12),
      child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(data.title,
                style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
            const SizedBox(height: 8),
            Row(children: [
              Icon(icon, size: 16, color: color),
              const SizedBox(width: 6),
              Text(data.person,
                  style: const TextStyle(fontSize: 13, color: Colors.black54)),
              const Spacer(),
              Text(data.time,
                  style: const TextStyle(fontSize: 13, color: Colors.black38)),
            ]),
          ]),
        ),
        if (data.assetPath != null) ...[
          const SizedBox(width: 12),
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: Image.asset(
              data.assetPath!,
              width: 62,
              height: 62,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) =>
                  const ImgPlaceholder(height: 62, width: 62),
            ),
          ),
        ],
      ]),
    );
  }
}

// ═══════════════════════════════════════
// 4. PEOPLE
// ═══════════════════════════════════════

class _PersonData {
  final String name;
  final String? age, birthDeath, parents, assetPath, initial;

  const _PersonData({
    required this.name,
    this.age,
    this.birthDeath,
    this.parents,
    this.assetPath,
    this.initial,
  });
}

const _peopleData = [
  _PersonData(name: 'Emeline Jackson', birthDeath: 'n/a -', initial: 'E'),
  _PersonData(
    name: 'Israel Nero Jackson',
    age: '96 years old',
    birthDeath: '1838-06-28 - 1934-10-12',
    assetPath: AppImages.israel,
  ),
  _PersonData(
    name: 'Gertrude King',
    age: '95 years old',
    birthDeath: '1880-04-12 - 1975-04',
    initial: 'G',
  ),
  _PersonData(
    name: 'Samuel King',
    age: '67 years old',
    birthDeath: '1867-11-12 - 1935-10-17',
    initial: 'S',
  ),
  _PersonData(
    name: 'Chrystal Lee Jackson',
    age: '85 years old',
    birthDeath: '1907 - 1992',
    parents: 'Samuel King + Gertrude King',
    assetPath: AppImages.chrystal,
  ),
  _PersonData(
    name: 'Samuel Joseph Jackson',
    age: '100 years old',
    birthDeath: '1893-08-12 - 1993-10-31',
    parents: 'Israel Nero Jackson + Emeline Jackson',
    assetPath: AppImages.samuelJ,
  ),
  _PersonData(
    name: 'Prince Screws',
    age: '55 years old',
    birthDeath: '1878-01-11 - 1933-11',
    initial: 'P',
  ),
];

class PeopleScreen extends StatefulWidget {
  const PeopleScreen({super.key});

  @override
  State<PeopleScreen> createState() => _PeopleScreenState();
}

class _PeopleScreenState extends State<PeopleScreen> {
  String _q = '';

  @override
  Widget build(BuildContext context) {
    final list = _peopleData
        .where((p) => p.name.toLowerCase().contains(_q.toLowerCase()))
        .toList();

    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F8),
      appBar: _buildAppBar('People'),
      body: Column(children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
          child: Row(children: [
            Expanded(
              child: TextField(
                onChanged: (v) => setState(() => _q = v),
                decoration: InputDecoration(
                  hintText: 'Type name...',
                  hintStyle: const TextStyle(color: Colors.grey),
                  prefixIcon: const Icon(Icons.search, color: Colors.grey),
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: BorderSide.none,
                  ),
                  contentPadding: const EdgeInsets.symmetric(vertical: 12),
                ),
              ),
            ),
            const SizedBox(width: 10),
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.grey),
              ),
              child: IconButton(
                icon: const Icon(Icons.filter_list),
                onPressed: () {},
              ),
            ),
          ]),
        ),
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 90),
            itemCount: list.length,
            itemBuilder: (_, i) => _PersonCard(data: list[i]),
          ),
        ),
      ]),
      floatingActionButton: AppFab(onTap: () {}),
    );
  }
}

class _PersonCard extends StatelessWidget {
  final _PersonData data;
  const _PersonCard({super.key, required this.data});

  @override
  Widget build(BuildContext context) => AppCard(
        margin: const EdgeInsets.only(bottom: 10),
        child: Row(children: [
          AppAvatar(
            assetPath: data.assetPath,
            initial: data.initial,
            bgColor: const Color(0xFFEEEEFF),
            radius: 28,
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(data.name,
                  style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 15)),
              const SizedBox(height: 4),
              Row(children: [
                if (data.age != null) ...[
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                    decoration: BoxDecoration(
                      color: const Color(0xFFEEEEFF),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(data.age!,
                        style: const TextStyle(
                            fontSize: 11, color: Color(0xFF6C63FF))),
                  ),
                  const SizedBox(width: 6),
                ],
                if (data.birthDeath != null)
                  Flexible(
                    child: Text(data.birthDeath!,
                        style: const TextStyle(fontSize: 12, color: Colors.black54),
                        overflow: TextOverflow.ellipsis),
                  ),
              ]),
              if (data.parents != null) ...[
                const SizedBox(height: 2),
                Text(data.parents!,
                    style: const TextStyle(fontSize: 12, color: Colors.black45)),
              ],
              const SizedBox(height: 2),
              const Text('+',
                  style: TextStyle(fontSize: 16, color: Color(0xFF6C63FF))),
            ]),
          ),
        ]),
      );
}