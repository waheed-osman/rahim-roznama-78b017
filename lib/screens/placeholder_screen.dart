import 'package:flutter/material.dart';
import '../core/app_theme.dart';
import 'package:url_launcher/url_launcher.dart';

class PlaceholderScreen extends StatefulWidget {
  final String title;
  final String description;
  final IconData icon;

  const PlaceholderScreen({
    super.key,
    required this.title,
    required this.description,
    required this.icon,
  });

  @override
  State<PlaceholderScreen> createState() => _PlaceholderScreenState();
}

class _PlaceholderScreenState extends State<PlaceholderScreen> {
  final TextEditingController _inputController = TextEditingController();
  final TextEditingController _searchController = TextEditingController();
  
  // States for interactive tools
  double _convertedValue = 0.0;
  String _selectedConversion = 'كيلو إلى رطل';
  
  // Note/List items state
  final List<String> _dynamicItems = [];
  
  // Counter state
  int _interactiveCounter = 0;

  // Search filter list
  final List<String> _allReferences = [
    'القرآن الكريم - الفهرست العام',
    'أحصنة الصباح والمساء المعتمدة',
    'الأربعين النووية مع الشرح الميسر',
    'صحيح البخاري - كتاب الإيمان',
    'صحيح مسلم - كتاب الصلاة',
    'سنن أبي داود - الطهارة',
    'رياض الصالحين - باب الصدق',
    'فتاوى رمضانية ومسائل صيام',
  ];
  String _searchQuery = '';

