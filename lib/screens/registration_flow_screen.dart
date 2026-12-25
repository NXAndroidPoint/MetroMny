import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/registration_ui.dart';
import 'completion_screen.dart';

class RegistrationFlowScreen extends StatefulWidget {
  const RegistrationFlowScreen({super.key});
  @override
  State<RegistrationFlowScreen> createState() => _RegistrationFlowScreenState();
}

class _RegistrationFlowScreenState extends State<RegistrationFlowScreen> {
  int step = 0;
  String createdFor = 'Myself', tongue = 'Hindi', gender = 'Male', physical = 'Normal', marital = 'Divorced';
  String religion = 'Hindu', caste = 'Prefer not to say', dosh = 'No', education = "Bachelor's Degree";
  String employment = 'Business', occupation = 'Software Professional', income = '₹ 4 Lakhs to 5 Lakhs';
  String family = 'Middle class', food = 'Vegetarian', time = 'Not sure', country = 'India', stateName = 'Delhi', city = 'Delhi';
  final name = TextEditingController(), email = TextEditingController(), password = TextEditingController(), phone = TextEditingController(), about = TextEditingController();
  final Set<String> interests = {'Art/Handicraft', 'Film Songs', 'Adventure Sports', 'Punjabi'};
  final pages = ['Create Profile', 'Basic Details', 'Personal Details (1/5)', 'Religious Details (2/5)', 'Family & Location (3/5)', 'Professional Details (4/5)', 'Additional Details (5/5)', 'Review Details'];

  @override
  void dispose() { name.dispose(); email.dispose(); password.dispose(); phone.dispose(); about.dispose(); super.dispose(); }

