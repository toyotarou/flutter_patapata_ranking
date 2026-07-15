import 'dart:math';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'パタパタランキング',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple), useMaterial3: true),
      home: const RankingPage(),
    );
  }
}

// ========== データクラス ==========

class RankingItem {
  final int rank;
  final String title;
  final String artist;

  const RankingItem({required this.rank, required this.title, required this.artist});
}

const double kCardHeight = 64.0;
const double kCardMargin = 8.0;
const int kFlipDurationMs = 450;
const int kFlipDelayMs = 80;

// ダミーデータA（10件）
const List<RankingItem> rankingA = [
  RankingItem(rank: 1, title: 'サマーラブ', artist: 'The Stars'),
  RankingItem(rank: 2, title: 'ミッドナイトブルー', artist: 'Neon Lights'),
  RankingItem(rank: 3, title: '夜明けのメロディ', artist: 'Dawn Project'),
  RankingItem(rank: 4, title: 'ハートビート', artist: 'Pulse Band'),
  RankingItem(rank: 5, title: 'フォーエバーユング', artist: 'Ewig'),
  RankingItem(rank: 6, title: 'シャイニングスター', artist: 'Glow'),
  RankingItem(rank: 7, title: 'ウィンターソング', artist: 'Frost'),
  RankingItem(rank: 8, title: 'ランニング', artist: 'Sprint'),
  RankingItem(rank: 9, title: 'ドリームワールド', artist: 'Dreamers'),
  RankingItem(rank: 10, title: 'グッドナイト', artist: 'Twilight'),
];

// ダミーデータB（10件）
const List<RankingItem> rankingB = [
  RankingItem(rank: 1, title: 'ウィンターソング', artist: 'Frost'),
  RankingItem(rank: 2, title: 'サマーラブ', artist: 'The Stars'),
  RankingItem(rank: 3, title: 'グッドナイト', artist: 'Twilight'),
  RankingItem(rank: 4, title: '夜明けのメロディ', artist: 'Dawn Project'),
  RankingItem(rank: 5, title: 'ランニング', artist: 'Sprint'),
  RankingItem(rank: 6, title: 'ミッドナイトブルー', artist: 'Neon Lights'),
  RankingItem(rank: 7, title: 'ドリームワールド', artist: 'Dreamers'),
  RankingItem(rank: 8, title: 'ハートビート', artist: 'Pulse Band'),
  RankingItem(rank: 9, title: 'フォーエバーユング', artist: 'Ewig'),
  RankingItem(rank: 10, title: 'シャイニングスター', artist: 'Glow'),
];

// ========== 画面 ==========

class RankingPage extends StatefulWidget {
  const RankingPage({super.key});

  @override
  State<RankingPage> createState() => _RankingPageState();
}

class _RankingPageState extends State<RankingPage> {
  int _selectedIndex = 0;
  bool _isAnimating = false;

  List<RankingItem> get _currentRanking => _selectedIndex == 0 ? rankingA : rankingB;

  final List<GlobalKey<_FlipItemState>> _itemKeys = List.generate(10, (_) => GlobalKey<_FlipItemState>());

  Future<void> _switchRanking(int index) async {
    if (_isAnimating || index == _selectedIndex) return;

    final next = index == 0 ? rankingA : rankingB;

    setState(() {
      _isAnimating = true;
      _selectedIndex = index;
    });

    for (int i = 0; i < next.length; i++) {
      await Future.delayed(Duration(milliseconds: i * kFlipDelayMs));
      _itemKeys[i].currentState?.flip(next[i]);
    }

    await Future.delayed(const Duration(milliseconds: kFlipDurationMs + 50));

    setState(() {
      _isAnimating = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1A0A2E),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1A0A2E),
        title: const Text('ベスト10', style: TextStyle(color: Colors.white)),
      ),
      body: Column(
        children: [
          _buildTabButtons(),
          const SizedBox(height: 8),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: _currentRanking.length,
              itemBuilder: (context, index) {
                return FlipItem(key: _itemKeys[index], item: _currentRanking[index]);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTabButtons() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _TabButton(label: 'ランキングA', isSelected: _selectedIndex == 0, onTap: () => _switchRanking(0)),
          const SizedBox(width: 12),
          _TabButton(label: 'ランキングB', isSelected: _selectedIndex == 1, onTap: () => _switchRanking(1)),
        ],
      ),
    );
  }
}

// ========== タブボタン ==========

class _TabButton extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _TabButton({required this.label, required this.isSelected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFFFFD700) : Colors.transparent,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: const Color(0xFFFFD700), width: 1.5),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isSelected ? const Color(0xFF1A0A2E) : const Color(0xFFFFD700),
            fontSize: 13,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}

// ========== FlipItem ==========

class FlipItem extends StatefulWidget {
  final RankingItem item;

  const FlipItem({super.key, required this.item});

  @override
  State<FlipItem> createState() => _FlipItemState();
}

class _FlipItemState extends State<FlipItem> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  late RankingItem _frontItem;
  late RankingItem _backItem;

  @override
  void initState() {
    super.initState();
    _frontItem = widget.item;
    _backItem = widget.item;

    _controller = AnimationController(
      duration: const Duration(milliseconds: kFlipDurationMs),
      vsync: this,
    );

    _animation = Tween<double>(
      begin: 0,
      end: pi,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> flip(RankingItem nextItem) async {
    if (_controller.isAnimating) return;
    setState(() => _backItem = nextItem);
    await _controller.forward(from: 0);
    setState(() => _frontItem = _backItem);
    _controller.reset();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, _) {
        final angle = _animation.value;
        final isFront = angle < pi / 2;
        final displayItem = isFront ? _frontItem : _backItem;
        final rotateAngle = isFront ? angle : angle - pi;

        return Transform(
          alignment: Alignment.center,
          transform: Matrix4.identity()
            ..setEntry(3, 2, 0.001)
            ..rotateX(rotateAngle),
          child: _buildCard(displayItem),
        );
      },
    );
  }

  Widget _buildCard(RankingItem item) {
    return Container(
      height: kCardHeight,
      margin: const EdgeInsets.only(bottom: kCardMargin),
      decoration: BoxDecoration(color: const Color(0xFF2D1B4E), borderRadius: BorderRadius.circular(8)),
      child: ListTile(
        leading: Text(
          '${item.rank}',
          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white),
        ),
        title: Text(item.title, style: const TextStyle(color: Colors.white)),
        subtitle: Text(item.artist, style: TextStyle(color: Colors.white.withValues(alpha: 0.6))),
      ),
    );
  }
}
