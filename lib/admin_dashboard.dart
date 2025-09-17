import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'dart:async';

class AdminDashboard extends StatefulWidget {
  const AdminDashboard({super.key});

  @override
  State<AdminDashboard> createState() => _AdminDashboardState();
}

class _AdminDashboardState extends State<AdminDashboard> {
  Timer? _timer;
  String _currentTime = '';
  String _academicYearEnd = '12/31/2025, 11:59:59 PM';
  String _timeRemaining = '';
  
  // Statistics
  int totalStudents = 0;
  int totalTeachers = 0;
  int totalAdministrators = 1;
  int pendingApprovals = 0;
  
  @override
  void initState() {
    super.initState();
    _checkAuthentication();
    _updateTime();
    _startTimer();
    _loadStatistics();
  }
  
  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
  
  void _checkAuthentication() {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        Navigator.pushReplacementNamed(context, '/');
      });
    }
  }
  
  void _startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      _updateTime();
      _calculateTimeRemaining();
    });
  }
  
  void _updateTime() {
    final now = DateTime.now();
    setState(() {
      _currentTime = '${now.month}/${now.day}/${now.year}, ${_formatTime(now)}';
    });
  }
  
  String _formatTime(DateTime time) {
    final hour = time.hour == 0 ? 12 : (time.hour > 12 ? time.hour - 12 : time.hour);
    final minute = time.minute.toString().padLeft(2, '0');
    final second = time.second.toString().padLeft(2, '0');
    final ampm = time.hour < 12 ? 'AM' : 'PM';
    return '$hour:$minute:$second $ampm';
  }
  
  void _calculateTimeRemaining() {
    final now = DateTime.now();
    final endDate = DateTime(2025, 12, 31, 23, 59, 59);
    final difference = endDate.difference(now);
    
    if (difference.isNegative) {
      setState(() {
        _timeRemaining = 'Academic year ended';
      });
      return;
    }
    
    final days = difference.inDays;
    final hours = difference.inHours % 24;
    final minutes = difference.inMinutes % 60;
    final seconds = difference.inSeconds % 60;
    
    setState(() {
      _timeRemaining = '${days}d ${hours}h ${minutes}m ${seconds}s';
    });
  }
  
  Future<void> _loadStatistics() async {
    try {
      // Load students count
      final studentsSnapshot = await FirebaseFirestore.instance
          .collection('students')
          .get();
      
      // Load teachers count
      final teachersSnapshot = await FirebaseFirestore.instance
          .collection('teachers')
          .get();
          
      // Load pending approvals count
      final pendingSnapshot = await FirebaseFirestore.instance
          .collection('pending_approvals')
          .get();
      
      setState(() {
        totalStudents = studentsSnapshot.docs.length;
        totalTeachers = teachersSnapshot.docs.length;
        pendingApprovals = pendingSnapshot.docs.length;
      });
    } catch (e) {
      print('Error loading statistics: $e');
    }
  }
  
  void _logout() async {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Logout'),
        content: const Text('Are you sure you want to logout?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () async {
              await FirebaseAuth.instance.signOut();
              Navigator.pushReplacementNamed(context, '/');
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: const Text('Logout'),
          ),
        ],
      ),
    );
  }
  
  Widget _buildActionButton({
    required String title,
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(25),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(25),
          boxShadow: [
            BoxShadow(
              color: color.withOpacity(0.3),
              spreadRadius: 1,
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: Colors.white, size: 16),
            const SizedBox(width: 8),
            Text(
              title,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 14,
              ),
            ),
          ],
        ),
      ),
    );
  }
  
  Widget _buildStatCard({
    required String number,
    required String title,
    required Color numberColor,
  }) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            spreadRadius: 2,
            blurRadius: 10,
          ),
        ],
      ),
      child: Column(
        children: [
          Text(
            number,
            style: TextStyle(
              fontSize: 48,
              fontWeight: FontWeight.bold,
              color: numberColor,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            title,
            style: const TextStyle(
              fontSize: 16,
              color: Colors.grey,
              fontWeight: FontWeight.w500,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
  
  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;
    
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF667eea),
              Color(0xFF764ba2),
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Header Section
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.1),
                  borderRadius: const BorderRadius.only(
                    bottomLeft: Radius.circular(30),
                    bottomRight: Radius.circular(30),
                  ),
                ),
                child: Column(
                  children: [
                    // Top Bar
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(10),
                              decoration: const BoxDecoration(
                                color: Colors.white,
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(
                                Icons.person,
                                color: Color(0xFF667eea),
                                size: 30,
                              ),
                            ),
                            const SizedBox(width: 15),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'Welcome Admin',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 24,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Text(
                                  user?.email ?? 'admin@school.com',
                                  style: const TextStyle(
                                    color: Colors.white70,
                                    fontSize: 14,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                        ElevatedButton.icon(
                          onPressed: _logout,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.red,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20),
                            ),
                          ),
                          icon: const Icon(Icons.logout, size: 16),
                          label: const Text('Logout'),
                        ),
                      ],
                    ),
                    
                    const SizedBox(height: 20),
                    
                    const Text(
                      'School Management System',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    
                    const SizedBox(height: 30),
                    
                    // Action Buttons
                    Wrap(
                      spacing: 10,
                      runSpacing: 10,
                      children: [
                        _buildActionButton(
                          title: 'User List',
                          icon: Icons.people,
                          color: const Color(0xFF4CAF50),
                          onTap: () => Navigator.pushNamed(context, '/user-list'),
                        ),
                        _buildActionButton(
                          title: 'All Students List',
                          icon: Icons.school,
                          color: const Color(0xFF8BC34A),
                          onTap: () => Navigator.pushNamed(context, '/students'),
                        ),
                        _buildActionButton(
                          title: 'Pending Students',
                          icon: Icons.hourglass_empty,
                          color: const Color(0xFFE91E63),
                          onTap: () => Navigator.pushNamed(context, '/pending-students'),
                        ),
                        _buildActionButton(
                          title: 'Student Space',
                          icon: Icons.dashboard,
                          color: const Color(0xFFFF9800),
                          onTap: () => Navigator.pushNamed(context, '/student-space'),
                        ),
                        _buildActionButton(
                          title: "Teacher's Space",
                          icon: Icons.supervised_user_circle,
                          color: const Color(0xFFFFEB3B),
                          onTap: () => Navigator.pushNamed(context, '/teachers'),
                        ),
                        _buildActionButton(
                          title: 'Home Page Edit',
                          icon: Icons.edit,
                          color: const Color(0xFF607D8B),
                          onTap: () => Navigator.pushNamed(context, '/home-edit'),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              
              // Main Dashboard Content
              Expanded(
                child: Container(
                  width: double.infinity,
                  margin: const EdgeInsets.all(20),
                  padding: const EdgeInsets.all(30),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.95),
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        spreadRadius: 5,
                        blurRadius: 15,
                      ),
                    ],
                  ),
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        // Title
                        const Text(
                          'School Management Dashboard',
                          style: TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF667eea),
                          ),
                        ),
                        
                        const SizedBox(height: 10),
                        
                        const Text(
                          'Manage all aspects of your school administration from this central dashboard. Access student records, teacher information, user management, and administrative tools all in one convenient location.',
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        
                        const SizedBox(height: 40),
                        
                        // Statistics Cards
                        GridView.count(
                          crossAxisCount: 4,
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          childAspectRatio: 1.2,
                          crossAxisSpacing: 20,
                          mainAxisSpacing: 20,
                          children: [
                            _buildStatCard(
                              number: totalStudents.toString(),
                              title: 'Total Students',
                              numberColor: const Color(0xFF2196F3),
                            ),
                            _buildStatCard(
                              number: totalTeachers.toString(),
                              title: 'Teachers',
                              numberColor: const Color(0xFF2196F3),
                            ),
                            _buildStatCard(
                              number: totalAdministrators.toString(),
                              title: 'Administrators',
                              numberColor: const Color(0xFF2196F3),
                            ),
                            _buildStatCard(
                              number: pendingApprovals.toString(),
                              title: 'Pending Approvals',
                              numberColor: const Color(0xFF2196F3),
                            ),
                          ],
                        ),
                        
                        const SizedBox(height: 40),
                        
                        // Time Information
                        Container(
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            color: const Color(0xFFF5F5F5),
                            borderRadius: BorderRadius.circular(15),
                            border: Border.all(color: Colors.grey.shade300),
                          ),
                          child: Column(
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  const Icon(Icons.calendar_today, color: Colors.red, size: 20),
                                  const SizedBox(width: 10),
                                  const Text(
                                    'Today: ',
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  Text(
                                    _currentTime,
                                    style: const TextStyle(
                                      fontSize: 16,
                                      color: Color(0xFF2196F3),
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ],
                              ),
                              
                              const SizedBox(height: 15),
                              
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  const Icon(Icons.school, color: Colors.red, size: 20),
                                  const SizedBox(width: 10),
                                  const Text(
                                    'End of Academic Year: ',
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  Text(
                                    _academicYearEnd,
                                    style: const TextStyle(
                                      fontSize: 16,
                                      color: Color(0xFF2196F3),
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ],
                              ),
                              
                              const SizedBox(height: 15),
                              
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  const Icon(Icons.timer, color: Colors.red, size: 20),
                                  const SizedBox(width: 10),
                                  const Text(
                                    'Time Remaining: ',
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  Text(
                                    _timeRemaining,
                                    style: const TextStyle(
                                      fontSize: 16,
                                      color: Colors.red,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ],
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
    );
  }
}