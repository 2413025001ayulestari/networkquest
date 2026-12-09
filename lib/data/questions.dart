part of '../main.dart';

class Question {
  final String prompt;
  final List<String> options;
  final int answer;
  final String fact;

  const Question(
    this.prompt,
    this.options,
    this.answer,
    this.fact,
  );

  /// Gambar dipilih otomatis berdasarkan topik soal.
  String? get image => _detectGameZoneImage(prompt, options, answer, fact);
}

String? _detectGameZoneImage(
  String prompt,
  List<String> options,
  int answer,
  String fact,
) {
  final text = '$prompt $fact'.toLowerCase();
  final correct = (answer >= 0 && answer < options.length)
      ? options[answer].toLowerCase().trim()
      : '';

  // Topologi: cek nama topologi terlebih dahulu agar tidak tertukar.
  if (text.contains('topologi') && text.contains('ring')) {
    return 'assets/images/game_zone/topology_ring.png';
  }
  if (text.contains('topologi') && text.contains('bus')) {
    return 'assets/images/game_zone/topology_bus.png';
  }
  if (text.contains('topologi') && text.contains('mesh')) {
    return 'assets/images/game_zone/topology_mesh.png';
  }
  if (text.contains('topologi') && text.contains('star')) {
    return 'assets/images/game_zone/topology_star.png';
  }

  // Kabel dan media transmisi.
  if (text.contains('crossover')) {
    return 'assets/images/game_zone/crossover.png';
  }
  if (text.contains('straight-through') || text.contains('straight through')) {
    return 'assets/images/game_zone/straight_through.png';
  }
  if (text.contains('fiber optic') || text.contains('serat optik')) {
    return 'assets/images/game_zone/fiber_optic.png';
  }
  if (text.contains('kabel utp') || text.contains('utp') || text.contains('rj-45')) {
    if (text.contains('rj-45') || text.contains('konektor')) {
      return 'assets/images/game_zone/rj45.png';
    }
    return 'assets/images/game_zone/utp_cable.png';
  }

  // Materi protokol dan pengujian jaringan.
  if (text.contains('https') || text.contains('protokol aman') || text.contains('website')) {
    return 'assets/images/game_zone/https.png';
  }
  if (text.contains('ping') || text.contains('icmp') || text.contains('packet loss') ||
      text.contains('request timed out') || text.contains('ttl')) {
    return 'assets/images/game_zone/ping_test.png';
  }
  if (text.contains('troubleshooting') || text.contains('request timed out') ||
      text.contains('destination host unreachable') || text.contains('ip conflict') ||
      text.contains('koneksi gagal') || text.contains('koneksi terganggu')) {
    return 'assets/images/game_zone/troubleshooting.png';
  }
  if (text.contains('dhcp') || text.contains('dns') ||
      text.contains('nama domain') || text.contains('169.254')) {
    return 'assets/images/game_zone/dhcp_dns.png';
  }

  // Perangkat jaringan.
  if (correct.contains('firewall') || text.contains('firewall') ||
      text.contains('keamanan jaringan') || text.contains('memfilter paket')) {
    return 'assets/images/game_zone/firewall.png';
  }
  if (correct == 'router' || correct.contains('gateway') ||
      text.contains('router') || text.contains('default gateway') ||
      text.contains('routing') || text.contains('antarjaringan') ||
      text.contains('antar jaringan')) {
    return 'assets/images/game_zone/router.png';
  }
  if (correct == 'switch' || text.contains('switch') ||
      text.contains('port switch') || text.contains('jaringan lokal') ||
      text.contains('dalam satu lan')) {
    return 'assets/images/game_zone/switch.png';
  }
  if (correct == 'server' || correct == 'dhcp' || correct == 'dns' ||
      text.contains('server') || text.contains('layanan jaringan') ||
      text.contains('layanan pemberi ip otomatis')) {
    return 'assets/images/game_zone/server.png';
  }
  if (text.contains('access point') || text.contains('wi-fi') ||
      text.contains('wireless') || text.contains('nirkabel')) {
    return 'assets/images/game_zone/access_point.png';
  }
  if (text.contains('modem') || correct == 'modem') {
    return 'assets/images/game_zone/modem.png';
  }
  if (text.contains('client') || text.contains('komputer lain') ||
      text.contains('komputer dalam jaringan')) {
    return 'assets/images/game_zone/client_pc.png';
  }

  // IP address dan subnetting.
  if (text.contains('subnet') || text.contains('subnetting') ||
      text.contains('prefix /') || text.contains('network address') ||
      text.contains('broadcast address') || text.contains('host usable') ||
      text.contains('subnet mask') || text.contains('ipv4') ||
      text.contains('alamat ip') || text.contains('ip address') ||
      RegExp(r'\b/\d+\b').hasMatch(text)) {
    return 'assets/images/game_zone/subnet.png';
  }

  return null;
}

