import 'package:flutter/material.dart';

class PendingStudentsPage extends StatefulWidget {
  const PendingStudentsPage({super.key});

  @override
  State<PendingStudentsPage> createState() => _PendingStudentsPageState();
}

class _PendingStudentsPageState extends State<PendingStudentsPage> {
  final TextEditingController _searchController = TextEditingController();
  String selectedGrade = 'All Grades';
  String selectedPriority = 'All Priority';
  String selectedSortBy = 'Newest First';
  bool selectAll = false;
  List<bool> selectedStudents = [];
  int selectedCount = 0;

  // Mock data for demonstration
  final List<Map<String, dynamic>> pendingApplications = [];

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
                    ElevatedButton.icon(
                      onPressed: () => Navigator.pop(context),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF9B59B6),
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(25),
                        ),
                        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                      ),
                      icon: const Icon(Icons.arrow_back, size: 20),
                      label: const Text('Back to Dashboard'),
                    ),
                    const SizedBox(width: 16),
                    // All Students Button
                    ElevatedButton.icon(
                      onPressed: () => Navigator.pushNamed(context, '/student-list'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF4ECDC4),
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(25),
                        ),
                        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                      ),
                      icon: const Icon(Icons.people, size: 20),
                      label: const Text('All Students'),
                    ),
                    const SizedBox(width: 16),
                    // Approved Students Button
                    ElevatedButton.icon(
                      onPressed: () {
                        // Navigate to approved students
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF2ECC71),
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(25),
                        ),
                        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                      ),
                      icon: const Icon(Icons.check_circle, size: 20),
                      label: const Text('Approved Students'),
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
                          const Icon(
                            Icons.hourglass_empty,
                            size: 32,
                            color: Color(0xFFFF9800),
                          ),
                          const SizedBox(width: 12),
                          const Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Pending Student Applications / විභාග අකඩ නගැසි අධිළමෂන්',
                                  style: TextStyle(
                                    fontSize: 24,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.black87,
                                  ),
                                ),
                                Text(
                                  'Students awaiting approval for registration',
                                  style: TextStyle(
                                    fontSize: 16,
                                    color: Colors.grey,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          // Pending Badge
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                            decoration: BoxDecoration(
                              color: const Color(0xFFFF9800),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: const Text(
                              '0 Pending',
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 24),

                      // Statistics Cards
                      Row(
                        children: [
                          Expanded(
                            child: _buildStatCard('0', 'Total Pending', const Color(0xFF4ECDC4)),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: _buildStatCard('0', 'Applied Today', const Color(0xFF4ECDC4)),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: _buildStatCard('0', 'High Priority', const Color(0xFF4ECDC4)),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: _buildStatCard('0', 'Avg Processing (days)', const Color(0xFF4ECDC4)),
                          ),
                        ],
                      ),

                      const SizedBox(height: 24),

                      // Bulk Actions Section
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: const Color(0xFFFFC1CC),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          children: [
                            Checkbox(
                              value: selectAll,
                              onChanged: (value) {
                                setState(() {
                                  selectAll = value ?? false;
                                });
                              },
                            ),
                            const Text(
                              'Select All',
                              style: TextStyle(fontWeight: FontWeight.w500),
                            ),
                            const SizedBox(width: 16),
                            ElevatedButton.icon(
                              onPressed: selectedCount > 0 ? () {
                                // Handle bulk approve
                              } : null,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFF2ECC71),
                                foregroundColor: Colors.white,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                              ),
                              icon: const Icon(Icons.check, size: 18),
                              label: const Text('Bulk Approve'),
                            ),
                            const SizedBox(width: 12),
                            ElevatedButton.icon(
                              onPressed: selectedCount > 0 ? () {
                                // Handle bulk reject
                              } : null,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFFE74C3C),
                                foregroundColor: Colors.white,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                              ),
                              icon: const Icon(Icons.close, size: 18),
                              label: const Text('Bulk Reject'),
                            ),
                            const Spacer(),
                            Text(
                              '$selectedCount selected',
                              style: const TextStyle(
                                fontWeight: FontWeight.w500,
                                color: Colors.black54,
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 24),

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
                                      hintText: 'Search by name, admission number, or contact / නම, පඳවීපුරුප් අිංකය දිශ් සම්බන්ධතා අනුව සිදුණ',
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
                                    backgroundColor: const Color(0xFFE91E63),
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
                                const Text('Grade:', style: TextStyle(fontWeight: FontWeight.w500)),
                                const SizedBox(width: 8),
                                DropdownButton<String>(
                                  value: selectedGrade,
                                  items: ['All Grades', 'Grade 1', 'Grade 2', 'Grade 3', 'Grade 4', 'Grade 5']
                                      .map((grade) => DropdownMenuItem(
                                            value: grade,
                                            child: Text(grade),
                                          ))
                                      .toList(),
                                  onChanged: (value) {
                                    setState(() {
                                      selectedGrade = value!;
                                    });
                                  },
                                ),
                                const SizedBox(width: 24),
                                const Text('Priority:', style: TextStyle(fontWeight: FontWeight.w500)),
                                const SizedBox(width: 8),
                                DropdownButton<String>(
                                  value: selectedPriority,
                                  items: ['All Priority', 'High', 'Medium', 'Low']
                                      .map((priority) => DropdownMenuItem(
                                            value: priority,
                                            child: Text(priority),
                                          ))
                                      .toList(),
                                  onChanged: (value) {
                                    setState(() {
                                      selectedPriority = value!;
                                    });
                                  },
                                ),
                                const SizedBox(width: 24),
                                const Text('Sort by:', style: TextStyle(fontWeight: FontWeight.w500)),
                                const SizedBox(width: 8),
                                DropdownButton<String>(
                                  value: selectedSortBy,
                                  items: ['Newest First', 'Oldest First', 'Priority', 'Name A-Z']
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

                      // Applications List
                      Expanded(
                        child: Container(
                          padding: const EdgeInsets.all(24),
                          decoration: BoxDecoration(
                            color: Colors.grey[50],
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.celebration,
                                  size: 64,
                                  color: Colors.orange,
                                ),
                                SizedBox(height: 16),
                                Text(
                                  '🎉 No Pending Applications!',
                                  style: TextStyle(
                                    fontSize: 24,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.black87,
                                  ),
                                ),
                                SizedBox(height: 8),
                                Text(
                                  'All applications have been processed. Great job!',
                                  style: TextStyle(
                                    fontSize: 16,
                                    color: Colors.grey,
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
            ],
          ),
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
              fontSize: 32,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 14,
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
