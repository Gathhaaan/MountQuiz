import 'question.dart';

class QuizBrain {
  int _questionNumber = 0;
  int _score = 0;
  int _wrongAnswers = 0;
  String currentDifficulty = '';
  List<Question> _activeQuestions = [];

  // ================= 1. BANK SOAL MUDAH (20 SOAL) =================
  final List<Question> _easyBank = [
    Question(questionText: 'Gunung tertinggi di Pulau Jawa adalah...', options: ['Semeru', 'Bromo', 'Merapi', 'Slamet'], answer: 'Semeru'),
    Question(questionText: 'Gunung berapi yang terletak di tengah laut Selat Sunda adalah...', options: ['Krakatau', 'Tambora', 'Rinjani', 'Batur'], answer: 'Krakatau'),
    Question(questionText: 'Gunung paling aktif di Indonesia yang terletak di perbatasan DIY dan Jawa Tengah adalah...', options: ['Merapi', 'Kelud', 'Sinabung', 'Agung'], answer: 'Merapi'),
    Question(questionText: 'Gunung yang terkenal dengan lautan pasir berbisik di Jawa Timur adalah...', options: ['Bromo', 'Ijen', 'Raung', 'Arjuno'], answer: 'Bromo'),
    Question(questionText: 'Gunung tertinggi di Indonesia adalah...', options: ['Puncak Jaya', 'Kerinci', 'Rinjani', 'Semeru'], answer: 'Puncak Jaya'),
    Question(questionText: 'Gunung tertinggi di dunia adalah...', options: ['Everest', 'Fuji', 'Kilimanjaro', 'K2'], answer: 'Everest'),
    Question(questionText: 'Gunung Fuji yang ikonik terletak di negara...', options: ['Jepang', 'Korea', 'China', 'Vietnam'], answer: 'Jepang'),
    Question(questionText: 'Gunung Rinjani terletak di pulau...', options: ['Lombok', 'Bali', 'Sumbawa', 'Flores'], answer: 'Lombok'),
    Question(questionText: 'Tumbuhan yang sering disebut "Bunga Abadi" di gunung adalah...', options: ['Edelweiss', 'Anggrek', 'Rafflesia', 'Kantong Semar'], answer: 'Edelweiss'),
    Question(questionText: 'Kantong tidur pelindung hawa dingin saat mendaki disebut...', options: ['Sleeping bag', 'Carrier', 'Matras', 'Nesting'], answer: 'Sleeping bag'),
    Question(questionText: 'Tas punggung ukuran besar yang khusus dipakai pendaki disebut...', options: ['Carrier', 'Daypack', 'Sling bag', 'Tote bag'], answer: 'Carrier'),
    Question(questionText: 'Penyakit kedinginan ekstrem yang sering menyerang pendaki disebut...', options: ['Hipotermia', 'Hipoksia', 'Anemia', 'Hipertensi'], answer: 'Hipotermia'),
    Question(questionText: 'Gunung di Jawa Barat yang bentuknya seperti perahu terbalik adalah...', options: ['Tangkuban Perahu', 'Salak', 'Gede', 'Ciremai'], answer: 'Tangkuban Perahu'),
    Question(questionText: 'Alat navigasi untuk menentukan arah mata angin adalah...', options: ['Kompas', 'Altimeter', 'Termometer', 'Barometer'], answer: 'Kompas'),
    Question(questionText: 'Gunung tertinggi di Pulau Sumatera adalah...', options: ['Kerinci', 'Leuser', 'Dempo', 'Marapi'], answer: 'Kerinci'),
    Question(questionText: 'Set panci kecil yang disusun praktis untuk masak di gunung disebut...', options: ['Nesting', 'Trangia', 'Parafin', 'Kompor portable'], answer: 'Nesting'),
    Question(questionText: 'Dataran tinggi Dieng yang memiliki banyak gunung berlokasi di provinsi...', options: ['Jawa Tengah', 'Jawa Barat', 'Jawa Timur', 'Banten'], answer: 'Jawa Tengah'),
    Question(questionText: 'Tempat berlindung sementara/darurat dari alam disebut...', options: ['Bivak', 'Tenda', 'Flysheet', 'Hammock'], answer: 'Bivak'),
    Question(questionText: 'Alas tidur yang biasanya digulung atau dilipat oleh pendaki disebut...', options: ['Matras', 'Tikar', 'Kasur angin', 'Karpet'], answer: 'Matras'),
    Question(questionText: 'Status peringatan gunung berapi paling tinggi (paling berbahaya) adalah...', options: ['Awas', 'Siaga', 'Waspada', 'Normal'], answer: 'Awas'),
  ];

