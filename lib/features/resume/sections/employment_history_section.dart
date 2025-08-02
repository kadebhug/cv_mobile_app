import 'package:flutter/material.dart';

class EmploymentHistorySection extends StatefulWidget {
  final List<Map<String, dynamic>>? initialEntries;
  final Function(List<Map<String, dynamic>>)? onChanged;

  const EmploymentHistorySection({
    super.key,
    this.initialEntries,
    this.onChanged,
  });

  @override
  State<EmploymentHistorySection> createState() => _EmploymentHistorySectionState();
}

class _EmploymentHistorySectionState extends State<EmploymentHistorySection> {
  List<Map<String, dynamic>> entries = [];
  Set<String> expandedEntries = {}; // Track expanded state by entry ID

  @override
  void initState() {
    super.initState();
    entries = widget.initialEntries ?? [];
    // Set all entries as expanded by default
    expandedEntries = entries.map((e) => e['id'].toString()).toSet();
  }

  void _addEntry() {
    final newId = DateTime.now().millisecondsSinceEpoch.toString();
    setState(() {
      entries.add({
        'id': newId,
        'jobTitle': '',
        'company': '',
        'startDate': '',
        'endDate': '',
        'isCurrentJob': false,
        'description': '',
      });
      // New entries start expanded
      expandedEntries.add(newId);
    });
    widget.onChanged?.call(entries);
  }

  void _removeEntry(int index) {
    final entryId = entries[index]['id'].toString();
    setState(() {
      entries.removeAt(index);
      expandedEntries.remove(entryId);
    });
    widget.onChanged?.call(entries);
  }

  void _toggleExpanded(String entryId) {
    setState(() {
      if (expandedEntries.contains(entryId)) {
        expandedEntries.remove(entryId);
      } else {
        expandedEntries.add(entryId);
      }
    });
  }

  void _updateEntry(int index, String field, dynamic value) {
    entries[index][field] = value;
    
    // If marking as current job, set end date to "Present"
    if (field == 'isCurrentJob' && value == true) {
      entries[index]['endDate'] = 'Present';
    }
    
    widget.onChanged?.call(entries);
  }

