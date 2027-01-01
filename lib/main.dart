import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

const navy = Color(0xFF101B35), blue = Color(0xFF3478F6), mist = Color(0xFFF5F7FB);

// EDIT THESE:
const playStoreUrl = ''; // Google Play link, when Blue Life is published
const apkUrl = 'https://github.com/clairebluu/bluelife-site/releases/download/v1.0.0/bluelife.apk'; // direct link to bluelife.apk (GitHub Release)
const appVersion = '1.0.0';
const apkSha256 = '9E7422B780D21FFBAC6EADB4420611738C71A9951B1A6A6726DB8ADAB165042B'; // optional checksum
const klairexUrl = 'https://clairebluu.github.io/Klairex-Technologies/'; // Klairex website address, once deployed
const contactEmail = 'bluelifekt@gmail.com';
const contactPhone = '+234 805 455 4137';

const features = [
  ('Habits', 'Build routines you can stick to.'), ('Tasks', 'Plan and organize your day.'),
  ('Affirmations', 'Start with positive thoughts.'), ('Goals and progress', 'Set goals and see how far you have come.'),
  ('Mood tracker', 'Notice how you feel over time.'), ('Journal and gratitude', 'Reflect and write things down.'),
  ('Notifications', 'Gentle reminders when you need them.'), ('Profile and settings', 'Make the app your own.'),
];
const faqs = [
  ('What is Blue Life?', 'An all-in-one wellness and productivity companion for habits, planning, mood and reflection.'),
  ('Who is it for?', 'Anyone who wants to improve habits, productivity, personal organization and everyday well-being.'),
  ('Is it available to download?', apkUrl == '' ? 'Not yet. Blue Life is in development, and the download link will appear on this page when it is available.' : 'Android users can download it directly from the Download section of this page. It is not on Google Play or the App Store yet.'),
  ('Who makes Blue Life?', 'Blue Life is the first product from Klairex Technologies Ltd.'),
];

void main() => runApp(const BlueLifeApp());

class BlueLifeApp extends StatelessWidget {
  const BlueLifeApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(title: 'Blue Life', debugShowCheckedModeBanner: false,
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: blue, scaffoldBackgroundColor: Colors.white), home: const Home());
}

Future<void> open(String url) => launchUrl(Uri.parse(url), webOnlyWindowName: '_self');

class Home extends StatefulWidget {
  const Home({super.key});
  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  final _f = GlobalKey(), _q = GlobalKey(), _d = GlobalKey();
  void _go(GlobalKey k) => Scrollable.ensureVisible(k.currentContext!, duration: const Duration(milliseconds: 400), curve: Curves.easeOut);

  Widget sec(Widget child, {Color? color, bool dark = false, Key? key}) => Container(key: key, width: double.infinity, color: color, padding: const EdgeInsets.symmetric(vertical: 72),
      child: Center(child: ConstrainedBox(constraints: const BoxConstraints(maxWidth: 1050), child: Padding(padding: const EdgeInsets.symmetric(horizontal: 24),
          child: DefaultTextStyle.merge(style: TextStyle(color: dark ? Colors.white : navy), child: child)))));