  // ================= 2. BANK SOAL SEDANG (20 SOAL) =================
  final List<Question> _mediumBank = [
    Question(questionText: 'Berapakah ketinggian Gunung Semeru (Mahameru)?', options: ['3.676 mdpl', '3.805 mdpl', '3.428 mdpl', '3.142 mdpl'], answer: '3.676 mdpl'),
    Question(questionText: 'Danau kawah yang indah di Gunung Rinjani bernama...', options: ['Segara Anak', 'Ranu Kumbolo', 'Danau Toba', 'Kawah Putih'], answer: 'Segara Anak'),
    Question(questionText: 'Gunung yang dijuluki "Atap Jawa Tengah" adalah...', options: ['Slamet', 'Sindoro', 'Sumbing', 'Lawu'], answer: 'Slamet'),
    Question(questionText: 'Dua gunung di Jawa Tengah yang sering disebut "Gunung Kembar" adalah...', options: ['Sindoro - Sumbing', 'Merapi - Merbabu', 'Gede - Pangrango', 'Arjuno - Welirang'], answer: 'Sindoro - Sumbing'),
    Question(questionText: 'Gunung tertinggi di benua Afrika adalah...', options: ['Kilimanjaro', 'Kenya', 'Stanley', 'Elbrus'], answer: 'Kilimanjaro'),
    Question(questionText: 'Gunung di Ende, Flores yang memiliki danau tiga warna adalah...', options: ['Kelimutu', 'Inerie', 'Egon', 'Ili Lewotolok'], answer: 'Kelimutu'),
    Question(questionText: 'Pegunungan terpanjang di dunia yang membentang di Amerika Selatan adalah...', options: ['Andes', 'Himalaya', 'Alpen', 'Rocky'], answer: 'Andes'),
    Question(questionText: 'Puncak tertinggi dari Gunung Lawu bernama...', options: ['Hargo Dumilah', 'Puncak Sejati', 'Ogal Agil', 'Puncak Garuda'], answer: 'Hargo Dumilah'),
    Question(questionText: 'Gunung tertinggi di Pulau Sulawesi (Seven Summits Indonesia) adalah...', options: ['Latimojong', 'Bawakaraeng', 'Klabat', 'Soputan'], answer: 'Latimojong'),
    Question(questionText: 'Lembah "Kasih Sayang" tempat hamparan Edelweiss di Gunung Pangrango bernama...', options: ['Mandalawangi', 'Suryakencana', 'Plawangan', 'Kalimati'], answer: 'Mandalawangi'),
    Question(questionText: 'Tali tebal berserat tinggi yang khusus digunakan untuk memanjat tebing/gunung disebut...', options: ['Karmantel', 'Webbing', 'Prusik', 'Harness'], answer: 'Karmantel'),
    Question(questionText: 'Proses penyesuaian suhu dan tekanan oksigen tubuh pendaki terhadap ketinggian disebut...', options: ['Aklimatisasi', 'Rehabilitasi', 'Evakuasi', 'Rehidrasi'], answer: 'Aklimatisasi'),
    Question(questionText: 'Gunung tertinggi di Kepulauan Maluku adalah...', options: ['Binaiya', 'Gamalama', 'Kie Besi', 'Banda Api'], answer: 'Binaiya'),
    Question(questionText: 'Pelindung pergelangan kaki dan sepatu agar kerikil tidak masuk saat mendaki disebut...', options: ['Gaiter', 'Trekking pole', 'Buff', 'Crampon'], answer: 'Gaiter'),
    Question(questionText: 'Gunung berapi terbesar di tata surya kita (berada di planet Mars) bernama...', options: ['Olympus Mons', 'Mauna Loa', 'Mount Doom', 'Erebus'], answer: 'Olympus Mons'),
    Question(questionText: 'Ketinggian Gunung Kerinci di Jambi adalah...', options: ['3.805 mdpl', '3.676 mdpl', '3.726 mdpl', '3.428 mdpl'], answer: '3.805 mdpl'),
    Question(questionText: 'Taman Nasional Bromo Tengger Semeru berada di provinsi...', options: ['Jawa Timur', 'Jawa Tengah', 'Jawa Barat', 'Bali'], answer: 'Jawa Timur'),
    Question(questionText: 'Tali pita pipih dan kuat yang serbaguna (untuk bivak/harness darurat) disebut...', options: ['Webbing', 'Prusik', 'Karmantel', 'Sling'], answer: 'Webbing'),
    Question(questionText: 'Tongkat bantu jalan yang digunakan pendaki untuk menjaga keseimbangan disebut...', options: ['Trekking Pole', 'Ice Axe', 'Baton', 'Tongkat Pramuka'], answer: 'Trekking Pole'),
    Question(questionText: 'Letusan gunung di NTB tahun 1815 yang memengaruhi iklim dunia adalah...', options: ['Tambora', 'Krakatau', 'Rinjani', 'Agung'], answer: 'Tambora'),
  ];

