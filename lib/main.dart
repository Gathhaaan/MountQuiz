import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:rflutter_alert/rflutter_alert.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'quiz_brain.dart';
import 'dart:async';

QuizBrain quizBrain = QuizBrain();

void main() => runApp(const MountQuizApp());

class MountQuizApp extends StatelessWidget {
  const MountQuizApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF0B1A10),
        textTheme: GoogleFonts.plusJakartaSansTextTheme(ThemeData.dark().textTheme),
      ),
      home: const SplashScreen(),
    );
  }
}

// --- SPLASH SCREEN ---
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Timer(const Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const Dashboard()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0B1A10),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.forest_rounded, size: 100, color: Color(0xFF4CAF50)),
            const SizedBox(height: 15),
            Text(
              'MountQuiz',
              style: GoogleFonts.montserrat(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                letterSpacing: 2,
                color: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// --- DASHBOARD ---
class Dashboard extends StatefulWidget {
  const Dashboard({super.key});

  @override
  State<Dashboard> createState() => _DashboardState();
}

class _DashboardState extends State<Dashboard> {
  List<String> history = [];

  @override
  void initState() {
    super.initState();
    _loadHistory();
  }

  void _loadHistory() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      history = (prefs.getStringList('quiz_history') ?? []).reversed.toList();
    });
  }

  void _deleteHistoryItem(int index) async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      history.removeAt(index);
    });
    List<String> originalOrder = history.reversed.toList();
    await prefs.setStringList('quiz_history', originalOrder);
  }

  void _deleteAllHistory() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('quiz_history');
    setState(() {
      history.clear();
    });
  }

  void _confirmDeleteAll() {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: const Color(0xFF1B3022),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text('Hapus Semua Riwayat?', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        content: const Text('Semua jejak pendakianmu akan hilang permanen dari basecamp.', style: TextStyle(color: Colors.white70)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('BATAL', style: TextStyle(color: Colors.white)),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(ctx);
              _deleteAllHistory();
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Semua riwayat berhasil dihapus'), backgroundColor: Colors.redAccent),
              );
            },
            child: const Text('HAPUS', style: TextStyle(color: Colors.redAccent, fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }

  void _showDifficultyMenu() {
    showModalBottomSheet(
        context: context,
        backgroundColor: const Color(0xFF1B3022),
        shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(25))),
        builder: (context) {
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 25.0, vertical: 30.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text('PILIH JALUR PENDAKIAN', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold, letterSpacing: 1)),
                const SizedBox(height: 25),
                _levelButton('MUDAH (Jalur Pemanasan)', Colors.greenAccent, 'Mudah'),
                const SizedBox(height: 12),
                _levelButton('SEDANG (Jalur Reguler)', Colors.orangeAccent, 'Sedang'),
                const SizedBox(height: 12),
                _levelButton('SULIT (Jalur Ekstrem)', Colors.redAccent, 'Sulit'),
              ],
            ),
          );
        }
    );
  }

  Widget _levelButton(String title, Color color, String level) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: color.withOpacity(0.15),
        side: BorderSide(color: color, width: 1.5),
        minimumSize: const Size(double.infinity, 60),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      ),
      onPressed: () {
        Navigator.pop(context);
        quizBrain.prepareQuiz(level);
        Navigator.push(context, MaterialPageRoute(builder: (context) => const QuizPage()))
            .then((_) => _loadHistory());
      },
      child: Text(title, style: TextStyle(color: color, fontSize: 15, fontWeight: FontWeight.bold)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF0B1A10), Color(0xFF050C07)],
          ),
        ),
        child: Column(
          children: [
            const SizedBox(height: 80),
            const Icon(Icons.forest_rounded, size: 80, color: Color(0xFF4CAF50)),
            const SizedBox(height: 10),
            Text('MOUNT EXPLORER',
                style: GoogleFonts.montserrat(fontSize: 28, fontWeight: FontWeight.bold, letterSpacing: 2, color: Colors.white)),
            const Text('Navigate the Wilderness', style: TextStyle(color: Colors.white38)),
            const SizedBox(height: 40),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 40),
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF2E7D32),
                  minimumSize: const Size(double.infinity, 60),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                ),
                onPressed: _showDifficultyMenu,
                icon: const Icon(Icons.play_arrow_rounded, color: Colors.white),
                label: const Text('MULAI EKSPEDISI', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Colors.white)),
              ),
            ),

            const SizedBox(height: 30),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('RIWAYAT PERJALANAN', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.green, letterSpacing: 1.5)),
                  if (history.isNotEmpty)
                    IconButton(
                      icon: const Icon(Icons.delete_sweep_rounded, color: Colors.redAccent, size: 22),
                      tooltip: 'Hapus Semua',
                      onPressed: _confirmDeleteAll,
                    )
                ],
              ),
            ),

            Expanded(
              child: history.isEmpty
                  ? const Center(child: Text('Belum ada jejak pendakian...', style: TextStyle(color: Colors.white24)))
                  : ListView.builder(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
                itemCount: history.length,
                itemBuilder: (context, index) {
                  var parts = history[index].split('|');
                  String waktuInfo = parts[0];
                  String benar = parts.length > 1 ? parts[1] : "0";
                  String salah = parts.length > 2 ? parts[2] : "0";

                  return Dismissible(
                    key: UniqueKey(),
                    direction: DismissDirection.endToStart,
                    background: Container(
                      alignment: Alignment.centerRight,
                      padding: const EdgeInsets.only(right: 20),
                      margin: const EdgeInsets.only(bottom: 12),
                      decoration: BoxDecoration(
                        color: Colors.redAccent.withOpacity(0.8),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(Icons.delete_outline, color: Colors.white, size: 28),
                    ),
                    onDismissed: (direction) {
                      _deleteHistoryItem(index);
                      ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Satu riwayat berhasil dihapus'),
                            duration: Duration(seconds: 2),
                            backgroundColor: Color(0xFF1B3022),
                          )
                      );
                    },
                    child: Card(
                      color: Colors.white.withOpacity(0.05),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      margin: const EdgeInsets.only(bottom: 12),
                      child: ListTile(
                        leading: const Icon(Icons.history_toggle_off, color: Colors.green),
                        title: Text(waktuInfo, style: const TextStyle(fontSize: 14, color: Colors.white, fontWeight: FontWeight.w500)),
                        subtitle: const Text('Klik rincian • Geser kiri hapus', style: TextStyle(fontSize: 11, color: Colors.white38)),
                        trailing: const Icon(Icons.chevron_right, color: Colors.green),
                        onTap: () => _showHistoryDetail(context, waktuInfo, benar, salah),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showHistoryDetail(BuildContext context, String waktuInfo, String benar, String salah) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: const Color(0xFF1B3022),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text('📜 Laporan Ekspedisi', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Sesi: $waktuInfo', style: const TextStyle(color: Colors.white70, fontSize: 14)),
            const Divider(color: Colors.white10, height: 25),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('✅ Berhasil:'),
                Text(benar, style: const TextStyle(fontSize: 20, color: Colors.greenAccent, fontWeight: FontWeight.bold)),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('❌ Terperosok:'),
                Text(salah, style: const TextStyle(fontSize: 20, color: Colors.redAccent, fontWeight: FontWeight.bold)),
              ],
            ),
          ],
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('PAHAM', style: TextStyle(color: Colors.green, fontWeight: FontWeight.bold))
          )
        ],
      ),
    );
  }
}

