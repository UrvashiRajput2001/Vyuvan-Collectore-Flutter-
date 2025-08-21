class LoanResponse {
  final bool status;
  final int subCode;
  final String message;
  final String error;
  final LoanItem item;

  LoanResponse({
    required this.status,
    required this.subCode,
    required this.message,
    required this.error,
    required this.item,
  });

  factory LoanResponse.fromJson(Map<String, dynamic> json) {
    return LoanResponse(
      status: json['status'],
      subCode: json['subCode'],
      message: json['message'],
      error: json['error'],
      item: LoanItem.fromJson(json['item']),
    );
  }
}

class LoanItem {
  final List<LoanData> loansData;
  final int totalTodayCollection;
  final int totalUsers;
  final int todayVisits;
  final String agentName;
  final String agentCode;

  LoanItem({
    required this.loansData,
    required this.totalTodayCollection,
    required this.totalUsers,
    required this.todayVisits,
    required this.agentName,
    required this.agentCode
  });

  factory LoanItem.fromJson(Map<String, dynamic> json) {
    return LoanItem(
      loansData: List<LoanData>.from(
        json['loansData'].map((x) => LoanData.fromJson(x)),
      ),
      totalTodayCollection: json['totalTodayCollection'],
      totalUsers: json['totalUsers'],
      todayVisits: json['todayVisits'],
        agentName : json['agentName'],
        agentCode : json['agentCode']

    );
  }
}

class LoanData {
  final String id;
  final int loanAmount;
  final String userName;
  final String status;
  final String emiStartDate;
  final int emi;
  final int loanNumber;
  final String applyDate;
  final String frequency;

  LoanData({
    required this.id,
    required this.loanAmount,
    required this.userName,
    required this.status,
    required this.emiStartDate,
    required this.emi,
    required this.loanNumber,
    required this.applyDate,
    required this.frequency
  });

  factory LoanData.fromJson(Map<String, dynamic> json) {
    return LoanData(
      id: json['_id'],
      loanAmount: json['loanAmount'],
      userName: json['userName'],
      status: json['status'],
      emiStartDate: json['emiStartDate'],
      emi: json['emi'],
      loanNumber: json['loanNumber'],
      applyDate: json['applyDate'],
      frequency:  json['frequency']
    );
  }
}