const questions = <List<Question>>[
  // ============================================================
  // LEVEL 1 - KENALI PERANGKAT
  // ============================================================
  [
    Question(
      'Perangkat yang meneruskan paket antarjaringan adalah…',
      ['Switch', 'Router', 'Hub', 'Repeater'],
      1,
      'Router digunakan untuk menghubungkan dan meneruskan data antarjaringan.',
    ),
    Question(
      'Perangkat yang menghubungkan banyak komputer dalam satu LAN adalah…',
      ['Switch', 'Modem', 'Firewall', 'Server'],
      0,
      'Switch menghubungkan beberapa perangkat dalam jaringan lokal.',
    ),
    Question(
      'Perangkat pemancar Wi-Fi disebut…',
      ['NIC', 'Access Point', 'Patch Panel', 'Bridge'],
      1,
      'Access Point menyediakan koneksi jaringan secara nirkabel.',
    ),
    Question(
      'Perangkat yang menyediakan layanan atau sumber daya kepada komputer lain disebut…',
      ['Server', 'Switch', 'Router', 'Repeater'],
      0,
      'Server menyediakan layanan atau sumber daya yang dapat digunakan oleh client.',
    ),
    Question(
      'Perangkat yang digunakan untuk menghubungkan jaringan dengan layanan internet dari ISP adalah…',
      ['Modem', 'Keyboard', 'Monitor', 'Printer'],
      0,
      'Modem digunakan untuk menghubungkan perangkat atau jaringan dengan layanan dari ISP.',
    ),
    Question(
      'Perangkat yang berfungsi menghubungkan perangkat dalam jaringan LAN adalah…',
      ['Switch', 'Modem', 'Speaker', 'Scanner'],
      0,
      'Switch menjadi penghubung beberapa perangkat dalam jaringan lokal.',
    ),
    Question(
      'Perangkat yang digunakan untuk menghubungkan jaringan yang berbeda adalah…',
      ['Router', 'Mouse', 'Hub', 'Printer'],
      0,
      'Router digunakan untuk menghubungkan jaringan yang berbeda.',
    ),
    Question(
      'Perangkat yang menyediakan akses jaringan secara wireless adalah…',
      ['Access Point', 'Server', 'Modem', 'Switch'],
      0,
      'Access Point menyediakan koneksi jaringan melalui Wi-Fi.',
    ),
    Question(
      'Komputer yang menyediakan layanan untuk komputer lain dalam jaringan disebut…',
      ['Client', 'Server', 'Switch', 'Router'],
      1,
      'Server menyediakan layanan kepada client dalam jaringan.',
    ),
    Question(
      'Perangkat yang mengatur lalu lintas data antarjaringan adalah…',
      ['Router', 'Monitor', 'Keyboard', 'Printer'],
      0,
      'Router mengatur pengiriman paket menuju jaringan tujuan.',
    ),
    Question(
      'Perangkat yang biasanya digunakan untuk menghubungkan banyak komputer menggunakan kabel LAN adalah…',
      ['Switch', 'Modem', 'Access Point', 'Server'],
      0,
      'Switch digunakan sebagai pusat koneksi perangkat dalam LAN.',
    ),
    Question(
      'Perangkat jaringan yang digunakan untuk menyediakan koneksi Wi-Fi adalah…',
      ['Access Point', 'Router saja', 'Printer', 'NIC'],
      0,
      'Access Point menyediakan akses jaringan secara nirkabel.',
    ),
    Question(
      'Perangkat yang berfungsi sebagai penyedia layanan jaringan disebut…',
      ['Server', 'Client', 'Switch', 'Repeater'],
      0,
      'Server berfungsi menyediakan layanan atau sumber daya jaringan.',
    ),
    Question(
      'Router bekerja terutama untuk menghubungkan…',
      ['Jaringan yang berbeda', 'Keyboard dan mouse', 'Monitor dan CPU', 'Printer dan scanner'],
      0,
      'Router menghubungkan jaringan yang berbeda dan meneruskan paket data.',
    ),
    Question(
      'Switch termasuk perangkat yang banyak digunakan pada jaringan…',
      ['LAN', 'Keyboard', 'Audio', 'Power'],
      0,
      'Switch umum digunakan untuk menghubungkan perangkat dalam LAN.',
    ),
    Question(
      'Perangkat yang menerima dan meneruskan data ke perangkat tujuan dalam LAN adalah…',
      ['Switch', 'Monitor', 'Modem', 'Speaker'],
      0,
      'Switch meneruskan frame menuju perangkat tujuan dalam jaringan lokal.',
    ),
    Question(
      'Perangkat yang memungkinkan perangkat tanpa kabel terhubung ke jaringan adalah…',
      ['Access Point', 'Patch Panel', 'Printer', 'Scanner'],
      0,
      'Access Point memungkinkan perangkat terhubung melalui Wi-Fi.',
    ),
    Question(
      'Salah satu perangkat utama dalam jaringan komputer adalah…',
      ['Router', 'Kamera', 'Speaker', 'Proyektor'],
      0,
      'Router merupakan salah satu perangkat jaringan yang digunakan untuk menghubungkan jaringan.',
    ),
    Question(
      'Perangkat yang menyediakan sumber daya jaringan untuk client adalah…',
      ['Server', 'Switch', 'Router', 'Hub'],
      0,
      'Server menyediakan layanan dan sumber daya yang dapat digunakan client.',
    ),
    Question(
      'Perangkat yang digunakan sebagai penghubung utama beberapa perangkat dalam LAN adalah…',
      ['Switch', 'Modem', 'Monitor', 'Keyboard'],
      0,
      'Switch menjadi salah satu perangkat utama untuk menghubungkan host dalam LAN.',
    ),
  ],

  // ============================================================
  // LEVEL 2 - SUSUN JARINGAN
  // ============================================================
  [
    Question(
      'PC ke switch umumnya memakai kabel…',
      ['Crossover', 'Straight-through', 'Console', 'Fiber Duplex'],
      1,
      'Straight-through umum digunakan untuk menghubungkan perangkat yang berbeda jenis.',
    ),
    Question(
      'PC langsung ke PC secara klasik memakai…',
      ['Crossover', 'Coaxial', 'Straight', 'Console'],
      0,
      'Kabel crossover secara klasik digunakan untuk menghubungkan perangkat sejenis.',
    ),
    Question(
      'Media terbaik untuk jarak jauh dan cepat adalah…',
      ['UTP Cat5', 'Fiber Optic', 'Kabel Telepon', 'USB'],
      1,
      'Fiber optic memiliki kemampuan transmisi tinggi dan cocok untuk jarak jauh.',
    ),
    Question(
      'Kabel jaringan yang menggunakan konektor RJ-45 adalah…',
      ['UTP', 'Fiber Optic', 'HDMI', 'USB'],
      0,
      'Kabel UTP Ethernet umumnya menggunakan konektor RJ-45.',
    ),
    Question(
      'Perangkat yang dapat menjadi pusat koneksi beberapa PC dalam LAN adalah…',
      ['Switch', 'Monitor', 'Keyboard', 'Printer'],
      0,
      'Switch digunakan sebagai pusat koneksi beberapa perangkat jaringan.',
    ),
    Question(
      'Kabel yang digunakan untuk menghubungkan PC dengan switch adalah…',
      ['Straight-through', 'Crossover', 'USB', 'HDMI'],
      0,
      'Straight-through digunakan untuk koneksi PC ke switch.',
    ),
    Question(
      'Kabel crossover digunakan secara klasik untuk menghubungkan…',
      ['Perangkat sejenis', 'PC ke switch', 'PC ke printer USB', 'Monitor ke PC'],
      0,
      'Crossover secara klasik digunakan untuk koneksi langsung antarperangkat sejenis.',
    ),
    Question(
      'Fiber optic menggunakan media transmisi berupa…',
      ['Cahaya', 'Suara', 'Gelombang radio saja', 'Arus listrik'],
      0,
      'Fiber optic mengirimkan data menggunakan cahaya.',
    ),
    Question(
      'Kabel UTP merupakan media jaringan yang menggunakan…',
      ['Kawat tembaga', 'Serat kaca saja', 'Gelombang radio', 'Gelombang suara'],
      0,
      'UTP menggunakan pasangan kabel tembaga yang dipilin.',
    ),
    Question(
      'Agar PC dapat terhubung ke switch menggunakan kabel jaringan, port yang digunakan harus…',
      ['Port jaringan', 'Port HDMI', 'Port audio', 'Port VGA'],
      0,
      'Koneksi Ethernet menggunakan port jaringan Ethernet.',
    ),
    Question(
      'Dalam jaringan kabel, switch berfungsi sebagai…',
      ['Penghubung perangkat', 'Penyedia listrik', 'Monitor', 'Keyboard'],
      0,
      'Switch menghubungkan berbagai perangkat pada jaringan lokal.',
    ),
    Question(
      'Kabel jaringan harus terpasang dengan baik agar…',
      ['Koneksi dapat berjalan', 'Monitor menyala', 'Keyboard aktif', 'Speaker berbunyi'],
      0,
      'Koneksi fisik yang baik diperlukan agar data dapat ditransmisikan.',
    ),
    Question(
      'Jika kabel jaringan tidak terhubung dengan benar, kemungkinan yang terjadi adalah…',
      ['Koneksi gagal', 'IP otomatis berubah selalu', 'Monitor rusak', 'Keyboard mati'],
      0,
      'Koneksi fisik yang bermasalah dapat menyebabkan jaringan tidak terhubung.',
    ),
    Question(
      'Perangkat wireless dapat terhubung ke jaringan melalui…',
      ['Access Point', 'Patch Panel', 'Kabel HDMI', 'Printer'],
      0,
      'Access Point menyediakan akses jaringan melalui Wi-Fi.',
    ),
    Question(
      'Media transmisi yang cocok untuk kebutuhan jaringan berkecepatan tinggi dan jarak jauh adalah…',
      ['Fiber Optic', 'USB', 'Kabel Telepon', 'Kabel Audio'],
      0,
      'Fiber optic cocok untuk transmisi cepat dan jarak jauh.',
    ),
    Question(
      'Koneksi Ethernet menggunakan kabel UTP membutuhkan konektor…',
      ['RJ-45', 'HDMI', 'VGA', 'USB-A'],
      0,
      'Konektor RJ-45 umum digunakan pada kabel Ethernet berbasis UTP.',
    ),
    Question(
      'Perangkat yang digunakan sebagai titik akses jaringan Wi-Fi adalah…',
      ['Access Point', 'Switch saja', 'Printer', 'Server'],
      0,
      'Access Point menjadi titik akses bagi perangkat wireless.',
    ),
    Question(
      'Tujuan menyusun perangkat dan kabel jaringan dengan benar adalah…',
      ['Membuat koneksi jaringan berjalan', 'Memperbesar monitor', 'Mengubah keyboard', 'Menghapus IP'],
      0,
      'Susunan dan koneksi yang tepat diperlukan agar jaringan dapat berkomunikasi.',
    ),
    Question(
      'Kabel straight-through secara umum digunakan untuk menghubungkan…',
      ['Perangkat berbeda jenis', 'Dua monitor', 'Dua keyboard', 'Dua printer USB'],
      0,
      'Straight-through digunakan untuk koneksi perangkat jaringan yang berbeda jenis.',
    ),
    Question(
      'Salah satu hal yang perlu diperiksa saat menyusun jaringan adalah…',
      ['Koneksi kabel', 'Wallpaper desktop', 'Ukuran font', 'Volume speaker'],
      0,
      'Koneksi kabel merupakan bagian penting dalam pemeriksaan jaringan.',
    ),
  ],

  // ============================================================
  // LEVEL 3 - ATUR IP ADDRESS
  // ============================================================
  [
    Question(
      'Manakah alamat IPv4 yang valid?',
      ['192.168.1.10', '192.168.1.999', '192.168.1', '192.168.one.1'],
      0,
      'IPv4 terdiri dari empat oktet dengan nilai 0 sampai 255.',
    ),
    Question(
      'Subnet mask umum jaringan /24 adalah…',
      ['255.0.0.0', '255.255.0.0', '255.255.255.0', '255.255.255.255'],
      2,
      'Prefix /24 memiliki subnet mask 255.255.255.0.',
    ),
    Question(
      'Dua host dalam satu jaringan harus memiliki IP yang…',
      ['Sama persis', 'Unik', 'Kosong', 'Selalu publik'],
      1,
      'Setiap host harus memiliki alamat IP yang unik.',
    ),
    Question(
      'IPv4 terdiri dari berapa oktet?',
      ['2', '3', '4', '8'],
      2,
      'Alamat IPv4 terdiri dari empat oktet.',
    ),
    Question(
      'Nilai maksimum sebuah oktet IPv4 adalah…',
      ['100', '128', '255', '999'],
      2,
      'Setiap oktet IPv4 memiliki nilai 0 sampai 255.',
    ),
    Question(
      'Contoh IP private adalah…',
      ['192.168.1.10', '8.8.8.8', '1.1.1.1', '209.165.201.1'],
      0,
      '192.168.0.0/16 merupakan salah satu rentang alamat private.',
    ),
    Question(
      'Subnet mask 255.255.255.0 memiliki prefix…',
      ['/8', '/16', '/24', '/32'],
      2,
      '255.255.255.0 setara dengan prefix /24.',
    ),
    Question(
      'Alamat IP digunakan untuk…',
      ['Mengidentifikasi perangkat pada jaringan', 'Menyalakan monitor', 'Mengatur volume', 'Mencetak dokumen'],
      0,
      'IP address digunakan untuk mengidentifikasi interface/perangkat pada jaringan.',
    ),
    Question(
      'IP 192.168.1.10 termasuk alamat…',
      ['Private', 'Broadcast', 'Multicast', 'Loopback'],
      0,
      '192.168.1.10 berada dalam rentang IP private.',
    ),
    Question(
      'Alamat 192.168.1.0 pada jaringan /24 biasanya merupakan…',
      ['Network address', 'Host address', 'Broadcast address', 'DNS address'],
      0,
      'Pada jaringan 192.168.1.0/24, .0 merupakan network address.',
    ),
    Question(
      'Alamat broadcast jaringan 192.168.1.0/24 adalah…',
      ['192.168.1.0', '192.168.1.1', '192.168.1.254', '192.168.1.255'],
      3,
      'Pada jaringan /24, alamat terakhir adalah broadcast address.',
    ),
    Question(
      'Alamat 192.168.1.1 dapat digunakan sebagai…',
      ['Alamat host', 'Network address selalu', 'Broadcast selalu', 'Subnet mask'],
      0,
      '192.168.1.1 merupakan alamat host yang valid pada jaringan /24.',
    ),
    Question(
      'Manakah yang bukan alamat IPv4 valid?',
      ['10.0.0.1', '172.16.0.1', '192.168.1.1', '300.1.1.1'],
      3,
      'Nilai oktet IPv4 tidak boleh melebihi 255.',
    ),
    Question(
      'Subnet mask digunakan untuk menentukan…',
      ['Bagian network dan host', 'Nama komputer', 'Jenis monitor', 'Kecepatan keyboard'],
      0,
      'Subnet mask menentukan bagian network dan host pada alamat IP.',
    ),
    Question(
      'Jika dua komputer memiliki IP yang sama dalam satu jaringan, dapat terjadi…',
      ['IP conflict', 'DNS berhasil otomatis', 'Internet semakin cepat', 'Tidak ada masalah'],
      0,
      'IP yang sama dapat menyebabkan konflik alamat IP.',
    ),
    Question(
      'Alamat IP 10.0.0.1 termasuk kategori…',
      ['Private', 'Public', 'Broadcast', 'Loopback'],
      0,
      '10.0.0.0/8 merupakan salah satu rentang alamat private.',
    ),
    Question(
      'Prefix /16 setara dengan subnet mask…',
      ['255.0.0.0', '255.255.0.0', '255.255.255.0', '255.255.255.255'],
      1,
      'Prefix /16 setara dengan 255.255.0.0.',
    ),
    Question(
      'Prefix /8 setara dengan…',
      ['255.0.0.0', '255.255.0.0', '255.255.255.0', '255.255.255.255'],
      0,
      'Prefix /8 memiliki subnet mask 255.0.0.0.',
    ),
    Question(
      'Alamat 127.0.0.1 dikenal sebagai…',
      ['Loopback', 'Broadcast', 'Network', 'Gateway'],
      0,
      '127.0.0.1 merupakan alamat loopback IPv4.',
    ),
    Question(
      'Salah satu tujuan konfigurasi IP address adalah agar perangkat dapat…',
      ['Berkomunikasi dalam jaringan', 'Mengubah ukuran layar', 'Memperbaiki keyboard', 'Mengatur speaker'],
      0,
      'Konfigurasi IP yang tepat memungkinkan perangkat berkomunikasi dalam jaringan.',
    ),
  ],

    // ============================================================
  // LEVEL 4 - PING TEST
  // ============================================================
  [
    Question(
      'Seorang teknisi ingin mengirim 4 paket ping ke alamat 192.168.1.10 di Windows. Perintah yang tepat adalah…',
      [
        'ipconfig 192.168.1.10 -n 4',
        'ping -n 4 192.168.1.10',
        'tracert -n 4 192.168.1.10',
        'nslookup -n 4 192.168.1.10',
      ],
      1,
      'Opsi -n pada perintah ping Windows menentukan jumlah paket Echo Request yang dikirim.',
    ),
    Question(
      'Hasil ping menunjukkan TTL=58. Informasi tersebut berkaitan dengan…',
      [
        'Jumlah paket yang berhasil diterima',
        'Waktu yang dibutuhkan paket untuk kembali',
        'Sisa batas hop paket sebelum dibuang',
        'Jumlah perangkat yang sedang terhubung',
      ],
      2,
      'TTL atau Time To Live berkurang setiap kali paket melewati router. Nilainya membatasi umur paket dalam jaringan.',
    ),
    Question(
      'Hasil ping menunjukkan time=12ms. Artinya adalah…',
      [
        'Waktu perjalanan pulang-pergi paket sekitar 12 milidetik',
        'Paket melewati 12 router',
        'Kecepatan internet tepat 12 Mbps',
        'Terdapat 12 paket yang hilang',
      ],
      0,
      'Nilai time pada hasil ping menunjukkan waktu round-trip antara pengirim dan tujuan.',
    ),
    Question(
      'Empat paket ping dikirim, tetapi tidak ada balasan yang diterima. Kesimpulan paling tepat adalah…',
      [
        'Alamat IP tujuan pasti salah',
        'Host pasti dalam keadaan mati',
        'Kabel jaringan pasti terputus',
        'Tidak ada balasan ICMP yang diterima selama pengujian',
      ],
      3,
      'Ping yang gagal tidak selalu berarti host mati. Firewall, kebijakan jaringan, atau gangguan koneksi juga dapat menyebabkan tidak ada balasan.',
    ),
    Question(
      'Hasil ping menunjukkan Sent=4, Received=4, Lost=0. Berapa packet loss yang terjadi?',
      [
        '25%',
        '0%',
        '50%',
        '100%',
      ],
      1,
      'Seluruh 4 paket mendapat balasan sehingga packet loss adalah 0%.',
    ),
    Question(
      'Seorang teknisi menjalankan perintah ping 127.0.0.1. Pengujian tersebut terutama bertujuan untuk…',
      [
        'Memeriksa koneksi internet dari ISP',
        'Memeriksa koneksi komputer ke router',
        'Memeriksa fungsi TCP/IP pada komputer sendiri',
        'Memeriksa DNS server publik',
      ],
      2,
      '127.0.0.1 adalah alamat loopback yang digunakan untuk menguji fungsi jaringan pada perangkat lokal.',
    ),
    Question(
      'Komputer berhasil melakukan ping ke 192.168.1.1 yang merupakan default gateway. Hal ini menunjukkan bahwa…',
      [
        'Komputer dapat menjangkau gateway melalui jaringan lokal',
        'Seluruh website di internet pasti dapat dibuka',
        'DNS server pasti bekerja dengan benar',
        'Koneksi internet dari ISP pasti tidak bermasalah',
      ],
      0,
      'Ping ke gateway menguji keterjangkauan perangkat gateway dari komputer, tetapi belum membuktikan akses internet berfungsi.',
    ),
    Question(
      'Ping ke alamat IP berhasil, tetapi ping ke nama domain gagal. Hal pertama yang patut diperiksa adalah…',
      [
        'Kondisi monitor komputer',
        'Kecepatan kipas prosesor',
        'Kapasitas penyimpanan komputer',
        'Konfigurasi dan layanan DNS',
      ],
      3,
      'Jika IP dapat dijangkau tetapi nama domain gagal diresolusi, DNS merupakan salah satu komponen utama yang perlu diperiksa.',
    ),
    Question(
      'Saat melakukan ping muncul pesan "Destination Host Unreachable". Makna yang paling tepat adalah…',
      [
        'Server DNS berhasil menerjemahkan nama domain',
        'Perangkat atau router yang mengirim pesan tidak memiliki jalur untuk mencapai tujuan',
        'Seluruh paket berhasil diterima oleh tujuan',
        'Waktu respons jaringan berada di bawah 1 ms',
      ],
      1,
      'Pesan tersebut menunjukkan bahwa tujuan tidak dapat dijangkau melalui jalur jaringan yang tersedia.',
    ),
    Question(
      'Pada Windows, opsi -t dalam perintah ping digunakan untuk…',
      [
        'Mengirim satu paket saja',
        'Mengubah alamat IP menjadi DNS',
        'Mengirim ping secara terus-menerus sampai dihentikan',
        'Menampilkan tabel routing',
      ],
      2,
      'Opsi -t menjalankan ping secara berulang sampai pengguna menghentikannya, biasanya dengan Ctrl+C.',
    ),
    Question(
      'Perintah ping pada Windows yang menggunakan opsi -n 10 memiliki arti…',
      [
        'Mengirim 10 paket permintaan ping',
        'Menunggu selama 10 detik sebelum mulai',
        'Menguji 10 alamat IP sekaligus',
        'Melewati 10 router menuju tujuan',
      ],
      0,
      'Opsi -n menentukan jumlah permintaan Echo Request yang dikirim pada Windows.',
    ),
    Question(
      'Hasil ping menunjukkan waktu respons yang berubah-ubah dari 5 ms menjadi 180 ms. Kondisi ini dapat mengindikasikan…',
      [
        'Alamat IP berubah setiap detik',
        'DNS selalu mengalami kegagalan',
        'Seluruh paket ping mengalami kehilangan',
        'Latensi jaringan tidak stabil atau mengalami jitter',
      ],
      3,
      'Perubahan waktu respons dapat menunjukkan variasi latensi atau jitter pada jaringan.',
    ),
    Question(
      'Empat paket dikirim dan satu paket tidak mendapatkan balasan. Berapa packet loss-nya?',
      [
        '10%',
        '25%',
        '50%',
        '75%',
      ],
      1,
      'Satu dari empat paket hilang, sehingga packet loss adalah 1/4 × 100% = 25%.',
    ),
    Question(
      'Alamat 127.0.0.1 digunakan dalam pengujian jaringan karena…',
      [
        'Merupakan alamat broadcast seluruh jaringan',
        'Merupakan alamat gateway bawaan semua router',
        'Mengarah kembali ke perangkat lokal itu sendiri',
        'Merupakan alamat DNS publik',
      ],
      2,
      'Alamat loopback mengarahkan komunikasi kembali ke perangkat yang menjalankan pengujian.',
    ),
    Question(
      'Ping ke gateway berhasil, tetapi ping ke alamat IP internet gagal. Kemungkinan pemeriksaan berikutnya adalah…',
      [
        'Jalur routing keluar, koneksi WAN, atau kebijakan firewall',
        'Resolusi ukuran layar komputer',
        'Pengaturan bahasa sistem operasi',
        'Kondisi keyboard dan mouse',
      ],
      0,
      'Koneksi lokal ke gateway sudah terbukti, sehingga jalur keluar menuju internet dan kebijakan jaringan perlu diperiksa.',
    ),
    Question(
      'Mengapa ping yang berhasil tidak selalu membuktikan bahwa aplikasi web dapat digunakan?',
      [
        'Ping hanya dapat digunakan pada jaringan wireless',
        'Ping selalu mengirim data melalui port 80',
        'Ping menguji kapasitas RAM server',
        'Ping menguji ICMP, sedangkan aplikasi web menggunakan layanan dan protokol yang berbeda',
      ],
      3,
      'Ping menguji keterjangkauan melalui ICMP. Layanan web juga bergantung pada DNS, TCP, TLS, server, dan port aplikasi.',
    ),
    Question(
      'Seorang teknisi ingin mengetahui jalur router yang dilewati paket menuju server. Perintah yang lebih tepat adalah…',
      [
        'ipconfig',
        'tracert',
        'getmac',
        'hostname',
      ],
      1,
      'Tracert pada Windows membantu menampilkan tahapan hop router menuju alamat tujuan.',
    ),
    Question(
      'Hasil ping menunjukkan Reply from 192.168.1.20: bytes=32 time=2ms TTL=64. Angka bytes=32 menunjukkan…',
      [
        'Jumlah router yang dilewati',
        'Jumlah perangkat dalam LAN',
        'Ukuran data ICMP yang dikirim dalam pengujian tersebut',
        'Kecepatan transfer jaringan sebesar 32 Mbps',
      ],
      2,
      'Bytes menunjukkan ukuran data pada permintaan ping yang digunakan dalam pengujian.',
    ),
    Question(
      'Jika ping menunjukkan packet loss 100%, tindakan paling tepat adalah…',
      [
        'Memeriksa koneksi fisik, konfigurasi IP, gateway, dan kemungkinan pemblokiran ICMP',
        'Langsung menyimpulkan bahwa komputer tujuan rusak',
        'Menghapus seluruh file sistem operasi',
        'Mengganti DNS tanpa melakukan pemeriksaan lain',
      ],
      0,
      'Packet loss 100% berarti tidak ada balasan yang diterima. Pemeriksaan perlu dilakukan secara bertahap agar penyebabnya diketahui.',
    ),
    Question(
      'Dalam pengujian jaringan, nilai latency yang lebih kecil umumnya menunjukkan…',
      [
        'Jumlah perangkat yang lebih banyak',
        'Bandwidth selalu lebih besar',
        'Packet loss pasti 100%',
        'Waktu respons komunikasi yang lebih cepat',
      ],
      3,
      'Latency adalah waktu tunda komunikasi. Semakin kecil nilainya, semakin cepat respons jaringan dalam kondisi pengukuran tersebut.',
    ),
  ],

  // ============================================================
  // LEVEL 5 - TROUBLESHOOTING
  // ============================================================
  [
    Question(
      'Komputer mendapatkan alamat IP 169.254.20.15 secara otomatis. Penyebab yang paling mungkin adalah…',
      [
        'Komputer berhasil memperoleh IP dari DNS',
        'Komputer gagal memperoleh alamat IP dari server DHCP',
        'Router memberikan alamat IP publik',
        'Firewall mengubah alamat MAC komputer',
      ],
      1,
      'Alamat 169.254.x.x termasuk APIPA yang biasanya muncul ketika perangkat tidak berhasil memperoleh konfigurasi IP dari DHCP.',
    ),
    Question(
      'Komputer A dapat melakukan ping ke 8.8.8.8, tetapi tidak dapat membuka website menggunakan nama domain. Masalah yang paling mungkin adalah…',
      [
        'Kabel LAN pasti putus',
        'Switch tidak mendapatkan listrik',
        'Konfigurasi DNS mengalami masalah',
        'Alamat MAC komputer berubah',
      ],
      2,
      'Akses ke IP berhasil, tetapi nama domain gagal digunakan. Kondisi ini mengarah pada masalah resolusi DNS.',
    ),
    Question(
      'Dua komputer dalam satu LAN menggunakan alamat IP 192.168.1.10/24. Dampak yang mungkin terjadi adalah…',
      [
        'Konflik alamat IP yang menyebabkan komunikasi terganggu',
        'Bandwidth jaringan otomatis menjadi dua kali lipat',
        'Kedua komputer otomatis berubah menjadi server DHCP',
        'Router menghapus subnet mask secara otomatis',
      ],
      0,
      'Dua perangkat dalam jaringan yang sama tidak boleh menggunakan alamat IP host yang sama.',
    ),
    Question(
      'Lampu indikator port switch mati setelah komputer disambungkan. Langkah awal yang paling tepat adalah…',
      [
        'Mengubah alamat DNS menjadi publik',
        'Menghapus driver seluruh perangkat',
        'Mengganti sistem operasi komputer',
        'Memeriksa kabel, konektor, dan port jaringan',
      ],
      3,
      'Pemeriksaan fisik merupakan langkah awal untuk memastikan koneksi Ethernet terbentuk dengan benar.',
    ),
    Question(
      'Komputer dapat berkomunikasi dengan perangkat satu LAN, tetapi tidak dapat mengakses jaringan luar. Komponen yang perlu diperiksa adalah…',
      [
        'Resolusi layar',
        'Default gateway dan jalur routing',
        'Nama pengguna komputer',
        'Ukuran penyimpanan hard disk',
      ],
      1,
      'Default gateway digunakan untuk meneruskan trafik menuju jaringan di luar subnet lokal.',
    ),
    Question(
      'Sebuah komputer memiliki IP 192.168.1.20/24 dan gateway 192.168.2.1. Mengapa konfigurasi ini patut dicurigai?',
      [
        'Gateway harus selalu menggunakan alamat 127.0.0.1',
        'Alamat IP komputer tidak boleh berakhiran .20',
        'Gateway berada di subnet berbeda dan mungkin tidak dapat dijangkau langsung',
        'Subnet /24 tidak dapat menggunakan router',
      ],
      2,
      'Dengan konfigurasi biasa tanpa routing khusus, gateway harus dapat dijangkau melalui jaringan lokal komputer.',
    ),
    Question(
      'Pengguna mengeluh koneksi sering terputus ketika kabel LAN digerakkan. Penyebab yang paling mungkin adalah…',
      [
        'Konektor atau kabel mengalami kerusakan fisik',
        'DNS server terlalu cepat',
        'Subnet mask terlalu panjang',
        'Alamat loopback tidak aktif',
      ],
      0,
      'Koneksi yang berubah ketika kabel digerakkan mengarah pada masalah kabel, konektor, atau port.',
    ),
    Question(
      'Komputer dapat melakukan ping ke gateway, tetapi tidak dapat melakukan ping ke IP internet. Pemeriksaan lanjutan yang paling tepat adalah…',
      [
        'Mengubah resolusi monitor',
        'Menghapus seluruh aplikasi',
        'Mengganti nama komputer',
        'Memeriksa koneksi WAN router dan tabel routing',
      ],
      3,
      'Keberhasilan ping ke gateway menunjukkan koneksi lokal berjalan. Jalur WAN dan routing perlu diperiksa selanjutnya.',
    ),
    Question(
      'Sebuah komputer dapat mengakses website menggunakan IP server, tetapi gagal ketika menggunakan nama domain. Perintah yang membantu memeriksa resolusi nama adalah…',
      [
        'format',
        'nslookup',
        'taskkill',
        'diskpart',
      ],
      1,
      'Nslookup digunakan untuk memeriksa proses resolusi nama domain melalui DNS.',
    ),
    Question(
      'Setelah DHCP diaktifkan, komputer masih menggunakan alamat IP lama yang tidak sesuai dengan jaringan. Langkah yang dapat dilakukan di Windows adalah…',
      [
        'Menjalankan tracert berulang kali',
        'Menghapus seluruh partisi hard disk',
        'Menjalankan ipconfig /release lalu ipconfig /renew',
        'Mengubah nama komputer menjadi nama router',
      ],
      2,
      'Perintah ipconfig /release melepaskan konfigurasi DHCP saat ini, sedangkan ipconfig /renew meminta konfigurasi baru.',
    ),
    Question(
      'Komputer A dapat ping ke komputer B, tetapi tidak dapat mengakses folder bersama. Penyebab yang mungkin adalah…',
      [
        'Pengaturan sharing, izin akses, atau firewall pada komputer B',
        'Alamat loopback komputer A terlalu tinggi',
        'Subnet mask selalu berubah ketika berbagi folder',
        'Kabel fiber optic tidak memiliki konektor RJ-45',
      ],
      0,
      'Ping hanya menguji keterjangkauan ICMP. Akses folder bersama memerlukan layanan sharing dan izin yang sesuai.',
    ),
    Question(
      'Sebuah jaringan mengalami konflik IP setelah banyak perangkat dihubungkan. Solusi yang paling tepat adalah…',
      [
        'Memberikan IP yang sama kepada seluruh perangkat',
        'Menghapus semua alamat gateway',
        'Mematikan switch utama secara permanen',
        'Meninjau alokasi IP statis dan DHCP agar tidak saling tumpang tindih',
      ],
      3,
      'Rentang IP statis harus direncanakan agar tidak bertabrakan dengan alamat yang dibagikan oleh DHCP.',
    ),
    Question(
      'Komputer memperoleh IP, subnet mask, dan gateway dengan benar, tetapi tidak dapat mengakses website. Pemeriksaan berikutnya yang masuk akal adalah…',
      [
        'Mengganti keyboard',
        'Menguji DNS, konektivitas keluar, dan akses ke layanan web',
        'Menghapus driver audio',
        'Mengubah resolusi layar',
      ],
      1,
      'Konfigurasi IP yang benar belum menjamin seluruh layanan berjalan. DNS, routing, firewall, dan layanan web tetap perlu diperiksa.',
    ),
    Question(
      'Satu komputer tidak dapat terhubung ke jaringan, sedangkan komputer lain pada switch yang sama normal. Pemeriksaan yang paling efisien adalah…',
      [
        'Mengganti seluruh switch',
        'Mematikan semua komputer di ruangan',
        'Memeriksa kabel, port, NIC, dan konfigurasi IP komputer tersebut',
        'Mengganti konfigurasi DNS semua komputer',
      ],
      2,
      'Karena perangkat lain normal, pemeriksaan dapat difokuskan pada jalur dan konfigurasi komputer yang bermasalah.',
    ),
    Question(
      'Pengguna dapat membuka website melalui HTTP tetapi gagal menggunakan HTTPS. Komponen yang patut diperiksa adalah…',
      [
        'Koneksi dan pengaturan TLS, sertifikat, waktu sistem, atau firewall',
        'Jumlah port USB pada komputer',
        'Ukuran RAM virtual saja',
        'Nama workgroup komputer',
      ],
      0,
      'HTTPS menggunakan TLS. Masalah sertifikat, waktu sistem, konfigurasi TLS, atau penyaringan jaringan dapat mengganggu akses.',
    ),
    Question(
      'Setelah mengganti router, seluruh komputer kehilangan akses ke jaringan luar meskipun masih terhubung ke switch. Hal pertama yang perlu diperiksa adalah…',
      [
        'Warna kabel LAN',
        'Nama folder bersama',
        'Pengaturan wallpaper komputer',
        'Konfigurasi WAN, LAN, DHCP, dan default gateway pada router baru',
      ],
      3,
      'Penggantian router dapat mengubah konfigurasi jaringan. Parameter WAN, LAN, DHCP, dan gateway harus diperiksa.',
    ),
    Question(
      'Hasil ipconfig menunjukkan alamat IP 192.168.1.25 dengan subnet mask 255.255.255.0, tetapi gateway kosong. Dampak yang paling mungkin adalah…',
      [
        'Komputer tidak dapat berkomunikasi dengan perangkat satu LAN',
        'Komputer mungkin tetap berkomunikasi dalam LAN, tetapi tidak memiliki jalur default ke jaringan lain',
        'Komputer otomatis memperoleh dua alamat IP publik',
        'Semua layanan DNS pasti berhenti',
      ],
      1,
      'Tanpa default gateway, komunikasi dalam subnet lokal masih dapat berjalan, tetapi akses ke jaringan lain biasanya tidak memiliki jalur default.',
    ),
    Question(
      'Sebuah komputer menunjukkan koneksi Ethernet aktif, tetapi tidak dapat berkomunikasi dengan perangkat satu subnet. Pemeriksaan yang relevan adalah…',
      [
        'Kecerahan monitor dan volume speaker',
        'Versi aplikasi pengolah kata',
        'Alamat IP, subnet mask, konflik IP, dan aturan firewall',
        'Kapasitas baterai keyboard',
      ],
      2,
      'Koneksi fisik aktif belum menjamin konfigurasi logis benar. IP, subnet mask, konflik alamat, dan firewall perlu diperiksa.',
    ),
    Question(
      'Saat melakukan troubleshooting, mengapa teknisi sebaiknya mengubah satu pengaturan dalam satu waktu?',
      [
        'Agar dampak setiap perubahan dapat diketahui dan sumber masalah lebih mudah diidentifikasi',
        'Agar semua perangkat otomatis mendapat IP publik',
        'Agar proses ping tidak menggunakan ICMP',
        'Agar router tidak membutuhkan konfigurasi',
      ],
      0,
      'Perubahan bertahap memudahkan teknisi mengetahui pengaturan mana yang memengaruhi hasil pengujian.',
    ),
    Question(
      'Setelah memperbaiki masalah jaringan, tindakan yang paling tepat adalah…',
      [
        'Langsung menutup semua aplikasi tanpa pengujian',
        'Menghapus seluruh konfigurasi jaringan',
        'Mengganti semua kabel meskipun normal',
        'Menguji kembali koneksi dan mendokumentasikan penyebab serta perbaikannya',
      ],
      3,
      'Pengujian ulang memastikan perbaikan berhasil, sedangkan dokumentasi membantu penanganan masalah serupa di kemudian hari.',
    ),
  ],

  // ============================================================
  // LEVEL 6 - TOPOLOGI & SUBNETTING
  // ============================================================
  [
    Question(
      'Sebuah kantor membutuhkan jaringan untuk 50 perangkat host dalam satu subnet IPv4. Prefix paling kecil yang masih menyediakan jumlah host usable mencukupi adalah…',
      [
        '/27',
        '/26',
        '/28',
        '/29',
      ],
      1,
      'Prefix /26 memiliki 6 bit host, sehingga menyediakan 64 alamat atau 62 host usable. Prefix /27 hanya menyediakan 30 host usable.',
    ),
    Question(
      'Alamat IP 192.168.10.77/27 berada pada network address…',
      [
        '192.168.10.0',
        '192.168.10.32',
        '192.168.10.64',
        '192.168.10.96',
      ],
      2,
      'Prefix /27 memiliki ukuran blok 32 alamat. Alamat 77 berada pada rentang 64 sampai 95, sehingga network address-nya adalah 192.168.10.64.',
    ),
    Question(
      'Untuk jaringan 192.168.5.190/28, alamat broadcast yang benar adalah…',
      [
        '192.168.5.175',
        '192.168.5.190',
        '192.168.5.207',
        '192.168.5.191',
      ],
      3,
      'Prefix /28 memiliki blok 16 alamat. Alamat 190 berada pada blok 176–191, sehingga broadcast-nya adalah 192.168.5.191.',
    ),
    Question(
      'Berapa jumlah host usable pada subnet IPv4 dengan prefix /29?',
      [
        '6 host',
        '8 host',
        '14 host',
        '30 host',
      ],
      0,
      'Prefix /29 menyisakan 3 bit host. Jumlah alamatnya 2^3 = 8, dikurangi network dan broadcast menjadi 6 host usable.',
    ),
    Question(
      'Subnet mask yang sesuai dengan prefix /27 adalah…',
      [
        '255.255.255.192',
        '255.255.255.224',
        '255.255.255.240',
        '255.255.255.248',
      ],
      1,
      'Prefix /27 memiliki 27 bit bernilai 1 sehingga subnet mask-nya adalah 255.255.255.224.',
    ),
    Question(
      'Sebuah jaringan 192.168.1.0/24 akan dibagi menjadi minimal 4 subnet dengan ukuran sama. Prefix baru yang tepat adalah…',
      [
        '/25',
        '/27',
        '/26',
        '/28',
      ],
      2,
      'Membagi /24 menjadi 4 subnet membutuhkan 2 bit tambahan untuk subnetting. Prefix baru menjadi /26.',
    ),
    Question(
      'Berapakah jumlah alamat IP total dalam subnet /23?',
      [
        '128 alamat',
        '256 alamat',
        '1024 alamat',
        '512 alamat',
      ],
      3,
      'Prefix /23 menyisakan 9 bit host. Jumlah alamat total adalah 2^9 = 512 alamat.',
    ),
    Question(
      'Network address dari 192.168.1.130/26 adalah…',
      [
        '192.168.1.128',
        '192.168.1.64',
        '192.168.1.0',
        '192.168.1.192',
      ],
      0,
      'Ukuran blok /26 adalah 64. Alamat 130 berada dalam rentang 128–191 sehingga network address-nya adalah 192.168.1.128.',
    ),
    Question(
      'Broadcast address untuk jaringan 192.168.1.128/26 adalah…',
      [
        '192.168.1.190',
        '192.168.1.191',
        '192.168.1.192',
        '192.168.1.255',
      ],
      1,
      'Rentang subnet 192.168.1.128/26 adalah 128 sampai 191. Alamat terakhir, yaitu .191, merupakan broadcast.',
    ),
    Question(
      'Berapa jumlah host usable pada subnet /24 dalam penggunaan IPv4 biasa?',
      [
        '256 host',
        '128 host',
        '254 host',
        '255 host',
      ],
      2,
      'Subnet /24 memiliki 256 alamat total. Satu alamat digunakan sebagai network address dan satu sebagai broadcast, sehingga tersedia 254 host usable.',
    ),
    Question(
      'Sebuah jaringan memerlukan 12 host usable. Prefix paling kecil yang memenuhi kebutuhan tersebut adalah…',
      [
        '/28',
        '/29',
        '/30',
        '/27',
      ],
      0,
      'Prefix /28 menyediakan 16 alamat total atau 14 host usable. Prefix /29 hanya menyediakan 6 host usable.',
    ),
    Question(
      'Alamat 192.168.20.64/26 merupakan…',
      [
        'Alamat broadcast',
        'Alamat host pertama',
        'Alamat host terakhir',
        'Network address',
      ],
      3,
      'Ukuran blok /26 adalah 64. Alamat .64 merupakan awal blok subnet sehingga menjadi network address.',
    ),
    Question(
      'Sebuah jaringan menggunakan prefix /25. Berapa jumlah host usable yang tersedia?',
      [
        '128',
        '126',
        '254',
        '62',
      ],
      1,
      'Prefix /25 menyisakan 7 bit host. Jumlah alamat 128, dikurangi network dan broadcast, menjadi 126 host usable.',
    ),
    Question(
      'Dua komputer memiliki konfigurasi 192.168.1.10/25 dan 192.168.1.130/25. Pernyataan yang benar adalah…',
      [
        'Keduanya pasti berada pada subnet yang sama',
        'Keduanya menggunakan alamat broadcast',
        'Keduanya berada pada subnet yang berbeda',
        'Keduanya menggunakan alamat loopback',
      ],
      2,
      'Subnet /25 membagi jaringan menjadi blok 0–127 dan 128–255. Alamat .10 berada pada blok pertama, sedangkan .130 berada pada blok kedua.',
    ),
    Question(
      'Prefix /30 biasanya menyediakan berapa alamat host usable?',
      [
        '2 host',
        '4 host',
        '6 host',
        '14 host',
      ],
      0,
      'Prefix /30 menyisakan 2 bit host sehingga memiliki 4 alamat total dan 2 host usable dalam subnet IPv4 biasa.',
    ),
    Question(
      'Sebuah kantor memiliki jaringan 192.168.10.0/24 dan ingin membuat 8 subnet dengan ukuran sama. Prefix yang diperlukan adalah…',
      [
        '/25',
        '/26',
        '/28',
        '/27',
      ],
      3,
      'Untuk memperoleh 8 subnet dibutuhkan 3 bit subnet tambahan karena 2^3 = 8. Prefix /24 berubah menjadi /27.',
    ),
    Question(
      'Network address dari 10.10.8.0/23 mencakup rentang alamat…',
      [
        '10.10.8.0 sampai 10.10.8.255',
        '10.10.8.0 sampai 10.10.9.255',
        '10.10.8.0 sampai 10.10.10.255',
        '10.10.9.0 sampai 10.10.10.255',
      ],
      1,
      'Prefix /23 memiliki ukuran blok 2 pada oktet ketiga. Jaringan dimulai dari 10.10.8.0 dan berakhir pada 10.10.9.255.',
    ),
    Question(
      'Pada subnet 192.168.1.8/30, alamat host usable yang benar adalah…',
      [
        '192.168.1.8 dan 192.168.1.11',
        '192.168.1.8 dan 192.168.1.9',
        '192.168.1.9 dan 192.168.1.10',
        '192.168.1.10 dan 192.168.1.11',
      ],
      2,
      'Subnet /30 memiliki 4 alamat. Untuk blok .8–.11, alamat .8 adalah network, .11 broadcast, sedangkan .9 dan .10 adalah host usable.',
    ),
    Question(
      'Topologi yang menyediakan beberapa jalur koneksi antarperangkat sehingga memiliki redundansi tinggi adalah…',
      [
        'Mesh',
        'Bus',
        'Star',
        'Ring',
      ],
      0,
      'Topologi mesh menyediakan banyak jalur koneksi antarperangkat. Jika satu jalur terganggu, jalur lain dapat digunakan apabila tersedia.',
    ),
    Question(
      'Jika perangkat pusat pada topologi star mengalami kerusakan, dampak yang paling mungkin adalah…',
      [
        'Hanya satu kabel yang berubah menjadi fiber optic',
        'Seluruh jaringan otomatis berpindah ke topologi bus',
        'Semua komputer berubah alamat IP',
        'Komunikasi perangkat yang bergantung pada perangkat pusat terganggu',
      ],
      3,
      'Topologi star bergantung pada perangkat pusat seperti switch. Jika perangkat pusat gagal, komunikasi melalui perangkat tersebut akan terganggu.',
    ),
    Question(
      'Tujuan utama penggunaan subnetting pada jaringan komputer adalah…',
      [
        'Mengubah alamat MAC menjadi alamat IP',
        'Membagi jaringan menjadi beberapa jaringan yang lebih kecil dan terkelola',
        'Menghilangkan kebutuhan router pada semua jaringan',
        'Meningkatkan kecepatan prosesor komputer',
      ],
      1,
      'Subnetting membagi jaringan menjadi beberapa subnet agar alokasi alamat, pengelolaan, dan pemisahan jaringan lebih terstruktur.',
    ),
  ],

  // ============================================================
  // LEVEL 7 - UJIAN AKHIR JARINGAN
  // ============================================================
  [
    Question(
      'Sebuah komputer memperoleh IP 169.254.10.25, sedangkan komputer lain memperoleh IP dari jaringan 192.168.1.0/24. Masalah yang paling mungkin terjadi adalah…',
      [
        'Komputer pertama gagal memperoleh konfigurasi IP dari DHCP',
        'Komputer pertama menggunakan DNS publik',
        'Komputer kedua mengalami konflik alamat MAC',
        'Router mengubah semua IP menjadi alamat broadcast',
      ],
      0,
      'Alamat 169.254.x.x merupakan APIPA yang biasanya muncul ketika komputer gagal memperoleh alamat dari DHCP.',
    ),
    Question(
      'Pengguna dapat melakukan ping ke 8.8.8.8, tetapi tidak dapat membuka google.com. Komponen yang paling perlu diperiksa adalah…',
      [
        'Switch pada port keyboard',
        'Konektor HDMI',
        'Layanan dan konfigurasi DNS',
        'Kapasitas hard disk',
      ],
      2,
      'Keberhasilan ping ke IP menunjukkan tujuan IP dapat dijangkau. Kegagalan menggunakan nama domain mengarah pada pemeriksaan DNS.',
    ),
    Question(
      'Sebuah jaringan memiliki alamat 192.168.10.0/24. Jika dibagi menjadi 4 subnet sama besar, berapa host usable pada setiap subnet?',
      [
        '30 host',
        '62 host',
        '126 host',
        '254 host',
      ],
      1,
      'Empat subnet dari /24 menghasilkan prefix /26. Setiap subnet memiliki 64 alamat total atau 62 host usable.',
    ),
    Question(
      'Seorang teknisi ingin menghubungkan dua jaringan berbeda, yaitu 192.168.1.0/24 dan 192.168.2.0/24. Perangkat yang paling tepat digunakan untuk meneruskan paket antarjaringan adalah…',
      [
        'Hub',
        'Repeater',
        'Access Point',
        'Router',
      ],
      3,
      'Router meneruskan paket berdasarkan alamat IP dan tabel routing untuk menghubungkan jaringan yang berbeda.',
    ),
    Question(
      'Sebuah komputer memiliki IP 192.168.1.20/24 dan gateway 192.168.1.1. Ketika mengakses server di jaringan lain, perangkat pertama yang menjadi tujuan pengiriman paket adalah…',
      [
        'Default gateway 192.168.1.1',
        'Alamat broadcast 192.168.1.255',
        'Alamat loopback 127.0.0.1',
        'Alamat network 192.168.1.0',
      ],
      0,
      'Untuk tujuan di luar subnet lokal, komputer mengirim paket ke default gateway agar diteruskan menuju jaringan tujuan.',
    ),
    Question(
      'DNS memiliki fungsi utama dalam jaringan komputer, yaitu…',
      [
        'Membagikan alamat IP otomatis kepada client',
        'Mengubah alamat MAC menjadi alamat IP',
        'Menerjemahkan nama domain menjadi alamat IP',
        'Membatasi lalu lintas berdasarkan aturan keamanan',
      ],
      2,
      'DNS membantu menerjemahkan nama domain menjadi alamat IP yang digunakan perangkat untuk berkomunikasi.',
    ),
    Question(
      'DHCP menggunakan mekanisme DORA. Urutan proses yang benar adalah…',
      [
        'Discover, Request, Offer, Acknowledge',
        'Discover, Offer, Request, Acknowledge',
        'Offer, Discover, Acknowledge, Request',
        'Request, Offer, Discover, Acknowledge',
      ],
      1,
      'DORA merupakan urutan DHCP: Discover, Offer, Request, dan Acknowledge.',
    ),
    Question(
      'Sebuah firewall dikonfigurasi untuk menolak koneksi masuk dari alamat IP tertentu. Fungsi yang sedang diterapkan adalah…',
      [
        'Penerjemahan nama domain',
        'Pembagian alamat IP otomatis',
        'Pengaturan jalur routing',
        'Penyaringan lalu lintas berdasarkan aturan keamanan',
      ],
      3,
      'Firewall menerapkan aturan untuk mengizinkan atau menolak lalu lintas jaringan berdasarkan kebijakan keamanan.',
    ),
    Question(
      'Sebuah jaringan menggunakan subnet mask 255.255.255.192. Prefix CIDR yang sesuai adalah…',
      [
        '/26',
        '/24',
        '/27',
        '/28',
      ],
      0,
      'Subnet mask 255.255.255.192 memiliki 26 bit bernilai 1 sehingga setara dengan prefix /26.',
    ),
    Question(
      'Komputer A memiliki IP 192.168.1.15/24 dan komputer B memiliki IP 192.168.1.200/24. Keduanya dapat berkomunikasi langsung dalam LAN karena…',
      [
        'Keduanya menggunakan alamat IP yang sama',
        'Keduanya merupakan alamat broadcast',
        'Keduanya berada dalam subnet yang sama dan memiliki alamat host berbeda',
        'Keduanya menggunakan alamat loopback',
      ],
      2,
      'Kedua alamat berada pada jaringan 192.168.1.0/24 dan menggunakan alamat host yang berbeda.',
    ),
    Question(
      'Sebuah perusahaan ingin menghubungkan perangkat wireless ke jaringan kabel yang sudah tersedia. Perangkat yang berfungsi sebagai titik akses wireless adalah…',
      [
        'Patch panel',
        'Access Point',
        'Modem analog',
        'Repeater USB',
      ],
      1,
      'Access Point menyediakan koneksi wireless dan menghubungkan perangkat Wi-Fi ke jaringan yang tersedia.',
    ),
    Question(
      'Komputer berhasil melakukan ping ke gateway tetapi gagal mengakses server pada jaringan lain. Pengujian lanjutan yang paling relevan adalah…',
      [
        'Mengubah ukuran font',
        'Memeriksa kapasitas RAM',
        'Mengganti nama komputer',
        'Memeriksa routing dan konektivitas pada jaringan tujuan',
      ],
      3,
      'Ping ke gateway hanya membuktikan koneksi lokal ke gateway. Jalur routing menuju jaringan tujuan tetap harus diperiksa.',
    ),
    Question(
      'Pada komunikasi Ethernet dalam satu LAN, perangkat menggunakan informasi alamat MAC untuk…',
      [
        'Meneruskan frame menuju perangkat tujuan pada jaringan lokal',
        'Menentukan nama domain website',
        'Menentukan subnet mask secara otomatis',
        'Mengatur jumlah hop pada router',
      ],
      0,
      'Switch menggunakan alamat MAC untuk meneruskan frame ke port yang sesuai dalam jaringan lokal.',
    ),
    Question(
      'Ketika komputer ingin mengirim data ke perangkat lain dalam LAN tetapi belum mengetahui alamat MAC tujuan, protokol yang umumnya digunakan pada IPv4 adalah…',
      [
        'DNS',
        'DHCP',
        'ARP',
        'HTTP',
      ],
      2,
      'ARP digunakan untuk mengetahui alamat MAC yang berkaitan dengan alamat IPv4 pada jaringan lokal.',
    ),
    Question(
      'Sebuah jaringan menggunakan topologi star dengan satu switch pusat. Jika satu kabel menuju komputer rusak, dampak yang paling mungkin adalah…',
      [
        'Seluruh komputer langsung kehilangan koneksi',
        'Komputer yang menggunakan kabel tersebut kehilangan koneksi, sedangkan jalur lain dapat tetap berjalan',
        'Router otomatis berubah menjadi access point',
        'Seluruh alamat IP berubah menjadi alamat publik',
      ],
      1,
      'Pada topologi star, setiap perangkat memiliki jalur tersendiri menuju perangkat pusat. Kerusakan satu kabel umumnya hanya memengaruhi perangkat pada jalur tersebut.',
    ),
    Question(
      'Sebuah server web menggunakan HTTPS. Port standar yang umumnya digunakan untuk layanan tersebut adalah…',
      [
        '21',
        '53',
        '80',
        '443',
      ],
      3,
      'HTTPS umumnya menggunakan TCP port 443, sedangkan HTTP umumnya menggunakan TCP port 80.',
    ),
    Question(
      'Sebuah subnet menggunakan prefix /28. Berapa jumlah alamat IP total dan host usable pada subnet tersebut?',
      [
        '16 alamat total dan 14 host usable',
        '16 alamat total dan 16 host usable',
        '32 alamat total dan 30 host usable',
        '32 alamat total dan 28 host usable',
      ],
      0,
      'Prefix /28 menyisakan 4 bit host. Jumlah alamat adalah 2^4 = 16, dengan 14 host usable pada subnet IPv4 biasa.',
    ),
    Question(
      'Fungsi NAT pada router yang menghubungkan jaringan lokal ke internet adalah…',
      [
        'Menerjemahkan nama domain menjadi IP',
        'Membagikan alamat MAC kepada switch',
        'Menerjemahkan alamat IP antara jaringan lokal dan jaringan lain sesuai konfigurasi NAT',
        'Mengubah sinyal digital menjadi cahaya',
      ],
      2,
      'NAT menerjemahkan alamat IP. Salah satu penggunaan umumnya adalah menerjemahkan alamat private jaringan lokal menjadi alamat publik.',
    ),
    Question(
      'Seorang teknisi menemukan bahwa seluruh komputer dapat mengakses IP server, tetapi aplikasi web tetap tidak bisa dibuka. Pemeriksaan yang paling tepat adalah…',
      [
        'Mengganti seluruh alamat IP komputer',
        'Memeriksa layanan web, port, firewall, dan konfigurasi aplikasi server',
        'Menghapus semua tabel alamat MAC pada komputer',
        'Mengganti topologi jaringan menjadi bus',
      ],
      1,
      'Ping yang berhasil tidak menjamin layanan web aktif. Server, port layanan, firewall, dan aplikasi perlu diperiksa.',
    ),
    Question(
      'Dalam sebuah jaringan, administrator ingin memisahkan jaringan staf dan tamu meskipun menggunakan switch yang sama. Teknologi yang dapat digunakan adalah…',
      [
        'TTL',
        'ICMP',
        'APIPA',
        'VLAN',
      ],
      3,
      'VLAN memungkinkan pemisahan jaringan secara logis pada infrastruktur switch yang mendukung VLAN.',
    ),
  ],
];