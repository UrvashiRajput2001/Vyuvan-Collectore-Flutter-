// ignore_for_file: prefer_interpolation_to_compose_strings

class AppUrl {
   static var baseUrl = 'http://192.168.1.19:3000/api/'; // local URL
   // static var baseUrl = 'http://13.233.152.150:3000/'; // live URL

  static var loginEndPint = baseUrl + 'auth/agent/login';
  static var basicDetails = baseUrl+ 'register/basicDetails/';

  static var allLoanListingApi = baseUrl + 'agents/loansByAgentCode';






}