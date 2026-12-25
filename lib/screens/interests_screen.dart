import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class InterestsScreen extends StatefulWidget {
  const InterestsScreen({super.key});

  @override
  State<InterestsScreen> createState() => _InterestsScreenState();
}

class _InterestsScreenState extends State<InterestsScreen> {
  int mainTab = 0;
  int statusTab = 0;
  bool declinedByYou = false;
  bool declinedByOthers = false;

  static const Color purple = AppTheme.purple;
  static const Color navy = AppTheme.navy;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 20),
            Container(
              width: 290,
              height: 52,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(35),
                border: Border.all(color: AppTheme.line),
                boxShadow: const [
                  BoxShadow(color: Colors.black12, blurRadius: 8),
                ],
              ),
              child: Row(
                children: [
                  _mainTab('Regular', 0),
                  _mainTab('PRIME', 1),
                ],
              ),
            ),
            const SizedBox(height: 25),
            Row(
              children: [
                _topTab('Interests Received', 0),
                _topTab('Interests Sent', 1),
              ],
            ),
            Container(
              color: AppTheme.pale,
              padding: const EdgeInsets.symmetric(vertical: 12),
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    _statusButton('Pending', 0),
                    _statusButton('Accepted / Replied', 1),
                    _statusButton('Declined', 2),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(18),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      statusTab == 2
                          ? 'Interests that were declined'
                          : statusTab == 1
                          ? 'Accepted interests'
                          : 'Pending interests',
                      style: const TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 16,
                        color: navy,
                      ),
                    ),
                  ),
                  OutlinedButton.icon(
                    onPressed: _showFilter,
                    icon: const Icon(Icons.tune, size: 18),
                    label: const Text('Filter'),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: navy,
                      side: const BorderSide(color: AppTheme.line),
                      shape: const StadiumBorder(),
                    ),
                  ),
                  IconButton(
                    onPressed: () {},
                    icon: const Icon(Icons.search, size: 26, color: navy),
                  ),
                ],
              ),
            ),
            const Divider(height: 1),
            const Expanded(
              child: Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.people_outline,
                      size: 90,
                      color: AppTheme.muted,
                    ),
                    SizedBox(height: 18),
                    Text(
                      'You have no interests yet',
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w700,
                        color: navy,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _mainTab(String title, int index) {
    final selected = mainTab == index;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => mainTab = index),
        child: Container(
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: selected ? navy : Colors.white,
            borderRadius: BorderRadius.circular(35),
          ),
          child: Text(
            title,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: selected ? Colors.white : navy,
              fontSize: 16,
            ),
          ),
        ),
      ),
    );
  }

  Widget _topTab(String title, int index) {
    final selected = mainTab == index;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => mainTab = index),
        child: Container(
          padding: const EdgeInsets.only(bottom: 12),
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(
                color: selected ? purple : Colors.transparent,
                width: 3.5,
              ),
            ),
          ),
          child: Text(
            title,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: selected ? purple : AppTheme.muted,
              fontSize: 15,
              fontWeight: selected ? FontWeight.bold : FontWeight.normal,
            ),
          ),
        ),
      ),
    );
  }

  Widget _statusButton(String title, int index) {
    final selected = statusTab == index;
    return GestureDetector(
      onTap: () => setState(() => statusTab = index),
      child: Container(
        margin: const EdgeInsets.only(left: 12),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: selected ? Colors.white : Colors.transparent,
          border: Border.all(color: selected ? purple : AppTheme.line),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Text(
          title,
          style: TextStyle(
            color: selected ? purple : navy,
            fontWeight: selected ? FontWeight.bold : FontWeight.normal,
          ),
        ),
      ),
    );
  }

  void _showFilter() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setSheetState) {
            return SafeArea(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(25, 25, 25, 20),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Filter',
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: navy,
                          ),
                        ),
                        IconButton(
                          onPressed: () => Navigator.pop(context),
                          icon: const Icon(Icons.close, size: 28),
                        ),
                      ],
                    ),
                    const Divider(height: 30),
                    CheckboxListTile(
                      contentPadding: EdgeInsets.zero,
                      value: declinedByYou,
                      activeColor: purple,
                      title: const Text(
                        'Declined by you',
                        style: TextStyle(fontWeight: FontWeight.w600, color: navy),
                      ),
                      subtitle: const Text(
                        'Matches whose interest you declined',
                        style: TextStyle(color: AppTheme.muted),
                      ),
                      onChanged: (v) {
                        setSheetState(() => declinedByYou = v ?? false);
                        setState(() {});
                      },
                    ),
                    CheckboxListTile(
                      contentPadding: EdgeInsets.zero,
                      value: declinedByOthers,
                      activeColor: purple,
                      title: const Text(
                        'Declined by others',
                        style: TextStyle(fontWeight: FontWeight.w600, color: navy),
                      ),
                      subtitle: const Text(
                        'Matches who declined your interest',
                        style: TextStyle(color: AppTheme.muted),
                      ),
                      onChanged: (v) {
                        setSheetState(() => declinedByOthers = v ?? false);
                        setState(() {});
                      },
                    ),
                    const Divider(height: 30),
                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton(
                            onPressed: () {
                              setState(() {
                                declinedByYou = false;
                                declinedByOthers = false;
                              });
                              Navigator.pop(context);
                            },
                            child: const Text('Clear'),
                          ),
                        ),
                        const SizedBox(width: 15),
                        Expanded(
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: purple,
                              foregroundColor: Colors.white,
                            ),
                            onPressed: () => Navigator.pop(context),
                            child: const Text('Apply'),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }
}
