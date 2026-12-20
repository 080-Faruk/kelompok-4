
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

const String baseUrl = 'http://10.181.60.244:3000/api/v1';

void main() {
  runApp(const MikroKredensialApp());
}

const Color primaryColor = Color(0xFF2563EB);
const Color backgroundColor = Color(0xFFF5F7FB);

// ================= APLIKASI UTAMA =================

class MikroKredensialApp extends StatelessWidget {
  const MikroKredensialApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Mikrokredensial',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: backgroundColor,
        colorScheme: ColorScheme.fromSeed(seedColor: primaryColor),
        fontFamily: 'Roboto',
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.white,
          foregroundColor: Colors.black87,
          elevation: 0,
        ),
      ),
      home: const LoginPage(),
    );
  }
}

// ================= LOGIN PAGE =================

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
 bool obscurePassword = true;
bool isLoading = false;
  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }
Future<void> login() async {
  if (!_formKey.currentState!.validate()) return;
  setState(() {
    isLoading = true;
  });
  try {
    final response = await http.post(
      Uri.parse('$baseUrl/auth/login'),
      headers: {
        'Content-Type': 'application/json',
      },
      body: jsonEncode({
        'nim': emailController.text.trim(),
        'password': passwordController.text,
      }),
    );
    final result = jsonDecode(response.body);

    if (!mounted) return;

    if (response.statusCode == 200 && result['status'] == true) {
      final user = result['data']['user'];
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => DashboardPage(
  email: user['nama'] ?? emailController.text.trim(),
  token: result['data']['token'],
  role: user['role'],
),
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(result['message'] ?? 'Login gagal'),
          backgroundColor: Colors.red,
        ),
      );
    }
  } catch (e) {
    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Tidak dapat terhubung ke server'),
        backgroundColor: Colors.red,
      ),
    );
  } finally {
    if (mounted) {
      setState(() {
        isLoading = false;
      });
    }
  }
}
  InputDecoration inputDecoration({
    required String hint,
    required IconData icon,
  }) {
    return InputDecoration(
      hintText: hint,
      prefixIcon: Icon(icon),
      filled: true,
      fillColor: Colors.white,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(13),
        borderSide: BorderSide.none,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(13),
        borderSide: const BorderSide(
          color: primaryColor,
          width: 1.5,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(28),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 25),

                    Container(
                      padding: const EdgeInsets.all(17),
                      decoration: BoxDecoration(
                        color: primaryColor,
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: const Icon(
                        Icons.school_rounded,
                        color: Colors.white,
                        size: 38,
                      ),
                    ),

                    const SizedBox(height: 30),

                    const Text(
                      'Selamat Datang!',
                      style: TextStyle(
                        fontSize: 29,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 10),

                    const Text(
                      'Masuk ke Sistem Informasi Mikrokredensial '
                      'untuk mengembangkan kompetensi dan keahlianmu.',
                      style: TextStyle(
                        color: Colors.grey,
                        height: 1.5,
                      ),
                    ),

                    const SizedBox(height: 35),

                    const Text(
                      'NIM Mahasiswa',
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                      ),
                    ),

                    const SizedBox(height: 9),

                    TextFormField(
                      key: const Key('emailField'),
                      controller: emailController,
                      keyboardType: TextInputType.emailAddress,
                      decoration: inputDecoration(
                        hint: 'Masukkan NIM',
                        icon: Icons.email_outlined,
                      ),
                      validator: (value) {
                        final email = value?.trim() ?? '';

                        if (email.isEmpty) {
                          return 'Email wajib diisi';
                        }

                        if (email.isEmpty) {
  return 'NIM wajib diisi';
}

return null;
                      },
                    ),

                    const SizedBox(height: 20),

                    const Text(
                      'Password',
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                      ),
                    ),

                    const SizedBox(height: 9),

                    TextFormField(
                      key: const Key('passwordField'),
                      controller: passwordController,
                      obscureText: obscurePassword,
                      decoration: inputDecoration(
                        hint: 'Masukkan password',
                        icon: Icons.lock_outline,
                      ).copyWith(
                        suffixIcon: IconButton(
                          onPressed: () {
                            setState(() {
                              obscurePassword = !obscurePassword;
                            });
                          },
                          icon: Icon(
                            obscurePassword
                                ? Icons.visibility_off
                                : Icons.visibility,
                          ),
                        ),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Password wajib diisi';
                        }

                        if (value.length < 6) {
                          return 'Password minimal 6 karakter';
                        }

                        return null;
                      },
                    ),

                    const SizedBox(height: 28),

                    SizedBox(
                      width: double.infinity,
                      height: 54,
                      child: ElevatedButton(
                        onPressed: isLoading ? null : login,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: primaryColor,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(13),
                          ),
                        ),
                        child: isLoading
    ? const SizedBox(
        width: 22,
        height: 22,
        child: CircularProgressIndicator(
          color: Colors.white,
          strokeWidth: 2.5,
        ),
      )
    : const Text(
        'Masuk',
        style: TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 16,
        ),
      ),
                      ),
                    ),

                    const SizedBox(height: 25),

                    const Center(
                      child: Text(
                        'SISTEM INFORMASI MIKROKREDENSIAL',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Colors.grey,
                          fontSize: 11,
                          letterSpacing: 1,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ================= DATA PROGRAM =================

class Program {
  final String id;
  final String title;
  final String description;
  final String instructor;
  final String duration;
  final IconData icon;
  final Color color;

  const Program({
    required this.id,
    required this.title,
    required this.description,
    required this.instructor,
    required this.duration,
    required this.icon,
    required this.color,
  });
}

const List<Program> samplePrograms = [
  Program(
    id: 'uiux',
    title: 'UI/UX Design',
    description:
        'Pelajari prinsip desain UI/UX, riset pengguna, wireframe, '
        'prototyping, dan evaluasi pengalaman pengguna.',
    instructor: 'Tim Pengajar Desain Digital',
    duration: '4 Minggu',
    icon: Icons.design_services,
    color: Colors.purple,
  ),
  Program(
    id: 'web',
    title: 'Web Development',
    description:
        'Pelajari dasar pengembangan website, HTML, CSS, JavaScript, '
        'dan konsep pembuatan aplikasi web.',
    instructor: 'Tim Pengajar Web',
    duration: '6 Minggu',
    icon: Icons.code,
    color: Colors.blue,
  ),
  Program(
    id: 'data',
    title: 'Data Science',
    description:
        'Pelajari pengolahan data, analisis statistik dasar, '
        'dan visualisasi informasi.',
    instructor: 'Tim Pengajar Data',
    duration: '5 Minggu',
    icon: Icons.analytics,
    color: Colors.orange,
  ),
  Program(
    id: 'marketing',
    title: 'Digital Marketing',
    description:
        'Pelajari strategi pemasaran digital, media sosial, '
        'pembuatan konten, dan analisis kampanye.',
    instructor: 'Tim Pengajar Marketing',
    duration: '4 Minggu',
    icon: Icons.campaign,
    color: Colors.green,
  ),
  Program(
    id: 'mobile',
    title: 'Pemrograman Mobile',
    description:
        'Pelajari pengembangan aplikasi mobile menggunakan Flutter '
        'dan bahasa pemrograman Dart.',
    instructor: 'Tim Pengajar Mobile',
    duration: '8 Minggu',
    icon: Icons.phone_android,
    color: Colors.teal,
  ),
  Program(
    id: 'iot',
    title: 'Internet of Things',
    description:
        'Kenali konsep IoT, sensor, mikrokontroler, dan komunikasi '
        'antarperangkat untuk membangun sistem pintar.',
    instructor: 'Tim Pengajar IoT',
    duration: '6 Minggu',
    icon: Icons.devices,
    color: Colors.deepOrange,
  ),
];

// ================= DASHBOARD PAGE =================

class DashboardPage extends StatefulWidget {
  final String email;
  final String token;
  final String role;

  const DashboardPage({
    super.key,
    required this.email,
    required this.token,
    required this.role,
  });

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int selectedIndex = 0;

  final Set<String> registeredProgramIds = <String>{};
  bool isCheckingToken = true;
  bool isTokenValid = false;
  String userRole = '';
  String userName = '';

  final List<String> titles = const [
    'Beranda',
    'Program',
    'Aktivitas',
    'Profil',
  ];
  Future<void> verifyToken() async {
  try {
    final response = await http.get(
      Uri.parse('$baseUrl/auth/me'),
      headers: {
        'Authorization': 'Bearer ${widget.token}',
      },
    );

    if (!mounted) return;

    if (response.statusCode == 200) {
      final result = jsonDecode(response.body);

      setState(() {
        isTokenValid = result['status'] == true;
        userRole = result['data']['role'] ?? widget.role;
        userName = result['data']['nama'] ?? widget.email;
        isCheckingToken = false;
      });
    } else {
      setState(() {
        isTokenValid = false;
        isCheckingToken = false;
      });
    }
  } catch (e) {
    if (!mounted) return;

    setState(() {
      isTokenValid = false;
      isCheckingToken = false;
    });
  }
}

  void openProgram(Program program) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ProgramDetailPage(
          program: program,
          isRegistered: registeredProgramIds.contains(program.id),
          onRegister: () {
            setState(() {
              registeredProgramIds.add(program.id);
            });
          },
        ),
      ),
    );
  }

  void logout() {
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(
        builder: (_) => const LoginPage(),
      ),
      (route) => false,
    );
  }
  @override