// --- HALAMAN KUIS (Dengan Progress Bar & Timer) ---
class QuizPage extends StatefulWidget {
  const QuizPage({super.key});

  @override
  _QuizPageState createState() => _QuizPageState();
}

class _QuizPageState extends State<QuizPage> {
  final PageController _pageController = PageController();

  // Variabel Timer
  Timer? _timer;
  int _timeLeft = 15; // Waktu 15 detik per soal

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  @override
  void dispose() {
    _timer?.cancel(); // Mencegah memory leak saat keluar kuis
    _pageController.dispose();
    super.dispose();
  }

  void _startTimer() {
    _timeLeft = 15;
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        if (_timeLeft > 0) {
          _timeLeft--;
        } else {
          _timer?.cancel();
          _handleTimeOut(); // Eksekusi jika waktu habis
        }
      });
    });
  }

  void _handleTimeOut() {
    setState(() {
      quizBrain.incrementWrong(); // Dianggap salah jika kehabisan waktu
    });

    showDialog(
        context: context,
        barrierDismissible: false,
        builder: (ctx) {
          Timer(const Duration(milliseconds: 1000), () => Navigator.pop(ctx));
          return Center(
            child: Container(
              padding: const EdgeInsets.all(25),
              decoration: BoxDecoration(color: Colors.orangeAccent.withOpacity(0.9), shape: BoxShape.circle),
              child: const Icon(Icons.timer_off_rounded, size: 60, color: Colors.white),
            ),
          );
        }
    ).then((_) => _checkEndQuiz());
  }

  Future<void> _saveScore() async {
    final prefs = await SharedPreferences.getInstance();
    List<String> history = prefs.getStringList('quiz_history') ?? [];
    DateTime now = DateTime.now();
    String formattedDate = "${now.day}/${now.month} ${now.hour.toString().padLeft(2, '0')}:${now.minute.toString().padLeft(2, '0')}";
    history.add('$formattedDate - [${quizBrain.currentDifficulty}] | ${quizBrain.getScore()} | ${quizBrain.getWrong()}');
    await prefs.setStringList('quiz_history', history);
  }

  void checkAnswer(String userPickedAnswer) {
    _timer?.cancel(); // Hentikan timer saat user menjawab
    String correctAnswer = quizBrain.getCorrectAnswer();
    bool isCorrect = userPickedAnswer == correctAnswer;

    setState(() {
      if (isCorrect) quizBrain.incrementScore(); else quizBrain.incrementWrong();
    });

    showDialog(
        context: context,
        barrierDismissible: false,
        builder: (ctx) {
          Timer(const Duration(milliseconds: 700), () => Navigator.pop(ctx));
          return Center(
            child: Container(
              padding: const EdgeInsets.all(25),
              decoration: BoxDecoration(
                  color: isCorrect ? Colors.green.withOpacity(0.9) : Colors.red.withOpacity(0.9),
                  shape: BoxShape.circle),
              child: Icon(isCorrect ? Icons.check_rounded : Icons.close_rounded, size: 60, color: Colors.white),
            ),
          );
        }
    ).then((_) => _checkEndQuiz());
  }

  void _checkEndQuiz() {
    if (quizBrain.isFinished()) {
      _timer?.cancel();
      _saveScore();
      Alert(
        context: context,
        style: const AlertStyle(
          backgroundColor: Color(0xFF1B3022),
          titleStyle: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
          descStyle: TextStyle(color: Colors.white70),
          isCloseButton: false,
          isOverlayTapDismiss: false,
        ),
        title: "EKSPEDISI SELESAI",
        desc: "Jalur: ${quizBrain.currentDifficulty}\n\nBerhasil Menaklukkan: ${quizBrain.getScore()} Soal\nTerperosok/Kehabisan Waktu: ${quizBrain.getWrong()} Soal",
        buttons: [
          DialogButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pop(context);
            },
            color: Colors.green,
            child: const Text("KEMBALI KE BASECAMP", style: TextStyle(color: Colors.white, fontSize: 14)),
          )
        ],
      ).show();
    } else {
      quizBrain.nextQuestion();
      _pageController.nextPage(duration: const Duration(milliseconds: 500), curve: Curves.easeInOutQuart);
      _startTimer(); // Mulai hitung mundur oksigen untuk soal baru
    }
  }

  @override
  Widget build(BuildContext context) {
    Color levelColor = Colors.greenAccent;
    if (quizBrain.currentDifficulty == 'Sedang') levelColor = Colors.orangeAccent;
    if (quizBrain.currentDifficulty == 'Sulit') levelColor = Colors.redAccent;

    // Kalkulasi Progress Bar
    double progress = quizBrain.getCurrentNum() / quizBrain.getTotalQuestions();

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) async {
        if (didPop) return;
        final shouldPop = await showDialog<bool>(
          context: context,
          builder: (ctx) => AlertDialog(
            backgroundColor: const Color(0xFF1B3022),
            title: const Text('Batalkan Ekspedisi?'),
            content: const Text('Semua progres di perjalanan ini akan hilang.'),
            actions: [
              TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('LANJUTKAN', style: TextStyle(color: Colors.white))),
              TextButton(
                  onPressed: () {
                    _timer?.cancel();
                    Navigator.pop(ctx, true);
                  },
                  child: const Text('MENYERAH', style: TextStyle(color: Colors.redAccent))
              ),
            ],
          ),
        );
        if (shouldPop ?? false) {
          if (context.mounted) Navigator.pop(context);
        }
      },
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 20),
            onPressed: () => Navigator.maybePop(context),
          ),
          title: Column(
            children: [
              Text('Pos ${quizBrain.getCurrentNum()} dari ${quizBrain.getTotalQuestions()}',
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              Text('Level: ${quizBrain.currentDifficulty}',
                  style: TextStyle(fontSize: 11, color: levelColor, fontWeight: FontWeight.bold)),
            ],
          ),
          centerTitle: true,
          actions: [
            Container(
              margin: const EdgeInsets.only(right: 20),
              alignment: Alignment.center,
              child: Text('Points: ${quizBrain.getScore()}',
                  style: const TextStyle(color: Colors.greenAccent, fontWeight: FontWeight.bold)),
            )
          ],
          // Progress Bar ditaruh di bawah AppBar
          bottom: PreferredSize(
            preferredSize: const Size.fromHeight(6.0),
            child: LinearProgressIndicator(
              value: progress,
              backgroundColor: Colors.white12,
              valueColor: AlwaysStoppedAnimation<Color>(levelColor),
              minHeight: 6,
            ),
          ),
        ),
        body: PageView.builder(
          controller: _pageController,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: quizBrain.getTotalQuestions(),
          itemBuilder: (context, index) {
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 30),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // --- UI INDIKATOR TIMER OKSIGEN ---
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.air_rounded, color: _timeLeft <= 5 ? Colors.redAccent : Colors.white70, size: 26),
                      const SizedBox(width: 8),
                      Text(
                        'Sisa Oksigen: $_timeLeft s',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: _timeLeft <= 5 ? Colors.redAccent : Colors.white70,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 25),

                  Container(
                    padding: const EdgeInsets.all(30),
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: const Color(0xFF1B3022).withOpacity(0.6),
                      borderRadius: BorderRadius.circular(25),
                      border: Border.all(color: levelColor.withOpacity(0.4), width: 1.5),
                    ),
                    child: Text(
                      quizBrain.getQuestionText(),
                      textAlign: TextAlign.center,
                      style: const TextStyle(fontSize: 19, fontWeight: FontWeight.w600, color: Colors.white, height: 1.5),
                    ),
                  ),
                  const SizedBox(height: 40),

                  ...quizBrain.getOptions().map((opt) => Padding(
                    padding: const EdgeInsets.only(bottom: 14),
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF122518),
                        foregroundColor: Colors.white,
                        minimumSize: const Size(double.infinity, 62),
                        elevation: 0,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                        side: BorderSide(color: Colors.white.withOpacity(0.05)),
                      ),
                      onPressed: () => checkAnswer(opt),
                      child: Text(opt, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
                    ),
                  )).toList(),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}