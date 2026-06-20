import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import '../../data/models/models.dart';

class LocalDbService extends GetxService {
  final _box = GetStorage();

  // Keys
  static const String keyMembers = 'members';
  static const String keySavings = 'savings';
  static const String keyLoans = 'loans';
  static const String keyAttendance = 'attendance';
  static const String keyReminders = 'reminders';
  static const String keyLanguage = 'language';
  static const String keyPinLock = 'pin_lock';
  static const String keyIsFirstRun = 'is_first_run';

  Future<LocalDbService> init() async {
    await GetStorage.init();
    if (_box.read(keyIsFirstRun) ?? true) {
      await _seedInitialData();
      _box.write(keyIsFirstRun, false);
    }
    return this;
  }

  // Getters
  String getLanguage() => _box.read(keyLanguage) ?? 'ml';
  void saveLanguage(String langCode) => _box.write(keyLanguage, langCode);

  bool isPinLockEnabled() => _box.read(keyPinLock) ?? true;
  void savePinLock(bool value) => _box.write(keyPinLock, value);

  // Members CRUD
  List<Member> getMembers() {
    final List<dynamic>? raw = _box.read(keyMembers);
    if (raw == null) return [];
    return raw.map((e) => Member.fromMap(Map<String, dynamic>.from(e))).toList();
  }

  void saveMembers(List<Member> list) {
    _box.write(keyMembers, list.map((e) => e.toMap()).toList());
  }

  void addMember(Member member) {
    final list = getMembers();
    list.add(member);
    saveMembers(list);
  }

  // Savings CRUD
  List<SavingsRecord> getSavings() {
    final List<dynamic>? raw = _box.read(keySavings);
    if (raw == null) return [];
    return raw.map((e) => SavingsRecord.fromMap(Map<String, dynamic>.from(e))).toList();
  }

  void saveSavings(List<SavingsRecord> list) {
    _box.write(keySavings, list.map((e) => e.toMap()).toList());
  }

  void addSavings(SavingsRecord record) {
    final list = getSavings();
    list.add(record);
    saveSavings(list);
  }

  // Loans CRUD
  List<LoanRecord> getLoans() {
    final List<dynamic>? raw = _box.read(keyLoans);
    if (raw == null) return [];
    return raw.map((e) => LoanRecord.fromMap(Map<String, dynamic>.from(e))).toList();
  }

  void saveLoans(List<LoanRecord> list) {
    _box.write(keyLoans, list.map((e) => e.toMap()).toList());
  }

  void addLoan(LoanRecord record) {
    final list = getLoans();
    list.add(record);
    saveLoans(list);
  }

  void updateLoan(LoanRecord record) {
    final list = getLoans();
    final index = list.indexWhere((element) => element.id == record.id);
    if (index != -1) {
      list[index] = record;
      saveLoans(list);
    }
  }

  // Attendance CRUD
  List<AttendanceRecord> getAttendance() {
    final List<dynamic>? raw = _box.read(keyAttendance);
    if (raw == null) return [];
    return raw.map((e) => AttendanceRecord.fromMap(Map<String, dynamic>.from(e))).toList();
  }

  void saveAttendanceList(List<AttendanceRecord> list) {
    _box.write(keyAttendance, list.map((e) => e.toMap()).toList());
  }

  void saveOrUpdateAttendance(AttendanceRecord record) {
    final list = getAttendance();
    final index = list.indexWhere((element) => element.date == record.date);
    if (index != -1) {
      list[index] = record;
    } else {
      list.add(record);
    }
    saveAttendanceList(list);
  }

  // Reminders CRUD
  List<Reminder> getReminders() {
    final List<dynamic>? raw = _box.read(keyReminders);
    if (raw == null) return [];
    return raw.map((e) => Reminder.fromMap(Map<String, dynamic>.from(e))).toList();
  }

  void saveReminders(List<Reminder> list) {
    _box.write(keyReminders, list.map((e) => e.toMap()).toList());
  }

  void addReminder(Reminder reminder) {
    final list = getReminders();
    list.add(reminder);
    saveReminders(list);
  }