  // ================= 3. BANK SOAL SULIT (20 SOAL LAMA) =================
  final List<Question> _hardBank = [
    Question(questionText: 'Fenomena "Blue Fire" di Kawah Ijen sebenarnya adalah...', options: ['Lava biru', 'Gas sulfur yang terbakar', 'Pantulan langit', 'Oksigen cair'], answer: 'Gas sulfur yang terbakar'),
    Question(questionText: 'Siapakah orang Indonesia pertama yang mencapai puncak Everest?', options: ['Asmujiono', 'Misirin', 'Clara Sumarwati', 'Prada Asmuni'], answer: 'Asmujiono'),
    Question(questionText: 'Jalur pendakian "Semedo" terdapat di gunung...', options: ['Slamet', 'Arjuno', 'Latimojong', 'Raung'], answer: 'Slamet'),
    Question(questionText: 'Gunung berapi tipe "Strato" memiliki ciri khas...', options: ['Berbentuk perisai', 'Berlapis-lapis akibat erupsi', 'Hanya meletus sekali', 'Cekungan luas'], answer: 'Berlapis-lapis akibat erupsi'),
    Question(questionText: 'Puncak tertinggi di jajaran Pegunungan Himalaya adalah...', options: ['Lhotse', 'Makalu', 'Everest', 'Kanchenjunga'], answer: 'Everest'),
    Question(questionText: 'Taman Nasional Lore Lindu menaungi gunung...', options: ['Nokilalaki', 'Binaiya', 'Rantemario', 'Gandang Dewata'], answer: 'Nokilalaki'),
    Question(questionText: 'Letusan Gunung Toba purba diperkirakan terjadi pada...', options: ['74.000 tahun lalu', '10.000 tahun lalu', '1 Juta tahun lalu', '500 tahun lalu'], answer: '74.000 tahun lalu'),
    Question(questionText: 'Gunung tertinggi di benua Antartika adalah...', options: ['Vinson Massif', 'Erebus', 'Kosciuszko', 'Denali'], answer: 'Vinson Massif'),
    Question(questionText: 'Zona kematian (Death Zone) pada pendakian dimulai pada ketinggian...', options: ['5.000 mdpl', '8.000 mdpl', '6.500 mdpl', '7.200 mdpl'], answer: '8.000 mdpl'),
    Question(questionText: 'Gunung yang dikenal sebagai "The Savage Mountain" adalah...', options: ['Annapurna', 'K2', 'Nanga Parbat', 'Manaslu'], answer: 'K2'),
    Question(questionText: 'Nama puncak tertinggi dari Gunung Kilimanjaro adalah...', options: ['Uhuru Peak', 'Mawenzi', 'Shira', 'Kibo'], answer: 'Uhuru Peak'),
    Question(questionText: 'Titik tertinggi di Pulau Jawa yang dijuluki Atap Jawa adalah...', options: ['Hargo Dumilah', 'Mahameru', 'Puncak Sejati', 'Puncak Triangulasi'], answer: 'Mahameru'),
    Question(questionText: 'Letusan dahsyat tahun 1815 yang mengguncang dunia berasal dari gunung...', options: ['Krakatau', 'Tambora', 'Galunggung', 'Agung'], answer: 'Tambora'),
    Question(questionText: 'Pegunungan Andes yang terpanjang di dunia melintasi benua...', options: ['Amerika Utara', 'Amerika Selatan', 'Eropa', 'Afrika'], answer: 'Amerika Selatan'),
    Question(questionText: 'Gunung St. Helens yang meletus dahsyat tahun 1980 berada di...', options: ['Kanada', 'Amerika Serikat', 'Meksiko', 'Islandia'], answer: 'Amerika Serikat'),
    Question(questionText: 'Gunung Aconcagua sebagai puncak tertinggi di luar Asia berada di...', options: ['Chili', 'Argentina', 'Peru', 'Bolivia'], answer: 'Argentina'),
    Question(questionText: 'Nama lain dari Puncak Jaya yang populer di dunia pendakian adalah...', options: ['Carstensz Pyramid', 'Ngga Pulu', 'Sudirman Peak', 'Lorentz Peak'], answer: 'Carstensz Pyramid'),
    Question(questionText: 'Konsep "Seven Summits" pertama kali dicetuskan oleh...', options: ['Reinhold Messner', 'Richard Bass', 'Edmund Hillary', 'George Mallory'], answer: 'Richard Bass'),
    Question(questionText: 'Jika diukur dari dasar laut, gunung tertinggi di dunia adalah...', options: ['Everest', 'Mauna Kea', 'Kilimanjaro', 'Chimborazo'], answer: 'Mauna Kea'),
    Question(questionText: 'Gunung Denali merupakan puncak tertinggi di wilayah...', options: ['Kanada', 'Alaska (AS)', 'Rusia', 'Greenland'], answer: 'Alaska (AS)'),
  ];