void initState() {
  super.initState();
  verifyToken();
}

  @override
  Widget build(BuildContext context) {
    final pages = [
      homePage(),
      programPage(),
      activityPage(),
      profilePage(),
    ];
    if (isCheckingToken) {
  return const Scaffold(
    body: Center(
      child: CircularProgressIndicator(),
    ),
  );
}

if (!isTokenValid) {
  return Scaffold(
    body: Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text('Sesi login tidak valid'),
          const SizedBox(height: 12),
          ElevatedButton(
            onPressed: logout,
            child: const Text('Login Kembali'),
          ),
        ],
      ),
    ),
  );
}

    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            const Icon(
              Icons.school,
              color: primaryColor,
            ),
            const SizedBox(width: 9),
            Text(
              titles[selectedIndex],
              style: const TextStyle(
                color: Colors.black87,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            tooltip: 'Notifikasi',
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Belum ada notifikasi baru'),
                ),
              );
            },
            icon: const Icon(Icons.notifications_none),
          ),
        ],
      ),

      body: IndexedStack(
        index: selectedIndex,
        children: pages,
      ),

      bottomNavigationBar: NavigationBar(
        selectedIndex: selectedIndex,
        onDestinationSelected: (index) {
          setState(() {
            selectedIndex = index;
          });
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Beranda',
          ),
          NavigationDestination(
            icon: Icon(Icons.menu_book_outlined),
            selectedIcon: Icon(Icons.menu_book),
            label: 'Program',
          ),
          NavigationDestination(
            icon: Icon(Icons.assignment_outlined),
            selectedIcon: Icon(Icons.assignment),
            label: 'Aktivitas',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person),
            label: 'Profil',
          ),
        ],
      ),
    );
  }

  // ================= HALAMAN BERANDA =================

  Widget homePage() {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Container(
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [
                Color(0xFF2563EB),
                Color(0xFF1D4ED8),
              ],
            ),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Halo, Mahasiswa! 👋',
                style: TextStyle(
                  color: Colors.white70,
                  fontSize: 15,
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                'Tingkatkan Kompetensi,\nRaih Masa Depanmu.',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 23,
                  height: 1.4,
                ),
              ),
              const SizedBox(height: 15),
              const Text(
                'Temukan program mikrokredensial yang sesuai '
                'dengan minat dan keahlianmu.',
                style: TextStyle(
                  color: Colors.white70,
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 18),
              OutlinedButton(
                onPressed: () {
                  setState(() {
                    selectedIndex = 1;
                  });
                },
                style: OutlinedButton.styleFrom(
                  foregroundColor: Colors.white,
                  side: const BorderSide(color: Colors.white70),
                ),
                child: const Text('Jelajahi Program'),
              ),
            ],
          ),
        ),

        const SizedBox(height: 25),

        const Text(
          'Ringkasan Aktivitas',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(height: 15),

        LayoutBuilder(
          builder: (context, constraints) {
            final cardWidth = (constraints.maxWidth - 24) / 3;

            return Row(
              children: [
                SizedBox(
                  width: cardWidth,
                  child: summaryCard(
                    'Program',
                    '${samplePrograms.length}',
                    Icons.menu_book,
                  ),
                ),
                const SizedBox(width: 12),
                SizedBox(
                  width: cardWidth,
                  child: summaryCard(
                    'Pendaftaran',
                    '${registeredProgramIds.length}',
                    Icons.assignment_turned_in,
                  ),
                ),
                const SizedBox(width: 12),
                SizedBox(
                  width: cardWidth,
                  child: summaryCard(
                    'Sertifikat',
                    '0',
                    Icons.workspace_premium,
                  ),
                ),
              ],
            );
          },
        ),

        const SizedBox(height: 28),

        const Text(
          'Program Unggulan',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(height: 15),

        ...samplePrograms.take(3).map(
          (program) => programCard(
            program,
            onTap: () => openProgram(program),
          ),
        ),
      ],
    );
  }

  // ================= RINGKASAN AKTIVITAS =================

  Widget summaryCard(
    String title,
    String value,
    IconData icon,
  ) {
    return Container(
      padding: const EdgeInsets.symmetric(
        vertical: 18,
        horizontal: 5,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        children: [
          Icon(
            icon,
            color: primaryColor,
            size: 25,
          ),
          const SizedBox(height: 10),
          Text(
            value,
            style: const TextStyle(
              fontSize: 21,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 11,
              color: Colors.grey,
            ),
          ),
        ],
      ),
    );
  }

  // ================= HALAMAN PROGRAM =================

  Widget programPage() {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const Text(
          'Jelajahi Program',
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 8),
        const Text(
          'Pilih program untuk melihat informasi dan melakukan pendaftaran.',
          style: TextStyle(color: Colors.grey),
        ),
        const SizedBox(height: 20),

        ...samplePrograms.map(
          (program) => programCard(
            program,
            onTap: () => openProgram(program),
            registered: registeredProgramIds.contains(program.id),
          ),
        ),
      ],
    );
  }

  // ================= KOMPONEN KARTU PROGRAM =================

  Widget programCard(
    Program program, {
    required VoidCallback onTap,
    bool registered = false,
  }) {
    return Card(
      color: Colors.white,
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 13),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(15),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(13),
                decoration: BoxDecoration(
                  color: program.color.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(13),
                ),
                child: Icon(
                  program.icon,
                  color: program.color,
                  size: 28,
                ),
              ),

              const SizedBox(width: 15),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      program.title,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      program.description,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Colors.grey,
                        fontSize: 12,
                      ),
                    ),

                    if (registered) ...[
                      const SizedBox(height: 7),
                      const Text(
                        'Sudah terdaftar',
                        style: TextStyle(
                          color: Colors.green,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ],
                ),
              ),

              const SizedBox(width: 8),

              const Icon(
                Icons.arrow_forward_ios,
                size: 15,
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ================= HALAMAN AKTIVITAS =================

  Widget activityPage() {
    final registeredPrograms = samplePrograms
        .where(
          (program) => registeredProgramIds.contains(program.id),
        )
        .toList();

    if (registeredPrograms.isEmpty) {
      return const Center(
        child: Padding(
          padding: EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.assignment_outlined,
                size: 65,
                color: primaryColor,
              ),
              SizedBox(height: 15),
              Text(
                'Aktivitas Pendaftaran',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 8),
              Text(
                'Belum ada data pendaftaran.',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.grey),
              ),
            ],
          ),
        ),
      );
    }

    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const Text(
          'Program yang Diikuti',
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 15),

        ...registeredPrograms.map(
          (program) => programCard(
            program,
            registered: true,
            onTap: () => openProgram(program),
          ),
        ),
      ],
    );
  }

  // ================= HALAMAN PROFIL =================

  Widget profilePage() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const CircleAvatar(
              radius: 48,
              backgroundColor: Color(0xFFDBEAFE),
              child: Icon(
                Icons.person,
                size: 55,
                color: primaryColor,
              ),
            ),
            const SizedBox(height: 18),
            Text(
              userRole == 'ADMIN' ? 'Administrator' : 'Mahasiswa',
              style: TextStyle(
                fontSize: 21,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 5),
            Text(
              widget.email,
              textAlign: TextAlign.center,
              style: const TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 25),
            if (userRole == 'ADMIN')
  const Text(
    'Anda memiliki akses Administrator',
    style: TextStyle(
      color: Colors.green,
      fontWeight: FontWeight.w600,
    ),
  )
else
  const Text(
    'Anda masuk sebagai Mahasiswa',
    style: TextStyle(
      color: Colors.blue,
      fontWeight: FontWeight.w600,
    ),
  ),
const SizedBox(height: 15),
            OutlinedButton.icon(
              onPressed: logout,
              icon: const Icon(Icons.logout),
              label: const Text('Keluar'),
            ),
          ],
        ),
      ),
    );
  }
}