  // Seeder
  Future<void> _seedInitialData() async {
    // 1. Seed Members
    final members = [
      Member(id: '1', name: 'ബീന', phone: '98765 43210', joinDate: '12/01/2023', address: 'കൊല്ലം, കേരളം', group: 'CDS ഗ്രൂപ്പ്'),
      Member(id: '2', name: 'മഞ്ജുഷ', phone: '98765 43211', joinDate: '15/02/2023', address: 'കൊല്ലം, കേരളം', group: 'CDS ഗ്രൂപ്പ്'),
      Member(id: '3', name: 'മിനി', phone: '98765 43212', joinDate: '18/02/2023', address: 'കൊല്ലം, കേരളം', group: 'CDS ഗ്രൂപ്പ്'),
      Member(id: '4', name: 'രമ്യ', phone: '98765 43213', joinDate: '20/03/2023', address: 'കൊല്ലം, കേരളം', group: 'CDS ഗ്രൂപ്പ്'),
      Member(id: '5', name: 'ലത', phone: '98765 43214', joinDate: '22/04/2023', address: 'കൊല്ലം, കേരളം', group: 'CDS ഗ്രൂപ്പ്'),
      Member(id: '6', name: 'സ്വപ്ന', phone: '98765 43215', joinDate: '01/05/2023', address: 'കൊല്ലം, കേരളം', group: 'CDS ഗ്രൂപ്പ്'),
      Member(id: '7', name: 'ലക്ഷ്മി', phone: '98765 43216', joinDate: '10/01/2023', address: 'കൊല്ലം, കേരളം', group: 'CDS ഗ്രൂപ്പ്'),
      Member(id: '8', name: 'സൈനബ', phone: '98765 43217', joinDate: '12/01/2023', address: 'കൊല്ലം, കേരളം', group: 'CDS ഗ്രൂപ്പ്'),
      Member(id: '9', name: 'ബിന്ദു', phone: '98765 43218', joinDate: '15/01/2023', address: 'കൊല്ലം, കേരളം', group: 'CDS ഗ്രൂപ്പ്'),
    ];
    saveMembers(members);

    // 2. Seed Savings
    // Seed records matching total savings of 1,28,450
    // And today's savings list containing 500 for Beena, Manjusha, Mini, Ramya, Latha.
    final savings = [
      // Old savings history to make it sum up to 1,28,450
      SavingsRecord(id: 's_hist_1', memberId: '1', memberName: 'ബീന', amount: 15450, date: '10/04/2024', paymentMode: 'ക്യാഷ്', notes: 'മുൻ മാസത്തെ തുക'),
      SavingsRecord(id: 's_hist_2', memberId: '2', memberName: 'മഞ്ജുഷ', amount: 16000, date: '10/04/2024', paymentMode: 'ബാങ്ക്', notes: 'മുൻ മാസത്തെ തുക'),
      SavingsRecord(id: 's_hist_3', memberId: '3', memberName: 'മിനി', amount: 18000, date: '10/04/2024', paymentMode: 'UPI', notes: 'മുൻ മാസത്തെ തുക'),
      SavingsRecord(id: 's_hist_4', memberId: '4', memberName: 'രമ്യ', amount: 20000, date: '10/04/2024', paymentMode: 'ക്യാഷ്', notes: 'മുൻ മാസത്തെ തുക'),
      SavingsRecord(id: 's_hist_5', memberId: '5', memberName: 'ലത', amount: 15000, date: '10/04/2024', paymentMode: 'ബാങ്ക്', notes: 'മുൻ മാസത്തെ തുക'),
      SavingsRecord(id: 's_hist_6', memberId: '6', memberName: 'സ്വപ്ന', amount: 14000, date: '10/04/2024', paymentMode: 'UPI', notes: 'മുൻ മാസത്തെ തുക'),
      SavingsRecord(id: 's_hist_7', memberId: '7', memberName: 'ലക്ഷ്മി', amount: 10000, date: '10/04/2024', paymentMode: 'ക്യാഷ്', notes: 'മുൻ മാസത്തെ തുക'),
      SavingsRecord(id: 's_hist_8', memberId: '8', memberName: 'സൈനബ', amount: 9000, date: '10/04/2024', paymentMode: 'ബാങ്ക്', notes: 'മുൻ മാസത്തെ തുക'),
      SavingsRecord(id: 's_hist_9', memberId: '9', memberName: 'ബിന്ദു', amount: 8500, date: '10/04/2024', paymentMode: 'UPI', notes: 'മുൻ മാസത്തെ തുക'),

      // Today's/Recent savings (May 2024 Ledger)
      SavingsRecord(id: 's_1', memberId: '1', memberName: 'ബീന', amount: 500, date: '02/05/2024', paymentMode: 'ക്യാഷ്', notes: 'മേയ് മാസം'),
      SavingsRecord(id: 's_2', memberId: '2', memberName: 'മഞ്ജുഷ', amount: 500, date: '02/05/2024', paymentMode: 'ക്യാഷ്', notes: 'മേയ് മാസം'),
      SavingsRecord(id: 's_3', memberId: '3', memberName: 'മിനി', amount: 500, date: '02/05/2024', paymentMode: 'ബാങ്ക്', notes: 'മേയ് മാസം'),
      SavingsRecord(id: 's_4', memberId: '4', memberName: 'രമ്യ', amount: 500, date: '02/05/2024', paymentMode: 'UPI', notes: 'മേയ് മാസം'),
      SavingsRecord(id: 's_5', memberId: '5', memberName: 'ലത', amount: 500, date: '02/05/2024', paymentMode: 'ക്യാഷ്', notes: 'മേയ് മാസം'),
    ];
    saveSavings(savings);

    // 3. Seed Loans
    // Total Loans = 75,600, Remaining = 45,300
    final loans = [
      LoanRecord(
        id: 'l_1',
        memberId: '7',
        memberName: 'ലക്ഷ്മി',
        loanAmount: 20000,
        date: '02/05/2024',
        interestRate: 12.0,
        repaymentDate: '02/01/2025',
        notes: 'അടിയന്തിര ആവശ്യം',
        remainingAmount: 12000,
      ),
      LoanRecord(
        id: 'l_2',
        memberId: '8',
        memberName: 'സൈനബ',
        loanAmount: 15000,
        date: '02/05/2024',
        interestRate: 12.0,
        repaymentDate: '02/01/2025',
        notes: 'ചികിത്സാ ചിലവ്',
        remainingAmount: 8500,
      ),
      LoanRecord(
        id: 'l_3',
        memberId: '9',
        memberName: 'ബിന്ദു',
        loanAmount: 25000,
        date: '02/05/2024',
        interestRate: 12.0,
        repaymentDate: '02/01/2025',
        notes: 'വിദ്യാഭ്യാസം',
        remainingAmount: 18800,
      ),
      LoanRecord(
        id: 'l_4',
        memberId: '4',
        memberName: 'രമ്യ',
        loanAmount: 15600,
        date: '02/05/2024',
        interestRate: 12.0,
        repaymentDate: '02/01/2025',
        notes: 'കൃഷി ആവശ്യത്തിന്',
        remainingAmount: 6000,
      ),
    ];
    saveLoans(loans);

    // 4. Seed Attendance
    // Attendance on 02/05/2024: 12/15 members present
    final attStatus = {
      '1': true, // Beena
      '2': true, // Manjusha
      '3': true, // Mini
      '4': true, // Ramya
      '5': false, // Latha (Unchecked in screenshot)
      '6': true, // Swapna
      '7': true, // Lakshmi
      '8': true, // Sainaba
      '9': true, // Bindu
    };
    saveOrUpdateAttendance(AttendanceRecord(date: '02/05/2024', memberStatus: attStatus));

    // 5. Seed Reminders
    final reminders = [
      Reminder(
        id: 'r_1',
        title: 'ലോൺ തിരിച്ചടവ്',
        memberName: 'ലക്ഷ്മി',
        type: 'loanRepayment',
        amount: 2000.0,
        date: '10 May 2024',
        description: 'ലക്ഷ്മി - ₹2,000 തിരിച്ചടവ് തീയതി',
      ),
      Reminder(
        id: 'r_2',
        title: 'മീറ്റിംഗ്',
        memberName: 'CDS ഗ്രൂപ്പ്',
        type: 'meeting',
        amount: 0.0,
        date: '15 May 2024',
        description: 'മാസ മീറ്റിംഗ്',
      ),
      Reminder(
        id: 'r_3',
        title: 'ബാങ്ക് ഡെപ്പോസിറ്റ്',
        memberName: 'CDS ഗ്രൂപ്പ്',
        type: 'bankDeposit',
        amount: 0.0,
        date: '20 May 2024',
        description: 'പ്രതിവാര ബാങ്ക് ഡെപ്പോസിറ്റ്',
      ),
    ];
    saveReminders(reminders);
  }
}
