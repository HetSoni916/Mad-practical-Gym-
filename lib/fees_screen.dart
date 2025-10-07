import 'package:flutter/material.dart';
import 'fee.dart';
import 'member.dart';
import 'database_service.dart';

class FeesScreen extends StatefulWidget {
  @override
  _FeesScreenState createState() => _FeesScreenState();
}

class _FeesScreenState extends State<FeesScreen> {
  final DatabaseService _db = DatabaseService();
  List<Fee> _fees = [];
  List<Member> _members = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  void _loadData() async {
    try {
      final fees = await _db.getFees();
      final members = await _db.getMembers();
      if (mounted) {
        setState(() {
          _fees = fees;
          _members = members;
          _isLoading = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return Scaffold(
        appBar: AppBar(title: Text('Fee Management')),
        body: Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text('Fee Management'),
        actions: [
          IconButton(
            icon: Icon(Icons.add),
            onPressed: _showAddFeeDialog,
          ),
        ],
      ),
      body: _members.isEmpty
          ? Center(
              child: Text('No members found. Register members first.'),
            )
          : _fees.isEmpty
              ? Center(
                  child: Text('No fees added. Tap + to add fees.'),
                )
              : ListView.builder(
                  itemCount: _fees.length,
                  itemBuilder: (context, index) {
                    final fee = _fees[index];
                    final member = _members.firstWhere(
                      (m) => m.id == fee.memberId,
                      orElse: () => Member(
                        id: '',
                        name: 'Unknown',
                        email: '',
                        phone: '',
                        membershipPlan: '',
                        joinDate: DateTime.now(),
                      ),
                    );

                    return Card(
                      margin: EdgeInsets.all(8),
                      child: ListTile(
                        title: Text(member.name),
                        subtitle: Text(
                          'Amount: \$${fee.amount}\nDue: ${fee.dueDate.toString().split(' ')[0]}',
                        ),
                        trailing: fee.isPaid
                            ? Icon(Icons.check_circle, color: Colors.green)
                            : ElevatedButton(
                                onPressed: () => _markAsPaid(fee),
                                child: Text('Pay'),
                              ),
                      ),
                    );
                  },
                ),
    );
  }

  void _showAddFeeDialog() {
    if (_members.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('No members found. Register members first.')),
      );
      return;
    }

    final amountController = TextEditingController();
    String selectedMemberId = _members.first.id;

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Add Fee'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            DropdownButtonFormField<String>(
              value: selectedMemberId,
              decoration: InputDecoration(labelText: 'Select Member'),
              items: _members
                  .map((member) => DropdownMenuItem(
                        value: member.id,
                        child: Text(member.name),
                      ))
                  .toList(),
              onChanged: (value) => selectedMemberId = value!,
            ),
            SizedBox(height: 16),
            TextField(
              controller: amountController,
              decoration: InputDecoration(labelText: 'Amount (\$)'),
              keyboardType: TextInputType.number,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              if (amountController.text.isNotEmpty) {
                _addFee(selectedMemberId, amountController.text);
              }
            },
            child: Text('Add Fee'),
          ),
        ],
      ),
    );
  }

  void _addFee(String memberId, String amount) async {
    try {
      final fee = Fee(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        memberId: memberId,
        amount: double.parse(amount),
        dueDate: DateTime.now().add(Duration(days: 30)),
      );
      await _db.addFee(fee);
      Navigator.pop(context);
      _loadData();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Fee added successfully')),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error adding fee')),
      );
    }
  }

  void _markAsPaid(Fee fee) async {
    final updatedFee = Fee(
      id: fee.id,
      memberId: fee.memberId,
      amount: fee.amount,
      dueDate: fee.dueDate,
      isPaid: true,
      paymentDate: DateTime.now(),
    );
    await _db.updateFee(updatedFee);
    _loadData();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Payment recorded successfully')),
    );
  }
}