  // FUNGSI PERSIAPAN KUIS BERDASARKAN LEVEL
  void prepareQuiz(String level) {
    currentDifficulty = level; // Simpan level yang dipilih

    // Pilih bank soal berdasarkan input
    if (level == 'Mudah') {
      _activeQuestions = List.from(_easyBank);
    } else if (level == 'Sedang') {
      _activeQuestions = List.from(_mediumBank);
    } else {
      _activeQuestions = List.from(_hardBank);
    }

    _activeQuestions.shuffle(); // Acak bank soal terpilih
    _activeQuestions = _activeQuestions.sublist(0, 10); // Ambil 10 soal saja

    _questionNumber = 0;
    _score = 0;
    _wrongAnswers = 0;
  }

  void nextQuestion() {
    if (_questionNumber < _activeQuestions.length - 1) _questionNumber++;
  }

  String getQuestionText() => _activeQuestions[_questionNumber].questionText;

  List<String> getOptions() {
    List<String> opts = List.from(_activeQuestions[_questionNumber].options);
    opts.shuffle();
    return opts;
  }

  String getCorrectAnswer() => _activeQuestions[_questionNumber].answer;
  bool isFinished() => _questionNumber >= _activeQuestions.length - 1;
  void reset() => prepareQuiz(currentDifficulty); // Reset dengan level yang sama
  int getScore() => _score;
  void incrementScore() => _score++;
  void incrementWrong() => _wrongAnswers++;
  int getWrong() => _wrongAnswers;
  int getCurrentNum() => _questionNumber + 1;
  int getTotalQuestions() => _activeQuestions.length;
}