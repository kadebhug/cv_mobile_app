// date_picker_dialogs.dart
import 'package:flutter/material.dart';

class DatePickerDialogs {
  static Future<void> selectEndDate({
    required BuildContext context,
    required String currentValue,
    required Function(String, dynamic) onChanged,
    required Map<String, dynamic> entry,
    required String toggleLabel,
    Color accentColor = const Color(0xFF8B5CF6),
  }) async {
    bool currentlyWorking = entry['isCurrentJob'] ?? entry['isCurrent'] ?? false;
    int selectedYear = DateTime.now().year;
    int selectedMonth = DateTime.now().month;
    
    // Parse current value if it exists and not "Present"
    if (currentValue.isNotEmpty && currentValue != 'Present') {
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
                          activeColor: accentColor,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          toggleLabel,
                          style: const TextStyle(fontSize: 14),
                        ),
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
                            items: const [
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
                      'isCurrent': currentlyWorking,
                      'selectedMonth': selectedMonth,
                      'selectedYear': selectedYear,
                    });
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: accentColor,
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
      final isCurrentResult = result['isCurrentJob'] as bool? ?? result['isCurrent'] as bool? ?? false;
      if (isCurrentResult) {
        onChanged('endDate', 'Present');
        onChanged('isCurrentJob', true);
        onChanged('isCurrent', true);
      } else {
        final month = result['selectedMonth'] as int;
        final year = result['selectedYear'] as int;
        final formattedDate = '${month.toString().padLeft(2, '0')}/$year';
        onChanged('endDate', formattedDate);
        onChanged('isCurrentJob', false);
        onChanged('isCurrent', false);
      }
    }
  }

  static Future<void> selectDate({
    required BuildContext context,
    required String currentValue,
    required Function(String) onChanged,
    Color accentColor = const Color(0xFF8B5CF6),
  }) async {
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
                          items: const [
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
                    backgroundColor: accentColor,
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
}