import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Portal Mahasantri PeTIK',
      theme: ThemeData(
        colorScheme: .fromSeed(
          seedColor: const Color.fromARGB(255, 0, 44, 119),
        ),
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => LoginScreen(),
        '/beranda': (context) => BerandaScreen(),
        '/detail-modul': (context) => DetailModulScreen(),
      },

      debugShowCheckedModeBanner: false,
    );
  }
}

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();

  @override
  void dispose() {
    emailController.dispose();
    super.dispose();
  }

  String? email;

  bool sembunyikanSandi = true;

  String? kelas;
  String shiftTerpilih = 'Pagi (08.00)';
  bool setuju = false;

  DateTime tanggal = DateTime.now();

  String formatTanggal(DateTime date) {
    const namaBulan = [
      'Januari',
      'Februari',
      'Maret',
      'April',
      'Mei',
      'Juni',
      'Juli',
      'Agustus',
      'September',
      'Oktober',
      'November',
      'Desember',
    ];
    return '${date.day} ${namaBulan[date.month - 1]} ${date.year}';
  }

  void pilihTanggal() async {
    final hasil = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2030),
    );
    if (hasil != null) setState(() => tanggal = hasil);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(250, 255, 255, 255),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: 80,
                      height: 80,
                      decoration: BoxDecoration(
                        color: const Color.fromARGB(255, 0, 44, 119),
                        borderRadius: BorderRadius.circular(20.0),
                      ),
                      child: Center(
                        child: Text(
                          'P',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 35,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 16),

                Text(
                  'Masuk ke PeTIK',
                  style: TextStyle(fontSize: 23, fontWeight: FontWeight.bold),
                ),
                Text('Lengkapi data Akun untuk mulai belajar'),

                SizedBox(height: 18),

                Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    border: Border.all(
                      color: const Color.fromARGB(255, 224, 224, 224),
                    ),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Form(
                      key: formKey,
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Text(
                                'Email Mahasantri',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                              ),
                            ],
                          ),

                          SizedBox(height: 10),

                          TextFormField(
                            controller: emailController,
                            decoration: InputDecoration(
                              hintText: 'syafaat@gmail.com',
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(13),
                              ),
                            ),

                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Email Wajib diisi';
                              }
                              if (!value.contains('@')) {
                                return 'Email wajib memiliki karakter "@"';
                              }
                              return null;
                            },

                            keyboardType: TextInputType.emailAddress,
                            textInputAction: TextInputAction.next,
                          ),

                          SizedBox(height: 10),

                          Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Text(
                                'Kata Sandi',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                              ),
                            ],
                          ),

                          SizedBox(height: 10),

                          TextFormField(
                            obscureText: sembunyikanSandi,
                            decoration: InputDecoration(
                              hintText: 'Masukan kata sandi',
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(13),
                              ),
                              suffixIcon: IconButton(
                                icon: Icon(
                                  sembunyikanSandi
                                      ? Icons.visibility_off
                                      : Icons.visibility,
                                ),
                                onPressed: () {
                                  setState(() {
                                    sembunyikanSandi = !sembunyikanSandi;
                                  });
                                },
                              ),
                            ),

                            validator: (value) {
                              if (value == null || value.length < 6) {
                                return 'Minimal 6 karakter';
                              }
                              return null;
                            },

                            textInputAction: TextInputAction.next,
                          ),

                          SizedBox(height: 10),

                          Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Text(
                                'Kelas Peminatan',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                              ),
                            ],
                          ),

                          SizedBox(height: 10),

                          DropdownButtonFormField(
                            decoration: InputDecoration(
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(13),
                              ),
                              hintText: 'Pilih salah satu',
                            ),

                            initialValue: kelas,

                            items:
                                [
                                      'Mobile Development (Flutter)',
                                      'Web Development (React)',
                                      'Sistem & Jaringan',
                                    ]
                                    .map(
                                      (e) => DropdownMenuItem(
                                        value: e,
                                        child: Text(e),
                                      ),
                                    )
                                    .toList(),

                            onChanged: (nilai) {
                              setState(() => kelas = nilai);
                            },

                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Wajib pilih salah satu';
                              }
                              return null;
                            },
                          ),

                          SizedBox(height: 10),

                          Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Text(
                                'Shift Belajar',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                              ),
                            ],
                          ),

                          SizedBox(height: 10),

                          RadioGroup<String>(
                            groupValue: shiftTerpilih,
                            onChanged: (value) {
                              setState(() {
                                shiftTerpilih = value ?? 'Pagi (08.00)';
                              });
                            },
                            child: Row(
                              children: [
                                Expanded(
                                  child: RadioListTile<String>(
                                    value: 'Pagi (08.00)',
                                    contentPadding: EdgeInsets.zero,
                                    title: Text('Pagi (08.00)'),
                                  ),
                                ),

                                Expanded(
                                  child: RadioListTile<String>(
                                    value: 'Siang (13.00)',
                                    contentPadding: EdgeInsets.zero,
                                    title: Text('Siang (13.00)'),
                                  ),
                                ),
                              ],
                            ),
                          ),

                          SizedBox(height: 10),

                          Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Text(
                                'Tanggal Mulai Belajar',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                              ),
                            ],
                          ),

                          SizedBox(height: 10),

                          Container(
                            height: 50,

                            decoration: BoxDecoration(
                              color: const Color.fromARGB(255, 194, 236, 255),
                              borderRadius: BorderRadius.circular(15.0),
                              border: Border.all(
                                color: const Color.fromARGB(255, 0, 44, 119),
                              ),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 20,
                              ),
                              child: Row(
                                children: [
                                  Icon(Icons.calendar_today),
                                  SizedBox(width: 15),
                                  Text(
                                    formatTanggal(tanggal),
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  Spacer(),
                                  TextButton(
                                    onPressed: pilihTanggal,
                                    style: TextButton.styleFrom(
                                      padding: EdgeInsets.zero,
                                      minimumSize: Size.zero,
                                      tapTargetSize:
                                          MaterialTapTargetSize.shrinkWrap,
                                    ),
                                    child: Text('Pilih'),
                                  ),
                                ],
                              ),
                            ),
                          ),

                          Row(
                            children: [
                              Expanded(
                                child: CheckboxListTile(
                                  value: setuju,
                                  contentPadding: EdgeInsets.zero,

                                  onChanged: (value) {
                                    setState(() => setuju = value ?? false);
                                  },
                                ),
                              ),

                              SizedBox(width: 10),

                              Expanded(
                                flex: 6,
                                child: Text(
                                  'Saya siap mengikuti tata tertib kelas',
                                ),
                              ),
                            ],
                          ),

                          SizedBox(
                            width: double.infinity,
                            height: 45,

                            child: FilledButton(
                              onPressed: () {
                                if (!formKey.currentState!.validate()) {
                                  return;
                                }

                                if (!setuju) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content: Text(
                                        'Harap setujui tata tertib kelas terlebih dahulu!',
                                      ),
                                      backgroundColor: Colors.redAccent,
                                      duration: Duration(seconds: 3),
                                    ),
                                  );
                                  return;
                                }
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Row(
                                      children: [
                                        Icon(Icons.check, color: Colors.white),
                                        SizedBox(width: 10),
                                        Text('Login berhasil'),
                                      ],
                                    ),
                                    backgroundColor: Color.fromARGB(
                                      255,
                                      0,
                                      44,
                                      119,
                                    ),
                                    duration: Duration(seconds: 3),
                                  ),
                                );

                                Navigator.pushReplacementNamed(
                                  context,
                                  '/beranda',
                                  arguments: {
                                    'email': emailController.text,
                                    'kelas': kelas,
                                    'shift': shiftTerpilih,
                                    'tanggal': formatTanggal(tanggal),
                                  },
                                );
                              },
                              style: FilledButton.styleFrom(
                                backgroundColor: const Color.fromARGB(
                                  255,
                                  0,
                                  44,
                                  119,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(13),
                                ),
                              ),
                              child: Text(
                                'MASUK',
                                style: TextStyle(fontSize: 17),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class BerandaScreen extends StatefulWidget {
  const BerandaScreen({super.key});

  @override
  State<BerandaScreen> createState() => _BerandaScreenState();
}

class _BerandaScreenState extends State<BerandaScreen> {
  bool modeFokus = false;

  @override
  Widget build(BuildContext context) {
    final data =
        ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>;

    final email = data['email'];
    final kelas = data['kelas'];
    final shift = data['shift'];
    final tanggal = data['tanggal'];

    return Scaffold(
      appBar: AppBar(
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Beranda PeTIK',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),

            SizedBox(
              child: FilledButton(
                onPressed: () {
                  Navigator.pushReplacementNamed(context, '/');
                },
                style: FilledButton.styleFrom(
                  backgroundColor: const Color.fromARGB(255, 48, 102, 197),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(13),
                  ),
                ),
                child: Text(
                  'Keluar',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
        ),
        backgroundColor: const Color.fromARGB(255, 0, 44, 119),
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            children: [
              Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  // Latar belakang berubah kebiruan lembut saat mode fokus aktif
                  color: modeFokus
                      ? const Color.fromARGB(255, 240, 247, 255)
                      : Colors.white,
                  border: Border.all(
                    color: modeFokus
                        ? const Color.fromARGB(255, 100, 181, 246)
                        : const Color.fromARGB(255, 224, 224, 224),
                  ),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Halo, $email!',
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 17,
                        ),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        'Kelas: $kelas',
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Color.fromARGB(255, 48, 102, 197),
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        'Shift: $shift | Mulai: $tanggal',
                        style: const TextStyle(
                          color: Colors.grey,
                          fontSize: 13,
                        ),
                      ),
                      const SizedBox(height: 10),
                      const Divider(),
                      const SizedBox(height: 10),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'Mode Fokus Belajar',
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 15,
                                  ),
                                ),
                                Text(
                                  modeFokus
                                      ? 'Status: Aktif (Notifikasi disenyapkan)'
                                      : 'Status: Nonaktif',
                                  style: TextStyle(
                                    color: modeFokus
                                        ? const Color.fromARGB(255, 46, 160, 67)
                                        : Colors.grey,

                                    fontSize: 12,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Switch(
                            value: modeFokus,
                            activeThumbColor: const Color.fromARGB(
                              255,
                              46,
                              160,
                              67,
                            ),
                            activeTrackColor: const Color.fromARGB(
                              255,
                              165,
                              214,
                              167,
                            ),
                            onChanged: (value) {
                              setState(() => modeFokus = value);
                            },
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),

              SizedBox(height: 20),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Daftar Modul Praktikum',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 17),
                  ),
                  Text(
                    '${modul.length} Modul',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: const Color.fromARGB(255, 48, 102, 197),
                    ),
                  ),
                ],
              ),

              SizedBox(height: 20),

              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: modul.length,
                itemBuilder: (context, index) {
                  return Container(
                    margin: const EdgeInsets.only(bottom: 8),
                    width: double.infinity,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: const Color.fromARGB(255, 224, 224, 224),
                      ),
                      color: Colors.white,
                    ),
                    child: ListTile(
                      onTap: () async {
                        await Navigator.pushNamed(
                          context,
                          '/detail-modul',
                          arguments: modul[index],
                        );
                        setState(
                          () {},
                        ); // Refresh status setelah kembali dari halaman detail
                      },
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                      leading: Container(
                        height: 45,
                        width: 45,
                        decoration: BoxDecoration(
                          color: const Color.fromARGB(255, 195, 228, 255),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Center(
                          child: Text(
                            modul[index].nomorModul,
                            style: const TextStyle(
                              color: Color.fromARGB(255, 0, 108, 197),
                              fontSize: 17,
                            ),
                          ),
                        ),
                      ),
                      title: Text(
                        modul[index].namaModul,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                      ),
                      subtitle: Text(modul[index].subtitle),
                      trailing: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: modul[index].status == 'Selesai'
                              ? const Color.fromARGB(255, 213, 253, 228)
                              : const Color.fromARGB(255, 255, 235, 225),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text(
                          modul[index].status == 'Selesai'
                              ? 'Selesai'
                              : 'Aktif',
                          style: TextStyle(
                            color: modul[index].status == 'Selesai'
                                ? const Color.fromARGB(255, 4, 167, 67)
                                : const Color.fromARGB(255, 230, 81, 0),
                            fontWeight: FontWeight.bold,
                            fontSize: 12,
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class DetailModulScreen extends StatefulWidget {
  const DetailModulScreen({super.key});

  @override
  State<DetailModulScreen> createState() => _DetailModulScreenState();
}

class _DetailModulScreenState extends State<DetailModulScreen> {
  @override
  Widget build(BuildContext context) {
    final itemModul = ModalRoute.of(context)?.settings.arguments as Modul?;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Detail Modul',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
        backgroundColor: const Color.fromARGB(255, 0, 44, 119),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            children: [
              Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border.all(
                    color: const Color.fromARGB(255, 224, 224, 224),
                  ),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Container(
                            height: 45,
                            width: 45,
                            decoration: BoxDecoration(
                              color: const Color.fromARGB(255, 195, 228, 255),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Center(
                              child: Text(
                                itemModul?.nomorModul ?? '00',
                                style: const TextStyle(
                                  color: Color.fromARGB(255, 0, 108, 197),
                                  fontSize: 17,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 14,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: itemModul?.status == 'Selesai'
                                  ? const Color.fromARGB(255, 213, 253, 228)
                                  : const Color.fromARGB(255, 255, 235, 225),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Text(
                              itemModul?.status == 'Selesai'
                                  ? 'Selesai'
                                  : 'AKTIF',
                              style: TextStyle(
                                color: itemModul?.status == 'Selesai'
                                    ? const Color.fromARGB(255, 4, 167, 67)
                                    : const Color.fromARGB(255, 230, 81, 0),
                                fontWeight: FontWeight.bold,
                                fontSize: 13,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 15),
                      Text(
                        itemModul?.namaModul ?? 'Nama Modul',
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 19,
                        ),
                      ),
                      const SizedBox(height: 5),
                      Text(itemModul?.subtitle ?? 'Subjudul Modul'),
                      const SizedBox(height: 10),
                      const Divider(),
                      const SizedBox(height: 10),
                      const Text(
                        'Durasi: 120 Menit   •   Praktikum Flutter',
                        style: TextStyle(
                          color: Color.fromARGB(255, 48, 102, 197),
                          fontWeight: FontWeight.bold,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20.0),
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border.all(
                    color: const Color.fromARGB(255, 224, 224, 224),
                  ),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Deskripsi Materi',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      (itemModul?.deskripsi == null ||
                              itemModul!.deskripsi.isEmpty)
                          ? 'Deskripsi Modul'
                          : itemModul.deskripsi,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.only(bottom: 10.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(
                height: 45,
                child: FilledButton(
                  onPressed: () {
                    if (itemModul != null) {
                      itemModul.status = 'Selesai';
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            '${itemModul.namaModul} telah ditandai selesai!',
                          ),
                          backgroundColor: const Color.fromARGB(
                            255,
                            0,
                            44,
                            119,
                          ),
                        ),
                      );
                    }
                    Navigator.pop(context);
                  },
                  style: FilledButton.styleFrom(
                    backgroundColor: const Color.fromARGB(255, 0, 44, 119),
                    padding: const EdgeInsets.symmetric(horizontal: 28),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(13),
                    ),
                  ),
                  child: const Text(
                    'Tandai Modul Selesai',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class Modul {
  String nomorModul;
  String namaModul;
  String subtitle;
  String status;
  String deskripsi;

  Modul({
    required this.nomorModul,
    required this.namaModul,
    required this.subtitle,
    required this.status,
    required this.deskripsi,
  });
}

final List<Modul> modul = [
  Modul(
    nomorModul: '01',
    namaModul: 'Modul 1 : Pengenalan Flutter',
    subtitle: 'Apa itu Flutter',
    status: 'Aktif',
    deskripsi: 'Pada modul ini dipelajari konsep dasar framework Flutter, arsitektur widget tree, serta cara menjalankan proyek pertama di emulator maupun web.',
  ),
  Modul(
    nomorModul: '02',
    namaModul: 'Modul 2 : Widget Dasar Flutter',
    subtitle: 'Row, Column, Image, Button',
    status: 'Aktif',
    deskripsi: 'Mempelajari penggunaan widget dasar untuk menyusun antarmuka seperti Text, Container, Row, Column, Image, serta berbagai jenis Button.',
  ),
  Modul(
    nomorModul: '03',
    namaModul: 'Modul 3 : Layout Flutter',
    subtitle: 'Expanded, Flexible, Stack',
    status: 'Aktif',
    deskripsi: 'Mengatur tata letak responsif menggunakan Expanded, Flexible, Spacer, dan menumpuk elemen UI dengan widget Stack.',
  ),
  Modul(
    nomorModul: '04',
    namaModul: 'Modul 4 : ListView, Grid, card ',
    subtitle: 'ListView, Builder, ListTile, Card',
    status: 'Aktif',
    deskripsi: 'Menampilkan daftar data dinamis secara efisien menggunakan ListView.builder, GridView, ListTile, dan Card.',
  ),
  Modul(
    nomorModul: '05',
    namaModul: 'Modul 5 : Stateful Widget & Lifecycle',
    subtitle: 'Stateless vs Stateful',
    status: 'Aktif',
    deskripsi: 'Memahami perbedaan StatelessWidget dan StatefulWidget, pengelolaan state lokal dengan setState(), serta siklus hidup (lifecycle) widget.',
  ),
  Modul(
    nomorModul: '06',
    namaModul: 'Modul 6 : Input & Input Widget ',
    subtitle: 'TextView, Form, Validation',
    status: 'Aktif',
    deskripsi: 'Membuat form interaktif menggunakan TextFormField, validasi input pengguna, Dropdown, Checkbox, Radio, dan DatePicker.',
  ),
  Modul(
    nomorModul: '07',
    namaModul: 'Modul 7 : Navigation',
    subtitle: 'Navigasikan Halaman',
    status: 'Aktif',
    deskripsi: 'Berpindah antar halaman menggunakan Navigator.push, pushNamed, pop, serta mengirim dan menerima data melalui arguments.',
  ),
];
