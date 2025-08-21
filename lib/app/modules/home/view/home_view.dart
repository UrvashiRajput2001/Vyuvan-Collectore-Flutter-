import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:vyuvan_collector/app/components/card_design.dart';
import 'package:vyuvan_collector/app/modules/home/viewmodel/home_view_model.dart';

import '../../../components/utills/networkavailability.dart';
import '../../../components/utills/sign_model.dart';
import '../../../components/utills/user_view_model.dart';
import '../../../components/values/colors.dart';
import '../../auth/login/view/login_view.dart';
import '../../design/card_design.dart';




// Main HomeView
class HomeView extends StatefulWidget {
  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  bool _isUserLoading = false;
  bool _isKycLoading = false;
  bool _isCardLoading = false;


  bool get _isLoading => _isUserLoading || _isKycLoading;

  String kycStatus = "Not Verified";
  Color kyccolor = Colors.red;
  int _selectedCardIndex = -1;
  final privacyPolicyUrl = "https://vyuvan.org/privacy-policy.html";

  List<String> titles = [
    "Personal Loan",
    "Group Loan",

  ];

  List<String> icons = [
    "assets/images/personal_loan.png",
    "assets/images/business_image.png",
  ];

  final backgrounds = [
    "assets/images/bg_img_2.png",
    "assets/images/bg_img_1.png",
  ];

  List<String> subtitles = [
    'Get instant personal loans for medical, travel, or urgent cash needs with easy EMIs.',
    'Grow your business with hassle-free loans for working capital or equipment purchase needs.',
  ];




  Future<bool> _onBackPressed() async {
    return await showDialog(
      context: context,
      builder: (context) => Dialog(
        backgroundColor: Colors.transparent,
        insetPadding: EdgeInsets.all(20),
        child: Container(
          padding: EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: cardColor,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.3),
                blurRadius: 10,
                spreadRadius: 2,
              )
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Header with icon
              Container(
                padding: EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: themeColor1,
                  shape: BoxShape.circle,
                ),
                child: Icon(Icons.exit_to_app, color: greencolor, size: 30),
              ),
              SizedBox(height: 20),

              // Title
              Text('Exit App',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                  letterSpacing: 0.5,
                ),
              ),
              SizedBox(height: 12),

              // Content
              Text('Are you sure you want to exit?',
                style: TextStyle(
                  color: circleColor,
                  fontSize: 16,
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 25),

              // Buttons row
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Expanded(
                    child: Container(
                      margin: EdgeInsets.only(right: 10),
                      height: 45,
                      child: OutlinedButton(
                        style: OutlinedButton.styleFrom(
                          foregroundColor: greencolor,
                          side: BorderSide(color: greencolor),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          backgroundColor: themeColor1.withOpacity(0.5),
                        ),
                        onPressed: () => Navigator.of(context).pop(false),
                        child: Text('CANCEL',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            letterSpacing: 1,
                          ),
                        ),
                      ),
                    ),
                  ),

                  // Exit button
                  Expanded(
                    child: Container(
                      margin: EdgeInsets.only(left: 10),
                      height: 45,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          foregroundColor: Colors.white,
                          backgroundColor: Colors.green,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          elevation: 3,
                        ),
                        onPressed: () => Navigator.of(context).pop(true),
                        child: Text('EXIT',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            letterSpacing: 1,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    ) ?? false;
  }

