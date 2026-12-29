part of 'main.dart';

const kInk = Color(0xFFF4F3F8);

const kPaper = Color(0xFF0C0B0F);

const kHead = Color(0xFF2A2238);

const kYel = Color(0xFFFFA24A);

const kMute = Color(0xFFB9B8C4);

const kLine = Color(0xFF34333D);

const kCard = Color(0xFF1C1B22);

const kOnAccent = Color(0xFF160F1F);

const kGrad = LinearGradient(colors: [Color(0xFF8B7BFF), Color(0xFFFF6B6B), Color(0xFFFFA24A)]);

Widget iconBox(Widget child, Color bg, double s) => Container(
      width: s,
      height: s,
      decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(s * .3)),
      child: Center(child: child),
    );

class Hdr extends StatelessWidget {
  final String title, sub;
  final IconData icon;
  final bool back;
  final Widget? trailing;
  const Hdr(this.title, this.sub, this.icon, {super.key, this.back = true, this.trailing});
  @override
  Widget build(BuildContext c) {
    final top = MediaQuery.of(c).padding.top;
    return Container(
      padding: EdgeInsets.fromLTRB(20, top + 14, 20, 18),
      decoration: const BoxDecoration(color: kHead, borderRadius: BorderRadius.vertical(bottom: Radius.circular(28))),
      child: Row(children: [
        if (back)
          Material(
            color: kCard,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14), side: const BorderSide(color: kLine)),
            child: InkWell(
              borderRadius: BorderRadius.circular(14),
              onTap: () => Navigator.maybePop(c),
              child: const SizedBox(width: 44, height: 44, child: Icon(Icons.arrow_forward_rounded, color: kInk)),
            ),
          )
        else
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(color: kCard, borderRadius: BorderRadius.circular(14)),
            child: const Icon(Icons.bolt, color: kYel, size: 26),
          ),
        const SizedBox(width: 14),
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(title, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w800, color: kInk, height: 1.3)),
            const SizedBox(height: 2),
            Text(sub, style: const TextStyle(fontSize: 13.5, color: Color(0xFFB9B8C4))),
          ]),
        ),
        const SizedBox(width: 10),
        trailing ?? Container(width: 44, height: 44, decoration: const BoxDecoration(color: kCard, shape: BoxShape.circle), child: Icon(icon, color: kInk)),
      ]),
    );
  }
}