// ================= DETAIL PROGRAM =================

class ProgramDetailPage extends StatelessWidget {
  final Program program;
  final bool isRegistered;
  final VoidCallback onRegister;

  const ProgramDetailPage({
    super.key,
    required this.program,
    required this.isRegistered,
    required this.onRegister,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Detail Program'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(22),
        children: [
          Container(
            height: 170,
            decoration: BoxDecoration(
              color: program.color.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Icon(
              program.icon,
              size: 75,
              color: program.color,
            ),
          ),

          const SizedBox(height: 25),

          Text(
            program.title,
            style: const TextStyle(
              fontSize: 25,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 15),

          const Text(
            'Deskripsi Program',
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 8),

          Text(
            program.description,
            style: const TextStyle(
              height: 1.6,
              color: Colors.black54,
            ),
          ),

          const SizedBox(height: 25),

          detailItem(
            Icons.person_outline,
            'Instruktur',
            program.instructor,
          ),

          detailItem(
            Icons.calendar_month_outlined,
            'Durasi Program',
            program.duration,
          ),

          detailItem(
            Icons.workspace_premium_outlined,
            'Sertifikat',
            'Sertifikat setelah menyelesaikan program',
          ),

          const SizedBox(height: 25),

          SizedBox(
            height: 52,
            child: ElevatedButton(
              onPressed: isRegistered
                  ? null
                  : () {
                      onRegister();

                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text(
                            'Pendaftaran berhasil disimpan pada sesi ini.',
                          ),
                        ),
                      );

                      Navigator.pop(context);
                    },
              style: ElevatedButton.styleFrom(
                backgroundColor: primaryColor,
                foregroundColor: Colors.white,
                disabledBackgroundColor: Colors.green.shade100,
                disabledForegroundColor: Colors.green.shade900,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(13),
                ),
              ),
              child: Text(
                isRegistered
                    ? 'Sudah Terdaftar'
                    : 'Daftar Program',
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),

          if (isRegistered) ...[
            const SizedBox(height: 10),
            const Text(
              'Kamu sudah terdaftar pada program ini.',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.green),
            ),
          ],
        ],
      ),
    );
  }

  Widget detailItem(
    IconData icon,
    String title,
    String value,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 18),
      child: Row(
        children: [
          Icon(
            icon,
            color: primaryColor,
            size: 25,
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  value,
                  style: const TextStyle(color: Colors.grey),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