  void _reorderEntries(int oldIndex, int newIndex) {
    setState(() {
      if (newIndex > oldIndex) newIndex--;
      final entry = entries.removeAt(oldIndex);
      entries.insert(newIndex, entry);
    });
    widget.onChanged?.call(entries);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Employment History',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            IconButton(
              onPressed: _addEntry,
              icon: const Icon(Icons.add_circle_outline),
              color: const Color(0xFF8B5CF6),
            ),
          ],
        ),
        const SizedBox(height: 16),
        if (entries.isEmpty)
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: Colors.grey[50],
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: Colors.grey[300]!),
            ),
            child: const Center(
              child: Text(
                'No employment history added yet.\nClick the + button to add your first entry.',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.grey),
              ),
            ),
          )
        else
          ReorderableListView(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            onReorder: _reorderEntries,
            buildDefaultDragHandles: false, // Disable automatic drag handles
            children: entries.asMap().entries.map((mapEntry) {
              final index = mapEntry.key;
              final entry = mapEntry.value;
              return _buildEmploymentCard(entry, index);
            }).toList(),
          ),
      ],
    );
  }

  Widget _buildEmploymentCard(Map<String, dynamic> entry, int index) {
    final entryId = entry['id'].toString();
    final isExpanded = expandedEntries.contains(entryId);
    
    return Card(
      key: ValueKey(entry['id']),
      margin: const EdgeInsets.only(bottom: 12),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.grey[50],
          borderRadius: BorderRadius.circular(8),
        ),
        child: Column(
          children: [
            Row(
              children: [
                ReorderableDragStartListener(
                  index: index,
                  child: const Icon(
                    Icons.drag_handle, 
                    color: Colors.grey,
                    size: 24,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    entry['jobTitle']?.isNotEmpty == true 
                        ? entry['jobTitle'] 
                        : 'Employment ${index + 1}',
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                ),
                IconButton(
                  onPressed: () => _toggleExpanded(entryId),
                  icon: Icon(
                    isExpanded ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down,
                    color: Colors.grey[600],
                  ),
                  iconSize: 24,
                ),
                IconButton(
                  onPressed: () => _removeEntry(index),
                  icon: const Icon(Icons.delete_outline),
                  color: Colors.red,
                  iconSize: 20,
                ),
              ],
            ),
            AnimatedSize(
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeInOut,
              child: isExpanded 
                ? Column(
                    children: [
                      const SizedBox(height: 12),
                      _buildTextField('Job Title', entry['jobTitle'], (value) {
                        _updateEntry(index, 'jobTitle', value);
                      }),
                      const SizedBox(height: 12),
                      _buildTextField('Company', entry['company'], (value) {
                        _updateEntry(index, 'company', value);
                      }),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(
                            child: _buildDateField('Start Date', entry['startDate'], (value, _) {
                              _updateEntry(index, 'startDate', value);
                            }),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: _buildDateField(
                              'End Date', 
                              entry['isCurrentJob'] ? 'Present' : entry['endDate'], 
                              entry['isCurrentJob'] ? null : (value, _) {
                                _updateEntry(index, 'endDate', value);
                              },
                              isCurrentJob: entry['isCurrentJob'] ?? false,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      _buildDescriptionField(entry['description'], (value) {
                        _updateEntry(index, 'description', value);
                      }),
                    ],
                  )
                : const SizedBox.shrink(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField(String label, String initialValue, Function(String) onChanged) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: Colors.black,
          ),
        ),
        const SizedBox(height: 4),
        TextFormField(
          initialValue: initialValue,
          onChanged: onChanged,
        ),
      ],
    );
  }

  Widget _buildDateField(String label, String value, Function(String, bool)? onChanged, {bool? isCurrentJob}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: Colors.black,
          ),
        ),
        const SizedBox(height: 4),
        GestureDetector(
          onTap: () => label == 'End Date' 
              ? _selectEndDate(value, onChanged!, isCurrentJob ?? false) 
              : _selectDate(value, (dateValue) => onChanged!(dateValue, false)),
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey[300]!),
              borderRadius: BorderRadius.circular(10),
              color: Colors.white,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  value.isEmpty ? 'Select date' : value,
                  style: TextStyle(
                    color: value.isEmpty ? Colors.grey[600] : Colors.black,
                    fontSize: 16,
                  ),
                ),
                Icon(
                  Icons.calendar_today,
                  size: 16,
                  color: Colors.grey[600],
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Future<void> _selectEndDate(String currentValue, Function(String, bool) onChanged, bool isCurrentJob) async {
    bool currentlyWorking = isCurrentJob;
    
    // Parse current value if it exists and not "Present"
    if (currentValue.isNotEmpty && currentValue != 'Present') {
      try {
        final parts = currentValue.split('/');
        if (parts.length == 2) {
          // This is for parsing existing date values
        }
      } catch (e) {
        // Use current date if parsing fails
      }
    }

    final result = await showDialog<Map<String, dynamic>>(
      context: context,
      builder: (BuildContext context) {
        return StatefulBuilder(
          builder: (context, setState) {
            return AlertDialog(
              title: const Text('End Date'),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Currently working toggle
                  Row(
                    children: [
                      Transform.scale(
                        scale: 0.9,
                        child: Switch(
                          value: currentlyWorking,
                          onChanged: (value) {
                            setState(() {
                              currentlyWorking = value;
                            });
                          },
                          activeColor: const Color(0xFF8B5CF6),
                        ),
                      ),
                      const SizedBox(width: 8),
                      const Text(
                        'Currently work here',
                        style: TextStyle(fontSize: 14),
                      ),
                    ],
                  ),
                  if (!currentlyWorking) ...[
                    const SizedBox(height: 16),
                    // Year selector
                    Row(
                      children: [
                        const Text('Year: ', style: TextStyle(fontWeight: FontWeight.w600)),
                        Expanded(
                          child: DropdownButton<int>(
                            value: DateTime.now().year,
                            isExpanded: true,
                            items: List.generate(50, (index) {
                              final year = DateTime.now().year - index + 5;
                              return DropdownMenuItem(
                                value: year,
                                child: Text(year.toString()),
                              );
                            }),
                            onChanged: (value) {
                              // Handle year selection
                            },
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    // Month selector
                    Row(
                      children: [
                        const Text('Month: ', style: TextStyle(fontWeight: FontWeight.w600)),
                        Expanded(
                          child: DropdownButton<int>(
                            value: DateTime.now().month,
                            isExpanded: true,
                            items: [
                              'January', 'February', 'March', 'April', 'May', 'June',
                              'July', 'August', 'September', 'October', 'November', 'December'
                            ].asMap().entries.map((entry) {
                              return DropdownMenuItem(
                                value: entry.key + 1,
                                child: Text(entry.value),
                              );
                            }).toList(),
                            onChanged: (value) {
                              // Handle month selection
                            },
                          ),
                        ),
                      ],
                    ),
                  ],
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: const Text('Cancel'),
                ),
                ElevatedButton(
                  onPressed: () {
                    Navigator.of(context).pop({
                      'isCurrentJob': currentlyWorking,
                    });
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF8B5CF6),
                    foregroundColor: Colors.white,
                  ),
                  child: const Text('Select'),
                ),
              ],
            );
          },
        );
      },
    );

    if (result != null) {
      final isCurrentJobResult = result['isCurrentJob'] as bool;
      if (isCurrentJobResult) {
        onChanged('Present', true);
      } else {
        onChanged('', false);
      }
    }
  }

  Future<void> _selectDate(String currentValue, Function(String) onChanged) async {
    int selectedYear = DateTime.now().year;
    int selectedMonth = DateTime.now().month;
    
    // Parse current value if it exists (assuming MM/yyyy format)
    if (currentValue.isNotEmpty) {
      try {
        final parts = currentValue.split('/');
        if (parts.length == 2) {
          selectedMonth = int.parse(parts[0]);
          selectedYear = int.parse(parts[1]);
        }
      } catch (e) {
        // Use current date if parsing fails
      }
    }

    final result = await showDialog<Map<String, int>>(
      context: context,
      builder: (BuildContext context) {
        return StatefulBuilder(
          builder: (context, setState) {
            return AlertDialog(
              title: const Text('Select Month and Year'),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Year selector
                  Row(
                    children: [
                      const Text('Year: ', style: TextStyle(fontWeight: FontWeight.w600)),
                      Expanded(
                        child: DropdownButton<int>(
                          value: selectedYear,
                          isExpanded: true,
                          items: List.generate(50, (index) {
                            final year = DateTime.now().year - index + 5;
                            return DropdownMenuItem(
                              value: year,
                              child: Text(year.toString()),
                            );
                          }),
                          onChanged: (value) {
                            if (value != null) {
                              setState(() {
                                selectedYear = value;
                              });
                            }
                          },
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  // Month selector
                  Row(
                    children: [
                      const Text('Month: ', style: TextStyle(fontWeight: FontWeight.w600)),
                      Expanded(
                        child: DropdownButton<int>(
                          value: selectedMonth,
                          isExpanded: true,
                          items: [
                            'January', 'February', 'March', 'April', 'May', 'June',
                            'July', 'August', 'September', 'October', 'November', 'December'
                          ].asMap().entries.map((entry) {
                            return DropdownMenuItem(
                              value: entry.key + 1,
                              child: Text(entry.value),
                            );
                          }).toList(),
                          onChanged: (value) {
                            if (value != null) {
                              setState(() {
                                selectedMonth = value;
                              });
                            }
                          },
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: const Text('Cancel'),
                ),
                ElevatedButton(
                  onPressed: () {
                    Navigator.of(context).pop({
                      'month': selectedMonth,
                      'year': selectedYear,
                    });
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF8B5CF6),
                    foregroundColor: Colors.white,
                  ),
                  child: const Text('Select'),
                ),
              ],
            );
          },
        );
      },
    );

    if (result != null) {
      final formattedDate = '${result['month']!.toString().padLeft(2, '0')}/${result['year']}';
      onChanged(formattedDate);
    }
  }

  Widget _buildDescriptionField(String initialValue, Function(String) onChanged) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Description',
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: Colors.black,
          ),
        ),
        const SizedBox(height: 4),
        TextFormField(
          initialValue: initialValue,
          maxLines: 3,
          onChanged: onChanged,
          decoration: const InputDecoration(
            hintText: 'Job description and achievements...',
          ),
        ),
      ],
    );
  }
}