  void next() {
    if (step < 7) setState(() => step++);
    else Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const CompletionScreen()));
  }
  void back() { if (step == 0) Navigator.pop(context); else setState(() => step--); }

  Widget heading(String t) => Padding(padding: const EdgeInsets.only(bottom: 17), child: Text(t, style: const TextStyle(fontSize: 21, fontWeight: FontWeight.w800, color: AppTheme.navy)));
  Widget gap([double h = 20]) => SizedBox(height: h);
  Widget select(String label, String value, List<String> opts, ValueChanged<String> onChange) => SelectBox(label: label, value: value, options: opts, onChanged: onChange);
  Widget section(String title, List<String> opts, String value, ValueChanged<String> onChange) => Column(crossAxisAlignment: CrossAxisAlignment.start, children: [heading(title), ChoiceChips(items: opts, selected: value, onSelected: onChange), gap(25)]);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(leading: IconButton(icon: const Icon(Icons.arrow_back), onPressed: back), title: Text(pages[step], style: const TextStyle(fontWeight: FontWeight.w700, color: AppTheme.navy))),
      body: SafeArea(child: Column(children: [
        if (step >= 2 && step <= 6) LinearProgressIndicator(value: (step - 1) / 6, minHeight: 4, color: AppTheme.purple, backgroundColor: AppTheme.pale),
        Expanded(child: SingleChildScrollView(padding: const EdgeInsets.fromLTRB(22, 25, 22, 22), child: _body())),
        Container(padding: const EdgeInsets.fromLTRB(22, 12, 22, 18), decoration: const BoxDecoration(color: Colors.white, boxShadow: [BoxShadow(color: Color(0x11000000), blurRadius: 8, offset: Offset(0,-2))]), child: Column(children: [
          PrimaryButton(text: step == 6 ? 'Submit' : step == 7 ? 'Continue' : 'Next', onPressed: next),
          if (step >= 2 && step <= 6) const Padding(padding: EdgeInsets.only(top: 13), child: Text('Need help? Call 8144-77-88-66', style: TextStyle(color: AppTheme.muted))),
        ])),
      ])),
    );
  }

  Widget _body() {
    switch (step) {
      case 0:
        return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const SizedBox(height: 15),
          Center(child: Image.asset('assets/logo.png', height: 90, fit: BoxFit.contain)),
          gap(15),
          const Center(child: Text(AppTheme.tagline, style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: AppTheme.purple, fontStyle: FontStyle.italic))),
          gap(10),
          Center(child: Text('Welcome to ${AppTheme.appName}!', style: const TextStyle(fontSize: 21, fontWeight: FontWeight.w800, color: AppTheme.navy))),
          gap(25), heading('I am creating this profile for'),
          ChoiceChips(items: const ['Myself','Son','Daughter','Brother','Sister','Friend','Relative'], selected: createdFor, onSelected: (v) => setState(() => createdFor = v)),
          gap(35), heading('Mother tongue'),
          select('Your mother tongue', tongue, ['Hindi','English','Punjabi','Bengali','Gujarati','Marathi','Tamil','Telugu'], (v) => setState(() => tongue = v)),
          gap(30),
        ]);
      case 1:
        return Column(children: [
          FormFieldBox(label: 'Name', controller: name), gap(),
          FormFieldBox(label: 'Email', controller: email, keyboardType: TextInputType.emailAddress), gap(),
          FormFieldBox(label: 'Create password', controller: password, obscure: true), gap(8),
          const Text('Your password must be within 8-20 characters', style: TextStyle(color: AppTheme.muted)), gap(25),
          FormFieldBox(label: '+91  Mobile number', controller: phone, keyboardType: TextInputType.phone),
          const Padding(padding: EdgeInsets.only(top: 10), child: Text('OTP will be sent to this number', style: TextStyle(color: AppTheme.muted))),
          gap(25), const Text('By registering, I agree to the Terms & Conditions and Privacy Policy.', textAlign: TextAlign.center, style: TextStyle(color: AppTheme.muted)),
        ]);
      case 2:
        return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          section('Gender', ['Male','Female'], gender, (v) => setState(() => gender = v)),
          heading('Date of birth'),
          Row(children: [
            Expanded(child: select('Day', '17', List.generate(31, (i) => '${i+1}'), (_) {})),
            const SizedBox(width: 8), Expanded(child: select('Month', 'Nov', const ['Jan','Feb','Mar','Apr','May','Jun','Jul','Aug','Sep','Oct','Nov','Dec'], (_) {})),
            const SizedBox(width: 8), Expanded(child: select('Year', '1998', List.generate(60, (i) => '${2008-i}'), (_) {})),
          ]),
          gap(10), const Text('You are 28 years old', style: TextStyle(color: AppTheme.muted)),
          gap(25), select('Your height', '5 ft 2 in (157 cm)', ['4 ft 8 in','5 ft 0 in','5 ft 2 in (157 cm)','5 ft 5 in','5 ft 8 in','6 ft 0 in'], (_) {}),
          gap(25), section('Your physical status', ['Normal','Physically challenged'], physical, (v) => setState(() => physical = v)),
          section('Your marital status', ['Never married','Widower','Awaiting divorce','Divorced'], marital, (v) => setState(() => marital = v)),
        ]);
      case 3:
        return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          heading('Religion'), select('Religion', religion, ['Hindu','Muslim','Christian','Sikh','Jain','Buddhist','Other'], (v) => setState(() => religion = v)),
          gap(30), select('Caste', caste, ['Prefer not to say','Brahmin','Kshatriya','Vaishya','Mehra','Jat','Rajput','Other'], (v) => setState(() => caste = v)),
          gap(40), heading('Do you have any dosh? (Optional)'),
          ChoiceChips(items: const ['No','Yes',"Don't know"], selected: dosh, onSelected: (v) => setState(() => dosh = v)),
        ]);
      case 4:
        return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          heading('Family & Location Details'),
          select('Country', country, ['India','Canada','United States','United Kingdom','Australia'], (v) => setState(() => country = v)),
          gap(), select('State', stateName, ['Delhi','Uttar Pradesh','Haryana','Maharashtra','Rajasthan','Punjab'], (v) => setState(() => stateName = v)),
          gap(), select('City', city, ['Delhi','Noida','Gurugram','Lucknow','Jaipur','Mumbai'], (v) => setState(() => city = v)),
          gap(28), heading('Family status'),
          ChoiceChips(items: const ['Middle class','Upper middle class','Rich / Affluent (Elite)'], selected: family, onSelected: (v) => setState(() => family = v)),
        ]);
      case 5:
        return Column(children: [
          select('Your education details', education, ["Bachelor's Degree","Master's Degree","Diploma","Doctorate","Other"], (v) => setState(() => education = v)), gap(),
          const FormFieldBox(label: 'Education details (Optional)', hint: 'Enter details'), gap(),
          select('Your employment type', employment, ['Business','Private sector','Government','Self-employed','Not working'], (v) => setState(() => employment = v)), gap(),
          select('Your occupation', occupation, ['Software Professional','Business Owner','Teacher','Doctor','Engineer','Other'], (v) => setState(() => occupation = v)), gap(28),
          heading('Annual Income'), select('Your annual income currency', 'INR - India', ['INR - India','CAD - Canada','USD - USA','GBP - UK'], (_) {}), gap(),
          select('Your annual income', income, ['Below ₹ 2 Lakhs','₹ 2 Lakhs to 3 Lakhs','₹ 4 Lakhs to 5 Lakhs','₹ 5 Lakhs to 7 Lakhs','₹ 7 Lakhs to 10 Lakhs','Above ₹ 10 Lakhs'], (v) => setState(() => income = v)),
        ]);
      case 6:
        return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          heading('Select family status'),
          ChoiceChips(items: const ['Middle class','Upper middle class','Rich / Affluent (Elite)'], selected: family, onSelected: (v) => setState(() => family = v)),
          gap(35), heading('A few words about myself'),
          TextField(controller: about, maxLines: 5, decoration: InputDecoration(hintText: 'Write at least 50 characters about yourself', border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)), focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: const BorderSide(color: AppTheme.purple, width: 1.8)))),
          gap(8), const Text('Minimum 50 characters', style: TextStyle(color: AppTheme.muted)),
        ]);
      default:
        return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const Icon(Icons.check_circle_outline, color: AppTheme.purple, size: 35),
          heading('Review Details'),
          const Text('Please review your details before proceeding.'),
          gap(25),
          ...['Name: ${name.text}','Email: ${email.text}','Profile for: $createdFor','Gender: $gender','Marital status: $marital','Religion: $religion','Location: $city, $stateName','Education: $education','Occupation: $occupation'].map((e) => Container(width: double.infinity, margin: const EdgeInsets.only(bottom: 10), padding: const EdgeInsets.all(16), decoration: BoxDecoration(border: Border.all(color: AppTheme.line), borderRadius: BorderRadius.circular(13)), child: Text(e, style: const TextStyle(fontWeight: FontWeight.w600, color: AppTheme.ink)))),
        ]);
    }
  }
}
