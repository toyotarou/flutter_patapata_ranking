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
const int kFlipDurationMs = 300;
const int kFlipDelayMs = 50;

// ダミーデータA（18件）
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
  RankingItem(rank: 11, title: 'スターダスト', artist: 'Comet'),
  RankingItem(rank: 12, title: 'レインドロップス', artist: 'Shower'),
  RankingItem(rank: 13, title: 'ネオンサイン', artist: 'City Lights'),
  RankingItem(rank: 14, title: 'トワイライト', artist: 'Dusk'),
  RankingItem(rank: 15, title: 'モーニングデュー', artist: 'Aurora'),
  RankingItem(rank: 16, title: 'サイレントムーン', artist: 'Luna'),
  RankingItem(rank: 17, title: 'エコーズ', artist: 'Resonance'),
  RankingItem(rank: 18, title: 'ホライズン', artist: 'Skyline'),
];

// ダミーデータB（12件）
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
  RankingItem(rank: 11, title: 'スターダスト', artist: 'Comet'),
  RankingItem(rank: 12, title: 'ネオンサイン', artist: 'City Lights'),
];

// ========== 画面 ==========

class RankingPage extends StatefulWidget {
  const RankingPage({super.key});

  @override
  State<RankingPage> createState() => _RankingPageState();
}

class _RankingPageState extends State<RankingPage> {
  static const int _maxCount = 18;
  static const double _slotHeight = kCardHeight + kCardMargin;

  int _selectedIndex = 0;
  bool _isAnimating = false;
  late List<RankingItem?> _slots;

  final List<GlobalKey<_FlipSlotState>> _slotKeys = List.generate(_maxCount, (_) => GlobalKey<_FlipSlotState>());

  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _slots = _buildSlots(rankingA);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  List<RankingItem?> _buildSlots(List<RankingItem> ranking) {
    return List.generate(_maxCount, (i) => i < ranking.length ? ranking[i] : null);
  }

  Future<void> _switchRanking(int index) async {
    if (_isAnimating || index == _selectedIndex) return;

    final nextRanking = index == 0 ? rankingA : rankingB;
    final nextSlots = _buildSlots(nextRanking);

    // ボタンを押したら先頭に戻す
    if (_scrollController.hasClients) {
      _scrollController.jumpTo(0);
    }

    setState(() {
      _isAnimating = true;
      _selectedIndex = index;
    });

    // 画面に収まる枚数を取得
    final viewportHeight = _scrollController.hasClients ? _scrollController.position.viewportDimension : 600.0;
    final visibleCount = (viewportHeight / _slotHeight).floor();

    for (int i = 0; i < _maxCount; i++) {
      await Future.delayed(Duration(milliseconds: i * kFlipDelayMs));
      _slotKeys[i].currentState?.flip(nextSlots[i]);

      // 画面外に出るタイミングでスクロール追従
      if (i >= visibleCount - 1 && _scrollController.hasClients) {
        final targetOffset = (i - visibleCount + 2) * _slotHeight;
        final maxOffset = _scrollController.position.maxScrollExtent;
        _scrollController.animateTo(
          targetOffset.clamp(0.0, maxOffset),
          duration: Duration(milliseconds: kFlipDelayMs + 20),
          curve: Curves.easeOut,
        );
      }
    }

    // SizeTransition も含めて完了待機
    await Future.delayed(const Duration(milliseconds: kFlipDurationMs + 350));

    // SizeTransition完了後に改めて末尾までスクロール（見切れ防止）
    if (_scrollController.hasClients) {
      final maxOffset = _scrollController.position.maxScrollExtent;
      if (_scrollController.offset < maxOffset) {
        await _scrollController.animateTo(
          maxOffset,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    }

    setState(() {
      _slots = nextSlots;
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
              controller: _scrollController,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: _maxCount,
              itemBuilder: (context, index) {
                return FlipSlot(key: _slotKeys[index], item: _slots[index]);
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

// ========== FlipSlot ==========

class FlipSlot extends StatefulWidget {
  final RankingItem? item;

  const FlipSlot({super.key, required this.item});

  @override
  State<FlipSlot> createState() => _FlipSlotState();
}

class _FlipSlotState extends State<FlipSlot> with TickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  late AnimationController _sizeController;
  late Animation<double> _sizeAnimation;

  RankingItem? _frontItem;
  RankingItem? _backItem;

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

    _sizeController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
      value: widget.item != null ? 1.0 : 0.0,
    );
    _sizeAnimation = CurvedAnimation(parent: _sizeController, curve: Curves.easeInOut);
  }

  @override
  void dispose() {
    _controller.dispose();
    _sizeController.dispose();
    super.dispose();
  }

  Future<void> flip(RankingItem? nextItem) async {
    if (_controller.isAnimating) return;

    final bool currentHasItem = _frontItem != null;
    final bool nextHasItem = nextItem != null;

    // 空 → 内容あり: 高さを広げてからパタパタ
    if (!currentHasItem && nextHasItem) {
      setState(() => _backItem = nextItem);
      await _sizeController.forward();
      await _doFlip(nextItem);
      return;
    }

    // 内容あり → 空: パタパタしてから縮む
    if (currentHasItem && !nextHasItem) {
      await _doFlip(null);
      await _sizeController.reverse();
      return;
    }

    // 内容あり → 内容あり: 普通にパタパタ
    if (currentHasItem && nextHasItem) {
      await _doFlip(nextItem);
      return;
    }

    // 空 → 空: 何もしない
  }

  Future<void> _doFlip(RankingItem? nextItem) async {
    setState(() => _backItem = nextItem);
    await _controller.forward(from: 0);
    setState(() => _frontItem = _backItem);
    _controller.reset();
  }

  @override
  Widget build(BuildContext context) {
    return SizeTransition(
      sizeFactor: _sizeAnimation,
      axisAlignment: -1.0,
      child: Padding(
        padding: const EdgeInsets.only(bottom: kCardMargin),
        child: AnimatedBuilder(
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
        ),
      ),
    );
  }

  Widget _buildCard(RankingItem? item) {
    if (item == null) {
      return Container(
        height: kCardHeight,
        decoration: BoxDecoration(
          color: const Color(0xFF2D1B4E).withValues(alpha: 0.3),
          borderRadius: BorderRadius.circular(8),
        ),
      );
    }

    return Container(
      height: kCardHeight,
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
