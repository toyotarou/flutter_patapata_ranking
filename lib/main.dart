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

// ダミーデータ（10件）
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

// ========== 画面 ==========

class RankingPage extends StatelessWidget {
  const RankingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('ベスト10')),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: rankingA.length,
        itemBuilder: (context, index) {
          final item = rankingA[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 8),
            child: ListTile(
              leading: Text('${item.rank}', style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              title: Text(item.title),
              subtitle: Text(item.artist),
            ),
          );
        },
      ),
    );
  }
}

// import 'dart:math';
// import 'package:flutter/material.dart';
//
// void main() {
//   runApp(const MyApp());
// }
//
// class MyApp extends StatelessWidget {
//   const MyApp({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'ベストテン風ランキング',
//       theme: ThemeData(colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple), useMaterial3: true),
//       home: const RankingPage(),
//     );
//   }
// }
//
// // ========== データ ==========
//
// class RankingItem {
//   final int rank;
//   final String title;
//   final String artist;
//   final String points;
//
//   const RankingItem({required this.rank, required this.title, required this.artist, required this.points});
// }
//
// // ボタンA: 18件
// const List<RankingItem> rankingA = [
//   RankingItem(rank: 1, title: 'サマーラブ', artist: 'The Stars', points: '423pt'),
//   RankingItem(rank: 2, title: 'ミッドナイトブルー', artist: 'Neon Lights', points: '389pt'),
//   RankingItem(rank: 3, title: '夜明けのメロディ', artist: 'Dawn Project', points: '351pt'),
//   RankingItem(rank: 4, title: 'ハートビート', artist: 'Pulse Band', points: '312pt'),
//   RankingItem(rank: 5, title: 'フォーエバーユング', artist: 'Ewig', points: '290pt'),
//   RankingItem(rank: 6, title: 'シャイニングスター', artist: 'Glow', points: '267pt'),
//   RankingItem(rank: 7, title: 'ウィンターソング', artist: 'Frost', points: '241pt'),
//   RankingItem(rank: 8, title: 'ランニング', artist: 'Sprint', points: '215pt'),
//   RankingItem(rank: 9, title: 'ドリームワールド', artist: 'Dreamers', points: '189pt'),
//   RankingItem(rank: 10, title: 'グッドナイト', artist: 'Twilight', points: '162pt'),
//   RankingItem(rank: 11, title: 'スターダスト', artist: 'Comet', points: '148pt'),
//   RankingItem(rank: 12, title: 'レインドロップス', artist: 'Shower', points: '135pt'),
//   RankingItem(rank: 13, title: 'ネオンサイン', artist: 'City Lights', points: '121pt'),
//   RankingItem(rank: 14, title: 'トワイライト', artist: 'Dusk', points: '109pt'),
//   RankingItem(rank: 15, title: 'モーニングデュー', artist: 'Aurora', points: '97pt'),
//   RankingItem(rank: 16, title: 'サイレントムーン', artist: 'Luna', points: '85pt'),
//   RankingItem(rank: 17, title: 'エコーズ', artist: 'Resonance', points: '74pt'),
//   RankingItem(rank: 18, title: 'ホライズン', artist: 'Skyline', points: '62pt'),
// ];
//
// // ボタンB: 12件
// const List<RankingItem> rankingB = [
//   RankingItem(rank: 1, title: 'ウィンターソング', artist: 'Frost', points: '501pt'),
//   RankingItem(rank: 2, title: 'サマーラブ', artist: 'The Stars', points: '478pt'),
//   RankingItem(rank: 3, title: 'グッドナイト', artist: 'Twilight', points: '430pt'),
//   RankingItem(rank: 4, title: '夜明けのメロディ', artist: 'Dawn Project', points: '398pt'),
//   RankingItem(rank: 5, title: 'ランニング', artist: 'Sprint', points: '371pt'),
//   RankingItem(rank: 6, title: 'ミッドナイトブルー', artist: 'Neon Lights', points: '345pt'),
//   RankingItem(rank: 7, title: 'ドリームワールド', artist: 'Dreamers', points: '312pt'),
//   RankingItem(rank: 8, title: 'ハートビート', artist: 'Pulse Band', points: '289pt'),
//   RankingItem(rank: 9, title: 'フォーエバーユング', artist: 'Ewig', points: '250pt'),
//   RankingItem(rank: 10, title: 'シャイニングスター', artist: 'Glow', points: '211pt'),
//   RankingItem(rank: 11, title: 'スターダスト', artist: 'Comet', points: '185pt'),
//   RankingItem(rank: 12, title: 'ネオンサイン', artist: 'City Lights', points: '160pt'),
// ];
//
// // ========== 定数 ==========
//
// const double kCardHeight = 64.0;
// const double kCardMargin = 6.0;
// const int kFlipDurationMs = 450;
// const int kFlipDelayMs = 80;
//
// // ========== RankingPage ==========
//
// class RankingPage extends StatefulWidget {
//   const RankingPage({super.key});
//
//   @override
//   State<RankingPage> createState() => _RankingPageState();
// }
//
// class _RankingPageState extends State<RankingPage> {
//   // 最大件数（A=18件 が最大）
//   static const int _maxCount = 18;
//
//   // 現在表示中のスロット（null = 空欄スロット）
//   late List<RankingItem?> _slots;
//
//   bool _isAnimating = false;
//   int _selectedIndex = 0;
//
//   // スロット分のキーを固定で持つ
//   final List<GlobalKey<_FlipSlotState>> _slotKeys = List.generate(_maxCount, (_) => GlobalKey<_FlipSlotState>());
//
//   final ScrollController _scrollController = ScrollController();
//
//   // 1スロットの高さ（カード + マージン）
//   static const double _slotHeight = kCardHeight + kCardMargin;
//
//   @override
//   void initState() {
//     super.initState();
//     // 初期表示: A（18件）
//     _slots = _buildSlots(rankingA);
//   }
//
//   @override
//   void dispose() {
//     _scrollController.dispose();
//     super.dispose();
//   }
//
//   // ランキングリストを最大件数分のスロット配列に変換（足りない分は null）
//   List<RankingItem?> _buildSlots(List<RankingItem> ranking) {
//     return List.generate(_maxCount, (i) => i < ranking.length ? ranking[i] : null);
//   }
//
//   Future<void> _switchRanking(int index) async {
//     if (_isAnimating || index == _selectedIndex) return;
//
//     final nextRanking = index == 0 ? rankingA : rankingB;
//     final nextSlots = _buildSlots(nextRanking);
//
//     // スクロール位置をリセットして先頭から見せる
//     if (_scrollController.hasClients) {
//       _scrollController.jumpTo(0);
//     }
//
//     setState(() {
//       _isAnimating = true;
//       _selectedIndex = index;
//     });
//
//     // ListViewの表示可能領域（おおよそ）を取得
//     final viewportHeight = _scrollController.hasClients ? _scrollController.position.viewportDimension : 600.0;
//
//     // 画面に収まる枚数（切り捨て）
//     final visibleCount = (viewportHeight / _slotHeight).floor();
//
//     // 全スロット分（18個）を上から順にフリップ発火
//     for (int i = 0; i < _maxCount; i++) {
//       await Future.delayed(Duration(milliseconds: i * kFlipDelayMs));
//       _slotKeys[i].currentState?.flip(nextSlots[i]);
//
//       // 画面外に出るアイテムのフリップ開始に合わせてスクロール追従
//       if (i >= visibleCount - 1 && _scrollController.hasClients) {
//         final targetOffset = (i - visibleCount + 2) * _slotHeight;
//         // maxScrollExtent はSizeTransition途中は小さいので計算値も使う
//         final maxOffset = _scrollController.position.maxScrollExtent;
//         _scrollController.animateTo(
//           targetOffset.clamp(0.0, maxOffset),
//           duration: Duration(milliseconds: kFlipDelayMs + 20),
//           curve: Curves.easeOut,
//         );
//       }
//     }
//
//     // 最後のフリップ＋SizeTransition完了まで待機
//     await Future.delayed(const Duration(milliseconds: kFlipDurationMs + 350));
//
//     // SizeTransition完了後に改めて末尾までスクロール（見切れ防止）
//     if (_scrollController.hasClients) {
//       final maxOffset = _scrollController.position.maxScrollExtent;
//       if (_scrollController.offset < maxOffset) {
//         await _scrollController.animateTo(
//           maxOffset,
//           duration: const Duration(milliseconds: 300),
//           curve: Curves.easeOut,
//         );
//       }
//     }
//
//     setState(() {
//       _slots = nextSlots;
//       _isAnimating = false;
//     });
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xFF1A0A2E),
//       body: SafeArea(
//         child: Column(
//           children: [
//             _buildHeader(),
//             _buildTabButtons(),
//             const SizedBox(height: 8),
//             Expanded(
//               child: ListView.builder(
//                 controller: _scrollController,
//                 padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
//                 itemCount: _maxCount,
//                 itemBuilder: (context, index) {
//                   return FlipSlot(key: _slotKeys[index], item: _slots[index]);
//                 },
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   Widget _buildHeader() {
//     final label = _selectedIndex == 0 ? 'BEST 18' : 'BEST 12';
//     return Container(
//       padding: const EdgeInsets.symmetric(vertical: 20),
//       child: Column(
//         children: [
//           Text(
//             '🎵 $label',
//             style: const TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.bold, letterSpacing: 4),
//           ),
//           const SizedBox(height: 4),
//           const Text('Weekly Ranking', style: TextStyle(color: Color(0xFFFFD700), fontSize: 13, letterSpacing: 2)),
//         ],
//       ),
//     );
//   }
//
//   Widget _buildTabButtons() {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.center,
//       children: [
//         _TabButton(label: 'ボタンA（18件）', isSelected: _selectedIndex == 0, onTap: () => _switchRanking(0)),
//         const SizedBox(width: 12),
//         _TabButton(label: 'ボタンB（12件）', isSelected: _selectedIndex == 1, onTap: () => _switchRanking(1)),
//       ],
//     );
//   }
// }
//
// // ========== タブボタン ==========
//
// class _TabButton extends StatelessWidget {
//   final String label;
//   final bool isSelected;
//   final VoidCallback onTap;
//
//   const _TabButton({required this.label, required this.isSelected, required this.onTap});
//
//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTap: onTap,
//       child: AnimatedContainer(
//         duration: const Duration(milliseconds: 200),
//         padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
//         decoration: BoxDecoration(
//           color: isSelected ? const Color(0xFFFFD700) : Colors.transparent,
//           borderRadius: BorderRadius.circular(24),
//           border: Border.all(color: const Color(0xFFFFD700), width: 1.5),
//         ),
//         child: Text(
//           label,
//           style: TextStyle(
//             color: isSelected ? const Color(0xFF1A0A2E) : const Color(0xFFFFD700),
//             fontSize: 13,
//             fontWeight: FontWeight.bold,
//           ),
//         ),
//       ),
//     );
//   }
// }
//
// // ========== FlipSlot ==========
// // 1スロット = パタパタ回転 + 高さアニメーション（null時に縮む）
//
// class FlipSlot extends StatefulWidget {
//   final RankingItem? item;
//
//   const FlipSlot({super.key, required this.item});
//
//   @override
//   State<FlipSlot> createState() => _FlipSlotState();
// }
//
// class _FlipSlotState extends State<FlipSlot> with TickerProviderStateMixin {
//   // パタパタ回転用
//   late AnimationController _flipController;
//   late Animation<double> _flipAnimation;
//
//   // 高さ伸縮用（null⇔内容の切り替え時）
//   late AnimationController _sizeController;
//   late Animation<double> _sizeAnimation;
//
//   RankingItem? _frontItem; // 現在表示中
//   RankingItem? _backItem; // 次のデータ
//
//   @override
//   void initState() {
//     super.initState();
//     _frontItem = widget.item;
//     _backItem = widget.item;
//
//     _flipController = AnimationController(
//       duration: const Duration(milliseconds: kFlipDurationMs),
//       vsync: this,
//     );
//     _flipAnimation = Tween<double>(
//       begin: 0,
//       end: pi,
//     ).animate(CurvedAnimation(parent: _flipController, curve: Curves.easeInOut));
//
//     _sizeController = AnimationController(
//       duration: const Duration(milliseconds: 300),
//       vsync: this,
//       // 初期値: itemがあれば1.0、なければ0.0
//       value: widget.item != null ? 1.0 : 0.0,
//     );
//     _sizeAnimation = CurvedAnimation(parent: _sizeController, curve: Curves.easeInOut);
//   }
//
//   @override
//   void dispose() {
//     _flipController.dispose();
//     _sizeController.dispose();
//     super.dispose();
//   }
//
//   /// 外部（RankingPage）から呼ばれる
//   Future<void> flip(RankingItem? nextItem) async {
//     if (_flipController.isAnimating) return;
//
//     final bool currentHasItem = _frontItem != null;
//     final bool nextHasItem = nextItem != null;
//
//     // ① 「空 → 内容あり」の場合: まず高さを広げてからパタパタ
//     if (!currentHasItem && nextHasItem) {
//       setState(() {
//         _backItem = nextItem;
//         // 空カードを表示した状態で高さを広げる
//         _frontItem = null;
//       });
//       await _sizeController.forward();
//       await _doFlip(nextItem);
//       return;
//     }
//
//     // ② 「内容あり → 空」の場合: パタパタして空カードになってから縮む
//     if (currentHasItem && !nextHasItem) {
//       await _doFlip(null);
//       await _sizeController.reverse();
//       return;
//     }
//
//     // ③ 「内容あり → 内容あり」: 普通にパタパタ
//     if (currentHasItem && nextHasItem) {
//       await _doFlip(nextItem);
//       return;
//     }
//
//     // ④ 「空 → 空」: 何もしない
//   }
//
//   Future<void> _doFlip(RankingItem? nextItem) async {
//     setState(() {
//       _backItem = nextItem;
//     });
//     await _flipController.forward(from: 0);
//     setState(() {
//       _frontItem = _backItem;
//     });
//     _flipController.reset();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return SizeTransition(
//       sizeFactor: _sizeAnimation,
//       axisAlignment: -1.0,
//       child: Padding(
//         padding: const EdgeInsets.only(bottom: kCardMargin),
//         child: AnimatedBuilder(
//           animation: _flipAnimation,
//           builder: (context, _) {
//             final angle = _flipAnimation.value;
//             final isFront = angle < pi / 2;
//             final displayItem = isFront ? _frontItem : _backItem;
//             final rotateAngle = isFront ? angle : angle - pi;
//
//             return Transform(
//               alignment: Alignment.center,
//               transform: Matrix4.identity()
//                 ..setEntry(3, 2, 0.001)
//                 ..rotateX(rotateAngle),
//               child: _buildCard(displayItem),
//             );
//           },
//         ),
//       ),
//     );
//   }
//
//   Widget _buildCard(RankingItem? item) {
//     // null = 空欄カード（薄いプレースホルダー）
//     if (item == null) {
//       return Container(
//         height: kCardHeight,
//         decoration: BoxDecoration(
//           color: const Color(0xFF2D1B4E).withValues(alpha: 0.3),
//           borderRadius: BorderRadius.circular(8),
//           border: Border.all(color: Colors.white.withValues(alpha: 0.05), width: 1),
//         ),
//       );
//     }
//
//     final rankColor = _getRankColor(item.rank);
//
//     return Container(
//       height: kCardHeight,
//       decoration: BoxDecoration(
//         color: const Color(0xFF2D1B4E),
//         borderRadius: BorderRadius.circular(8),
//         border: Border.all(color: rankColor.withValues(alpha: 0.4), width: 1),
//         boxShadow: [BoxShadow(color: rankColor.withValues(alpha: 0.15), blurRadius: 8, offset: const Offset(0, 2))],
//       ),
//       child: Row(
//         children: [
//           // ランク番号
//           Container(
//             width: 56,
//             decoration: BoxDecoration(
//               color: rankColor.withValues(alpha: 0.2),
//               borderRadius: const BorderRadius.only(topLeft: Radius.circular(8), bottomLeft: Radius.circular(8)),
//             ),
//             child: Center(
//               child: Text(
//                 '${item.rank}',
//                 style: TextStyle(color: rankColor, fontSize: 22, fontWeight: FontWeight.bold),
//               ),
//             ),
//           ),
//           // 曲情報
//           Expanded(
//             child: Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 14),
//               child: Column(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     item.title,
//                     style: const TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.bold),
//                     overflow: TextOverflow.ellipsis,
//                   ),
//                   const SizedBox(height: 2),
//                   Text(
//                     item.artist,
//                     style: TextStyle(color: Colors.white.withValues(alpha: 0.6), fontSize: 12),
//                     overflow: TextOverflow.ellipsis,
//                   ),
//                 ],
//               ),
//             ),
//           ),
//           // ポイント
//           Padding(
//             padding: const EdgeInsets.only(right: 14),
//             child: Text(
//               item.points,
//               style: TextStyle(color: rankColor, fontSize: 13, fontWeight: FontWeight.bold),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   Color _getRankColor(int rank) {
//     switch (rank) {
//       case 1:
//         return const Color(0xFFFFD700);
//       case 2:
//         return const Color(0xFFC0C0C0);
//       case 3:
//         return const Color(0xFFCD7F32);
//       default:
//         return const Color(0xFF9B7FD4);
//     }
//   }
// }
