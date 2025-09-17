import 'package:flutter/material.dart';

class TeacherSpaceEnhancedPage extends StatefulWidget {
  const TeacherSpaceEnhancedPage({super.key});

  @override
  State<TeacherSpaceEnhancedPage> createState() => _TeacherSpaceEnhancedPageState();
}

class _TeacherSpaceEnhancedPageState extends State<TeacherSpaceEnhancedPage> {
  final TextEditingController _searchController = TextEditingController();
  String selectedDepartment = 'All Departments';
  String selectedStatus = 'All Status';
  String selectedSortBy = 'Name A-Z';
  bool selectAll = false;
  List<bool> selectedTeachers = [];
  int selectedCount = 0;

  // Mock data for demonstration
  final List<Map<String, dynamic>> teachers = [
    {
      'name': 'Mrs. Kamala Perera',
      'subject': 'Mathematics',
      'grade': 'Grade 10-11',
      'id': 'T001',
      'status': 'Active',
      'department': 'Science'
    },
    {
      'name': 'Mr. Sunil Silva',
      'subject': 'English',
      'grade': 'Grade 6-9',
      'id': 'T002',
      'status': 'Active',
      'department': 'Languages'
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFF667eea),
              Color(0xFF764ba2),
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Top Navigation Bar
              Container(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    // Back to Dashboard Button
                    ElevatedButton(
                      onPressed: () => Navigator.pop(context),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF6C5CE7),
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(25),
                        ),
                        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                      ),
                      child: const Text(
                        'BACK TO DASHBOARD',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // Main Content
              Expanded(
                child: Container(
                  margin: const EdgeInsets.all(16),
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        spreadRadius: 2,
                        blurRadius: 10,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Header Section
                      Row(
                        children: [
                          Container(
                            width: 120,
                            height: 120,
                            decoration: BoxDecoration(
                              gradient: const LinearGradient(
                                colors: [Color(0xFFFFB347), Color(0xFFFF8C69)],
                              ),
                              borderRadius: BorderRadius.circular(15),
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const CircleAvatar(
                                  radius: 25,
                                  backgroundColor: Colors.white,
                                  child: Icon(
                                    Icons.person,
                                    color: Color(0xFFFF8C69),
                                    size: 30,
                                  ),
                                ),
                                const SizedBox(height: 10),
                                Container(
                                  width: 60,
                                  height: 40,
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                ),
                                const SizedBox(height: 10),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Container(
                                      width: 20,
                                      height: 30,
                                      decoration: BoxDecoration(
                                        color: Colors.white,
                                        borderRadius: BorderRadius.circular(4),
                                      ),
                                    ),
                                    const SizedBox(width: 5),
                                    Container(
                                      width: 20,
                                      height: 30,
                                      decoration: BoxDecoration(
                                        color: Colors.white,
                                        borderRadius: BorderRadius.circular(4),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 20),
                          const Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Teacher Space',
                                  style: TextStyle(
                                    fontSize: 48,
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xFF667eea),
                                    fontStyle: FontStyle.italic,
                                  ),
                                ),
                                Text(
                                  'SRI LANKA INSTITUTE',
                                  style: TextStyle(
                                    fontSize: 18,
                                    color: Colors.grey,
                                    fontWeight: FontWeight.w500,
                                    letterSpacing: 2,
                                  ),
                                ),
                                SizedBox(height: 10),
                                Text(
                                  'Comprehensive teacher management and administration system',
                                  style: TextStyle(
                                    fontSize: 16,
                                    color: Colors.grey,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 30),

                      // Feature Tiles Row
                      Row(
                        children: [
                          Expanded(
                            child: _buildFeatureTile(
                              'teachers list',
                              Icons.person,
                              const Color(0xFF4ECDC4),
                              () => Navigator.pushNamed(context, '/teachers-list'),
                            ),
                          ),
                          const SizedBox(width: 15),
                          Expanded(
                            child: _buildFeatureTile(
                              'register a teacher',
                              Icons.add,
                              const Color(0xFFFF6B9D),
                              () => Navigator.pushNamed(context, '/register-teacher'),
                            ),
                          ),
                          const SizedBox(width: 15),
                          Expanded(
                            child: _buildFeatureTile(
                              'time tables of\nteachers',
                              Icons.schedule,
                              const Color(0xFF9B59B6),
                              () => Navigator.pushNamed(context, '/teacher-timetables'),
                            ),
                          ),
                          const SizedBox(width: 15),
                          Expanded(
                            child: _buildFeatureTile(
                              'rileaf managment',
                              Icons.bar_chart,
                              const Color(0xFFFF9800),
                              () => Navigator.pushNamed(context, '/rileaf-management'),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 30),

                      // Statistics Cards
                      Row(
                        children: [
                          Expanded(
                            child: _buildStatCard('25', 'Total Teachers', const Color(0xFF4ECDC4)),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: _buildStatCard('23', 'Active Teachers', const Color(0xFF2ECC71)),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: _buildStatCard('8', 'Departments', const Color(0xFF9B59B6)),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: _buildStatCard('2', 'New This Month', const Color(0xFFFF9800)),
                          ),
                        ],
                      ),

                      const SizedBox(height: 30),

                      // Search and Filters Section
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.grey[50],
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Column(
                          children: [
                            // Search Bar
                            Row(
                              children: [
                                Expanded(
                                  child: TextField(
                                    controller: _searchController,
                                    decoration: InputDecoration(
                                      hintText: 'Search teachers by name, subject, or ID number',
                                      prefixIcon: const Icon(Icons.search),
                                      border: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(8),
                                        borderSide: const BorderSide(color: Colors.grey),
                                      ),
                                      filled: true,
                                      fillColor: Colors.white,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 12),
                                ElevatedButton(
                                  onPressed: () {
                                    // Handle search
                                  },
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: const Color(0xFF667eea),
                                    foregroundColor: Colors.white,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                                  ),
                                  child: const Text('Search'),
                                ),
                              ],
                            ),
                            const SizedBox(height: 16),
                            // Filters Row
                            Row(
                              children: [
                                const Text('Department:', style: TextStyle(fontWeight: FontWeight.w500)),
                                const SizedBox(width: 8),
                                DropdownButton<String>(
                                  value: selectedDepartment,
                                  items: ['All Departments', 'Science', 'Mathematics', 'Languages', 'Social Studies', 'Arts']
                                      .map((dept) => DropdownMenuItem(
                                            value: dept,
                                            child: Text(dept),
                                          ))
                                      .toList(),
                                  onChanged: (value) {
                                    setState(() {
                                      selectedDepartment = value!;
                                    });
                                  },
                                ),
                                const SizedBox(width: 24),
                                const Text('Status:', style: TextStyle(fontWeight: FontWeight.w500)),
                                const SizedBox(width: 8),
                                DropdownButton<String>(
                                  value: selectedStatus,
                                  items: ['All Status', 'Active', 'On Leave', 'Suspended']
                                      .map((status) => DropdownMenuItem(
                                            value: status,
                                            child: Text(status),
                                          ))
                                      .toList(),
                                  onChanged: (value) {
                                    setState(() {
                                      selectedStatus = value!;
                                    });
                                  },
                                ),
                                const SizedBox(width: 24),
                                const Text('Sort by:', style: TextStyle(fontWeight: FontWeight.w500)),
                                const SizedBox(width: 8),
                                DropdownButton<String>(
                                  value: selectedSortBy,
                                  items: ['Name A-Z', 'Name Z-A', 'Department', 'Subject', 'Join Date']
                                      .map((sort) => DropdownMenuItem(
                                            value: sort,
                                            child: Text(sort),
                                          ))
                                      .toList(),
                                  onChanged: (value) {
                                    setState(() {
                                      selectedSortBy = value!;
                                    });
                                  },
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 24),

                      // Teachers List
                      Expanded(
                        child: Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: Colors.grey[50],
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Column(
                            children: [
                              // List Header
                              Container(
                                padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
                                decoration: BoxDecoration(
                                  color: const Color(0xFF667eea),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: const Row(
                                  children: [
                                    Expanded(flex: 2, child: Text('Teacher Name', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold))),
                                    Expanded(flex: 2, child: Text('Subject', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold))),
                                    Expanded(flex: 1, child: Text('Grade', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold))),
                                    Expanded(flex: 1, child: Text('ID', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold))),
                                    Expanded(flex: 1, child: Text('Status', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold))),
                                    SizedBox(width: 100, child: Text('Actions', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold))),
                                  ],
                                ),
                              ),
                              const SizedBox(height: 8),
                              // Teachers List Items
                              Expanded(
                                child: teachers.isEmpty
                                    ? const Center(
                                        child: Column(
                                          mainAxisAlignment: MainAxisAlignment.center,
                                          children: [
                                            Icon(Icons.people_outline, size: 64, color: Colors.grey),
                                            SizedBox(height: 16),
                                            Text(
                                              'No Teachers Found',
                                              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.grey),
                                            ),
                                            Text(
                                              'Add new teachers to get started',
                                              style: TextStyle(color: Colors.grey),
                                            ),
                                          ],
                                        ),
                                      )
                                    : ListView.builder(
                                        itemCount: teachers.length,
                                        itemBuilder: (context, index) {
                                          final teacher = teachers[index];
                                          return Container(
                                            margin: const EdgeInsets.only(bottom: 8),
                                            padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
                                            decoration: BoxDecoration(
                                              color: Colors.white,
                                              borderRadius: BorderRadius.circular(8),
                                              border: Border.all(color: Colors.grey.withOpacity(0.2)),
                                            ),
                                            child: Row(
                                              children: [
                                                Expanded(
                                                  flex: 2,
                                                  child: Text(
                                                    teacher['name'],
                                                    style: const TextStyle(fontWeight: FontWeight.w500),
                                                  ),
                                                ),
                                                Expanded(
                                                  flex: 2,
                                                  child: Text(teacher['subject']),
                                                ),
                                                Expanded(
                                                  flex: 1,
                                                  child: Text(teacher['grade']),
                                                ),
                                                Expanded(
                                                  flex: 1,
                                                  child: Text(teacher['id']),
                                                ),
                                                Expanded(
                                                  flex: 1,
                                                  child: Container(
                                                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                                    decoration: BoxDecoration(
                                                      color: teacher['status'] == 'Active' ? Colors.green.withOpacity(0.1) : Colors.orange.withOpacity(0.1),
                                                      borderRadius: BorderRadius.circular(12),
                                                    ),
                                                    child: Text(
                                                      teacher['status'],
                                                      style: TextStyle(
                                                        color: teacher['status'] == 'Active' ? Colors.green : Colors.orange,
                                                        fontWeight: FontWeight.w500,
                                                        fontSize: 12,
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                                SizedBox(
                                                  width: 100,
                                                  child: Row(
                                                    children: [
                                                      IconButton(
                                                        onPressed: () {
                                                          // Edit teacher
                                                        },
                                                        icon: const Icon(Icons.edit, size: 18, color: Colors.blue),
                                                        tooltip: 'Edit',
                                                      ),
                                                      IconButton(
                                                        onPressed: () {
                                                          // Delete teacher
                                                        },
                                                        icon: const Icon(Icons.delete, size: 18, color: Colors.red),
                                                        tooltip: 'Delete',
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ],
                                            ),
                                          );
                                        },
                                      ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFeatureTile(String title, IconData icon, Color color, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        height: 80,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              spreadRadius: 1,
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Stack(
          children: [
            Positioned(
              right: -10,
              bottom: -10,
              child: Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(icon, size: 24, color: Colors.white),
                  const SizedBox(height: 4),
                  Text(
                    title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                    maxLines: 2,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatCard(String value, String label, Color color) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Column(
        children: [
          Text(
            value,
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              color: color,
              fontWeight: FontWeight.w500,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }
}