  void _launchPrivacyPolicyUrl() async {
    final Uri url = Uri.parse(privacyPolicyUrl);
    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      throw 'Could not launch $privacyPolicyUrl';
    }
  }
  @override
  void initState() {
    super.initState();
    allLoanApi();

  }

  Future<void> allLoanApi()async {
    final authViewModel = Provider.of<HomeViewModel>(context, listen: false);

    final userData = await UserViewModel().getUser();
    final headers = {
      "token": userData.token.toString(),
    };

    setState(() => _isUserLoading = true);

    await authViewModel.allLoanApi(headers, context);

    setState(() => _isUserLoading = false);

  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return NoInternetWidget(
      child: WillPopScope(
        onWillPop: _onBackPressed,
        child: SafeArea(
          child: Scaffold(
            key: _scaffoldKey,
            drawer: _buildNavigationDrawer(context),
            body: Stack(
              children: [
                Container(
                  width: double.infinity,
                  height: double.infinity,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [themeColor1, themeColor2],
                    ),
                  ),
                  child: Consumer<HomeViewModel>(
                      builder:  (context,viewModel,child){
                        return SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        headBuild(),
                        _textBuild(),
                        _agentDetailsBuild(viewModel.loanResponse?.item.agentName.toString(),viewModel.loanResponse?.item.agentCode.toString()),
                        _todayCollection(viewModel.loanResponse?.item.totalTodayCollection.toString()),
                        SizedBox(height: 5),
                        _customerCard(viewModel?.loanResponse?.item?.totalUsers.toString(),viewModel?.loanResponse?.item?.todayVisits.toString()),
                        Padding(
                          padding: const EdgeInsets.fromLTRB(20, 10, 20, 10),
                          child: const Text(
                            "Loan Categories",
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w500,
                              fontSize: 20,
                            ),
                          ),
                        ),
                        SizedBox(
                          height: 200,
                          child: Stack(
                            clipBehavior: Clip.none,
                            children: List.generate(titles.length, (index) {
                              double topPosition = 55.0 * index;

                              return AnimatedPositioned(
                                duration: const Duration(milliseconds: 300),
                                curve: Curves.easeInOut,
                                top: topPosition,
                                left: 0,
                                right: 0,
                                child: LoanCategoryCard(
                                  title: titles[index],
                                  subtitle: subtitles[index],
                                  iconAsset: icons[index],
                                  backgroundImageAsset: backgrounds[index],
                                  isSelected: false,
                                  onCardTap: () {
                                    setState(() {
                                      // Move tapped card to last
                                      final tappedTitle = titles.removeAt(
                                          index);
                                      final tappedIcon = icons.removeAt(index);
                                      final tappedSubtitle = subtitles.removeAt(
                                          index);

                                      titles.add(tappedTitle);
                                      icons.add(tappedIcon);
                                      subtitles.add(tappedSubtitle);
                                    });
                                  },
                                  onApply: () async {
                                    setState(() {
                                      _isCardLoading = true;
                                    });
                                    await Future.delayed(
                                        const Duration(milliseconds: 400));
                                    setState(() {
                                      _isCardLoading = false;
                                    });
                                  },
                                ),
                              );
                            }),
                          ),
                        ),
                        SizedBox(height: 5),
                        Padding(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 20.0, vertical: 10.0),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                "All Loan EMI's",
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w500,
                                  color: Colors.white,
                                ),
                              ),
                              GestureDetector(
                                onTap: () {
                                  // TODO: Navigate to EMI list screen
                                  Fluttertoast.showToast(
                                      msg: "See All tapped!");
                                },
                                child: Text(
                                  'See All',
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w500,
                                    color: greencolor,
                                    decoration: TextDecoration.underline,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        ListView.builder(
                          itemCount: viewModel.loanResponse?.item.loansData.length ?? 0,
                          physics: NeverScrollableScrollPhysics(),
                          shrinkWrap: true,
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                          itemBuilder: (context, index) {
                            final loan = viewModel.loanResponse?.item.loansData[index];
                            return Padding(
                              padding: const EdgeInsets.only(bottom: 16),
                              child: LoanEmiCard(
                                name: loan?.userName ?? '',
                                loanId: loan?.loanNumber.toString() ?? '',
                                amount: '₹${loan?.loanAmount ?? 0}',
                                startDate: loan?.emiStartDate ?? '',
                                duration: loan?.emiStartDate ?? '',
                                frequency: loan?.frequency ?? '',
                              ),
                            );
                          },
                        ),



                      ],
                    ),
                  );})
                ),
                if (_isLoading || _isCardLoading)
                  Positioned.fill(
                    child: Container(
                      color: Colors.black.withOpacity(0.4),
                      child: Center(
                        child: CircularProgressIndicator(color: Colors.brown),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget headBuild() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(15, 15, 20, 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          GestureDetector(
            onTap: () => _scaffoldKey.currentState?.openDrawer(),
            child: Image.asset(
              "assets/icons/menu_icon.png",
              height: 25,
            ),
          ),
          Image.asset(
            "assets/images/vyuvan_logo.png",
            height: 25,
          ),
          const Icon(Icons.notifications, color: Colors.white, size: 25),
        ],
      ),
    );
  }

  Widget _textBuild() {
    return Padding(
      padding: const EdgeInsets.all(8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Be The ',
            style: TextStyle(
              fontSize: 50, // slightly smaller
              height: 1.1, // reduce line height
              fontWeight: FontWeight.w500,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 4), // small gap
          Row(
            children: [
              const Text(
                'Field',
                style: TextStyle(
                  fontSize: 48,
                  height: 1.1,
                  fontWeight: FontWeight.w500,
                  color: Colors.white,
                ),
              ),
              Text(
                ' Hero',
                style: TextStyle(
                  fontSize: 50,
                  height: 1.1,
                  fontWeight: FontWeight.w500,
                  color: greencolor,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          const Text(
            'Collect. Track. Report. Repeat.',
            style: TextStyle(
              fontSize: 16,
              height: 1.2,
              color: Colors.white70,
            ),
          ),
        ],
      ),
    );
  }

  Widget _agentDetailsBuild(String? agentName,String? agentId){
    return  Padding(
      padding: const EdgeInsets.all(8.0),
      child: Card(
        color: cardColor,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Agent Details",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 10),
              Divider(height: 0.5,color: Colors.white,),
              const SizedBox(height: 10),

              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("Name:",
                    textAlign: TextAlign.left,
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w500,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(width: 10),
                   Text(agentName ?? "",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w500,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("Agent ID:",
                    textAlign: TextAlign.left,
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w500,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Text(agentId ?? "",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w500,
                      color: Colors.white,
                    ),
                  ),
                ],
              )
            ],
          ),
        ),
      ),
    );

  }

  Widget _todayCollection(String? todayCollection) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8.0), // Horizontal padding only
      child: SizedBox(
        width: double.infinity, // Makes the Card take full width
        child: Card(
          color: cardColor,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
          child: Padding(
            padding: const EdgeInsets.all(16.0), // Add some inner padding
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  "Today Collection",
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  "₹${todayCollection}" ?? "",
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _customerCard(String? allCustomers, String? visit) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12.0),
      child: Row(
        children: [
          Expanded(
            child: Card(
              color: cardColor,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 16.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "All Customer",
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: Colors.white,
                      ),
                    ),
                    SizedBox(height: 6),
                    Text(
                      allCustomers ?? "",
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          SizedBox(width: 8), // Adjust spacing between the two cards
          Expanded(
            child: Card(
              color: cardColor,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 16.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Visit",
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: Colors.white,
                      ),
                    ),
                    SizedBox(height: 6),
                    Text(
                      visit ?? "",
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNavigationDrawer(BuildContext context) {
    return Drawer(
      backgroundColor: cardColor,
      child: Column(
        children: [
          const SizedBox(height: 30),
          Row(
            children: [
              const SizedBox(width: 10),
               ClipOval(
                child: Container(
                  color: Colors.grey,
                  child: Center(
                    child: Icon(
                      Icons.person,
                      color: Colors.white, // grey icon
                      size: 40,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children:  [
                  Text( 'User Name',
                      style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w900,
                          fontSize: 22)),
                  Text('Active status',
                      style: TextStyle(
                          color: Colors.white70,
                          fontWeight: FontWeight.w300,
                          fontSize: 14)),
                ],
              )
            ],
          ),
          const SizedBox(height: 30),


    Flexible(
    child: ListView(
    padding: const EdgeInsets.only(bottom: 24),
    children: [
    GestureDetector(
      onTap: () {

      },
      child: _buildDrawerItem('assets/icons/recent_loan_icon.png', 'Collection History'),
    ),
    _buildDrawerItem('assets/icons/faq_icon.png', 'FaQ'),
    _buildDrawerItem('assets/icons/ticket_icon.png', 'Support/Ticket'),
    GestureDetector(onTap :(){
      _launchPrivacyPolicyUrl();


    } ,child: _buildDrawerItem('assets/icons/about_icon.png', 'About VYUVAN')),
    GestureDetector(child: _buildDrawerItem('assets/icons/caches_icon.png', 'Cache Clear'),onTap: () {


    }),
    const SizedBox(height: 30),

    // ✅ Logout inside ListView
    GestureDetector(
    onTap: () {
    Provider.of<UserViewModel>(context, listen: false).remove();
    Navigator.of(context).pushAndRemoveUntil(
    MaterialPageRoute(builder: (_) => LoginView()),
    (route) => false,
    );
    Fluttertoast.showToast(
    msg: "Logout Successfully",
    toastLength: Toast.LENGTH_SHORT,
    gravity: ToastGravity.BOTTOM,
    backgroundColor: Colors.black87,
    textColor: Colors.white,
    );
    },
    child: Padding(
    padding: const EdgeInsets.symmetric(horizontal: 40),

    child:  Row(
      children: [
        const SizedBox(height: 40),

        Text(
        'Logout',
        style: TextStyle(
        color: Colors.white,
        fontWeight: FontWeight.w900,
        fontSize: 24,
        ),
        ),
      ],
    ),

    ),
    ),

      ]
    ),
    )
        ],
      ),
    );
  }

  Widget _buildDrawerItem(String icon, String title) {
    return Container(
      child: Column(
        children: [
          SizedBox(height: 20,),
          Row(
            children: [
              SizedBox(width: 40,),
              Image.asset(icon,height: 24,width: 24,),
              SizedBox(width: 10,),
              Center(child: Text(title, style: const TextStyle(color: Colors.white,fontSize: 16,fontWeight: FontWeight.bold  ),)),
            ],
          ),
        ],
      ),
    );
  }

}