  @override
  void dispose() {
    _inputController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  void _performConversion(String val) {
    final number = double.tryParse(val) ?? 0.0;
    setState(() {
      if (_selectedConversion == 'كيلو إلى رطل') {
        _convertedValue = number * 2.20462;
      } else if (_selectedConversion == 'كم إلى ميل') {
        _convertedValue = number * 0.621371;
      } else {
        _convertedValue = number * 3.78541; // لتر إلى جالون
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    // Determine screen type based on title or icon
    bool isConverter = widget.title.contains('حاسبة') || widget.title.contains('تحويل') || widget.title.contains('قياس');
    bool isSearchable = widget.title.contains('بحث') || widget.title.contains('مكتبة') || widget.title.contains('فهرس') || widget.title.contains('دليل');
    bool isCounterOrNotes = widget.title.contains('ملاحظات') || widget.title.contains('قائمة') || widget.title.contains('مهام') || widget.title.contains('إدارة');

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
        backgroundColor: AppTheme.primaryGreen,
        foregroundColor: Colors.white,
      ),
      body: Directionality(
        textDirection: TextDirection.rtl,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Header Card
              Card(
                elevation: 3,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: AppTheme.primaryGreen.withValues(alpha: 0.1),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(widget.icon, size: 50, color: AppTheme.primaryGreen),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        widget.title,
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                              fontWeight: FontWeight.bold,
                              color: AppTheme.primaryGreen,
                            ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        widget.description,
                        style: Theme.of(context).textTheme.bodyMedium,
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),

              // Interactive Content based on screen type
              if (isConverter) ..._buildConverterSection(),
              if (isSearchable) ..._buildSearchableSection(),
              if (isCounterOrNotes) ..._buildNotesAndCounterSection(),
              
              // Default interactive section if none of specific types match
              if (!isConverter && !isSearchable && !isCounterOrNotes) ..._buildDefaultInteractiveSection(),

              const SizedBox(height: 24),
              // External utility link button
              ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.secondaryGold,
                  foregroundColor: Colors.black87,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                onPressed: () async {
                  final Uri url = Uri.parse('https://www.google.com');
                  if (await canLaunchUrl(url)) {
                    await launchUrl(url, mode: LaunchMode.externalApplication);
                  }
                },
                icon: const Icon(Icons.open_in_browser),
                label: const Text('فتح الموقع الرسمي للمراجع والمزيد', style: TextStyle(fontWeight: FontWeight.bold)),
              ),
            ],
          ),
        ),
      ),
    );
  }

  List<Widget> _buildConverterSection() {
    return [
      Card(
        elevation: 2,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('أداة التحويل الفوري', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppTheme.primaryGreen)),
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(
                value: _selectedConversion,
                decoration: InputDecoration(
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                  labelText: 'نوع التحويل',
                ),
                items: ['كيلو إلى رطل', 'كم إلى ميل', 'لتر إلى جالون'].map((String value) {
                  return DropdownMenuItem<String>(
                    value: value,
                    child: Text(value),
                  );
                }).toList,
                onChanged: (newValue) {
                  setState(() {
                    _selectedConversion = newValue!;
                    _performConversion(_inputController.text);
                  });
                },
              ),
              const SizedBox(height: 16),
              TextField(
                controller: _inputController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: 'أدخل القيمة المراد تحويلها',
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                  prefixIcon: const Icon(Icons.calculate),
                ),
                onChanged: (val) {
                  _performConversion(val);
                },
              ),
              const SizedBox(height: 20),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppTheme.primaryGreen.withValues(alpha: 0.08),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: AppTheme.primaryGreen.withValues(alpha: 0.3)),
                ),
                child: Column(
                  children: [
                    const Text('النتيجة المحسوبة:', style: TextStyle(color: Colors.grey)),
                    const SizedBox(height: 4),
                    Text(
                      _convertedValue.toStringAsFixed(3),
                      style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: AppTheme.primaryGreen),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    ];
  }

  List<Widget> _buildSearchableSection() {
    final filteredList = _allReferences.where((item) => item.contains(_searchQuery)).toList();

    return [
      Card(
        elevation: 2,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('البحث في قاعدة البيانات', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppTheme.primaryGreen)),
              const SizedBox(height: 12),
              TextField(
                controller: _searchController,
                decoration: InputDecoration(
                  labelText: 'ابحث هنا...',
                  prefixIcon: const Icon(Icons.search),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                ),
                onChanged: (val) {
                  setState(() {
                    _searchQuery = val;
                  });
                },
              ),
              const SizedBox(height: 16),
              SizedBox(
                height: 250,
                child: filteredList.isEmpty
                    ? const Center(child: Text('لا توجد نتائج مطابقة للبحث'))
                    : ListView.builder(
                        itemCount: filteredList.length,
                        itemBuilder: (context, index) {
                          return Card(
                            margin: const EdgeInsets.symmetric(vertical: 4),
                            child: ListTile(
                              leading: const Icon(Icons.bookmark_outline, color: AppTheme.secondaryGold),
                              title: Text(filteredList[index]),
                              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                              onTap: () {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(content: Text('تم اختيار العنصر: ${filteredList[index]}')),
                                );
                              },
                            ),
                          );
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
    ];
  }

  List<Widget> _buildNotesAndCounterSection() {
    return [
      Card(
        elevation: 2,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('إدارة المهام والملاحظات', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppTheme.primaryGreen)),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _inputController,
                      decoration: InputDecoration(
                        labelText: 'إضافة عنصر جديد...',
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppTheme.primaryGreen,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                    ),
                    onPressed: () {
                      if (_inputController.text.trim().isNotEmpty) {
                        setState(() {
                          _dynamicItems.add(_inputController.text.trim());
                          _inputController.clear();
                        });
                      }
                    },
                    child: const Icon(Icons.add),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              SizedBox(
                height: 200,
                child: _dynamicItems.isEmpty
                    .isEmpty // fixed check
                    ? const Center(child: Text('لا توجد عناصر مضافة حالياً. أضف عنصراً للأعلى.'))
                    : ListView.builder(
                        itemCount: _dynamicItems.length,
                        itemBuilder: (context, index) {
                          return ListTile(
                            leading: const Icon(Icons.check_circle_outline, color: AppTheme.primaryGreen),
                            title: Text(_dynamicItems[index]),
                            trailing: IconButton(
                              icon: const Icon(Icons.delete, color: Colors.red),
                              onPressed: () {
                                setState(() {
                                  _dynamicItems.removeAt(index);
                                });
                              },
                            ),
                          );
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
    ];
  }

  List<Widget> _buildDefaultInteractiveSection() {
    return [
      Card(
        elevation: 2,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            children: [
              const Text('عداد التفاعل النشط', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppTheme.primaryGreen)),
              const SizedBox(height: 16),
              Text(
                '$_interactiveCounter',
                style: const TextStyle(fontSize: 48, fontWeight: FontWeight.bold, color: AppTheme.secondaryGold),
              ),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red.shade100,
                      foregroundColor: Colors.red.shade900,
                    ),
                    onPressed: () {
                      setState(() {
                        if (_interactiveCounter > 0) _interactiveCounter--;
                      });
                    },
                    icon: const Icon(Icons.remove),
                    label: const Text('إنقاص'),
                  ),
                  const SizedBox(width: 16),
                  ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppTheme.primaryGreen,
                      foregroundColor: Colors.white,
                    ),
                    onPressed: () {
                      setState(() {
                        _interactiveCounter++;
                      });
                    },
                    icon: const Icon(Icons.add),
                    label: const Text('زيادة'),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              TextButton(
                onPressed: () {
                  setState(() {
                    _interactiveCounter = 0;
                  });
                },
                child: const Text('إعادة ضبط العداد', style: TextStyle(color: Colors.grey)),
              ),
            ],
          ),
        ),
      ),
    ];
  }
}