  @override
  Widget build(BuildContext c) {
    final w = MediaQuery.sizeOf(c).width;
    final big = TextStyle(fontSize: w < 700 ? 34 : 54, fontWeight: FontWeight.w800, height: 1.1);
    final h2 = TextStyle(fontSize: w < 700 ? 26 : 34, fontWeight: FontWeight.w700);
    const sub = TextStyle(fontSize: 17, height: 1.6, color: Color(0xFF64748B));
    final btn = FilledButton.styleFrom(backgroundColor: blue, padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 18));
    return Scaffold(
      appBar: AppBar(backgroundColor: navy, foregroundColor: Colors.white, surfaceTintColor: navy, titleSpacing: 24,
          title: Row(mainAxisSize: MainAxisSize.min, children: [Image.asset('assets/bluelife_logo.png', height: 34), const SizedBox(width: 10), const Text('Blue Life', style: TextStyle(fontWeight: FontWeight.bold))]),
          actions: [if (w >= 700) ...[TextButton(onPressed: () => _go(_f), child: const Text('Features', style: TextStyle(color: Colors.white70))),
            TextButton(onPressed: () => _go(_q), child: const Text('FAQ', style: TextStyle(color: Colors.white70))), TextButton(onPressed: () => _go(_d), child: const Text('Download', style: TextStyle(color: Colors.white70)))], const SizedBox(width: 16)]),
      body: SingleChildScrollView(child: Column(children: [
        sec(dark: true, color: navy, Wrap(spacing: 48, runSpacing: 32, crossAxisAlignment: WrapCrossAlignment.center, children: [
          SizedBox(width: 520, child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            const Text('A KLAIREX PRODUCT', style: TextStyle(color: blue, letterSpacing: 3, fontWeight: FontWeight.w600)), const SizedBox(height: 14),
            Text('Build better days. Create a better life.', style: big), const SizedBox(height: 18),
            const Text('Blue Life is an all-in-one wellness and productivity companion designed to help you build better habits, organize your day, track your progress and live a more balanced life.', style: TextStyle(fontSize: 17, height: 1.6, color: Colors.white70)),
            const SizedBox(height: 28), FilledButton(onPressed: () => _go(_d), style: btn, child: const Text('Get Blue Life'))])),
          const Phone()])),
        sec(key: _f, Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('Everything for a more balanced day', style: h2), const SizedBox(height: 28),
          Wrap(spacing: 18, runSpacing: 18, children: [for (final f in features) SizedBox(width: 235, child: Card(elevation: 0, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16), side: const BorderSide(color: Color(0xFFE2E8F0))),
            child: Padding(padding: const EdgeInsets.all(20), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(f.$1, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)), const SizedBox(height: 6), Text(f.$2, style: const TextStyle(color: Color(0xFF64748B)))]))))])])),
        sec(color: mist, Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('Benefits', style: h2), const SizedBox(height: 14),
          const Text('•  Build habits that last\n•  Keep your daily plans in one place\n•  See your progress over time\n•  Reflect with mood tracking and journaling', style: TextStyle(fontSize: 16, height: 1.9))])),
        sec(key: _q, Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('Frequently asked questions', style: h2), const SizedBox(height: 14),
          for (final q in faqs) ExpansionTile(title: Text(q.$1, style: const TextStyle(fontWeight: FontWeight.w600)), childrenPadding: const EdgeInsets.all(16), expandedAlignment: Alignment.centerLeft, children: [Text(q.$2, style: sub)])])),
        sec(key: _d, dark: true, color: navy, Column(children: [Text('Download', style: h2), const SizedBox(height: 14),
          if (apkUrl.isEmpty && playStoreUrl.isEmpty)
            const Text('Blue Life is currently in development. The download link will appear here once it is available.', style: TextStyle(color: Colors.white70), textAlign: TextAlign.center),
          if (playStoreUrl.isNotEmpty) FilledButton(onPressed: () => open(playStoreUrl), style: btn, child: const Text('Get it on Google Play')),
          if (apkUrl.isNotEmpty) ...[
            FilledButton.icon(onPressed: () => open(apkUrl), icon: const Icon(Icons.android), label: const Text('Download for Android (v$appVersion)'), style: btn),
            const SizedBox(height: 20),
            const SizedBox(width: 560, child: Text('Direct download. Blue Life is not on Google Play or the App Store yet.\n1. Tap the button, then open the downloaded file.\n2. If asked, allow installs from your browser ("Install unknown apps").\n3. Tap Install. Your phone may show a security warning because the app is not from a store.\niPhone version: coming later.',
                style: TextStyle(color: Colors.white70, height: 1.7), textAlign: TextAlign.center)),
            if (apkSha256.isNotEmpty) const Padding(padding: EdgeInsets.only(top: 12), child: SelectableText('SHA-256: $apkSha256', style: TextStyle(color: Colors.white38, fontSize: 12))),
          ]])),
        Container(width: double.infinity, color: const Color(0xFF0A1226), padding: const EdgeInsets.all(28), child: Wrap(alignment: WrapAlignment.spaceBetween, spacing: 20, runSpacing: 10, children: [
          const Text('© 2026 Klairex Technologies Ltd. All rights reserved.', style: TextStyle(color: Colors.white54, fontSize: 13)),
          const Text('Contact: $contactEmail  |  $contactPhone', style: TextStyle(color: Colors.white54, fontSize: 13)),
          if (klairexUrl.isNotEmpty) InkWell(onTap: () => open(klairexUrl), child: const Text('A Klairex Technologies product', style: TextStyle(color: blue, fontSize: 13)))])),
      ])),
    );
  }
}

class Phone extends StatelessWidget {
  const Phone({super.key});
  @override
  Widget build(BuildContext c) => Semantics(label: 'Illustration of the Blue Life app interface', child: Container(width: 230, padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(color: const Color(0xFF1B2850), borderRadius: BorderRadius.circular(36)),
      child: Container(padding: const EdgeInsets.all(16), decoration: BoxDecoration(color: mist, borderRadius: BorderRadius.circular(28)),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            const Text('Today', style: TextStyle(fontSize: 12, color: Colors.grey)), const Text('Build better days', style: TextStyle(fontWeight: FontWeight.bold, color: navy)),
            for (final h in ['Morning routine', 'Drink water', 'Gratitude journal'])
              Container(margin: const EdgeInsets.only(top: 10), padding: const EdgeInsets.all(12), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
                  child: Row(children: [const Icon(Icons.circle, size: 14, color: blue), const SizedBox(width: 10), Text(h, style: const TextStyle(color: navy, fontSize: 13))])),
            const SizedBox(height: 14), const LinearProgressIndicator(value: .66, color: blue, backgroundColor: Color(0xFFE2E8F0)),
            const SizedBox(height: 8), const Text('Illustrative mockup', style: TextStyle(fontSize: 11, color: Colors.grey)), const SizedBox(height: 24)]))));
}
