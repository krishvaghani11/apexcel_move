import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../utils/app_colors.dart';

class TruckerRegisterScreen extends StatefulWidget {
  const TruckerRegisterScreen({super.key, required String role});

  @override
  State<TruckerRegisterScreen> createState() => _TruckerRegisterScreenState();
}

class _TruckerRegisterScreenState extends State<TruckerRegisterScreen> {
  // -------- Controllers --------
  final TextEditingController fullNameController = TextEditingController();
  final TextEditingController companyNameController = TextEditingController();

  final TextEditingController designationController =
  TextEditingController(text: "Manager");

  final TextEditingController mobileController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  // Address
  final TextEditingController buildingController = TextEditingController();
  final TextEditingController areaController = TextEditingController();
  final TextEditingController landmarkController = TextEditingController();
  final TextEditingController cityController = TextEditingController();
  final TextEditingController stateController = TextEditingController();
  final TextEditingController countryController =
  TextEditingController(text: "India");
  final TextEditingController pinController = TextEditingController();

  // Identity
  final TextEditingController gstController = TextEditingController();
  final TextEditingController panController = TextEditingController();
  final TextEditingController aadhaarController = TextEditingController();

  // Bank Details
  final TextEditingController bankAccountController = TextEditingController();
  final TextEditingController confirmBankAccountController =
  TextEditingController();
  final TextEditingController ifscController = TextEditingController();
  final TextEditingController bankNameController = TextEditingController();
  final TextEditingController accountHolderController = TextEditingController();

  // Terms Checkbox
  bool acceptPolicies = false;

  // Role Options
  final List<String> roleOptions = [
    "Founder",
    "CEO",
    "Manager",
    "Admin",
    "Technical Support",
    "Consignor",
    "Consignee",
  ];

  // Email Validation
  bool _isValidEmail(String email) {
    return RegExp(r"^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$")
        .hasMatch(email.trim());
  }

  // Auto Capitalize Account Holder Name
  void _autoCapitalizeAccountHolder(String value) {
    String capitalized = value.toUpperCase();
    if (accountHolderController.text != capitalized) {
      accountHolderController.value = accountHolderController.value.copyWith(
        text: capitalized,
        selection: TextSelection.collapsed(offset: capitalized.length),
      );
    }
  }

  // --- UI: Small Designation Picker (Bottom Sheet) ---
  void _openDesignationPicker() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return Container(
          padding: const EdgeInsets.all(16),
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Text(
                    "Select Designation",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                      color: AppColors.darkBlue,
                    ),
                  ),
                  const Spacer(),
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.close),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              const Text(
                "Choose one option",
                style: TextStyle(fontSize: 12, color: Colors.grey),
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: roleOptions.map((role) {
                  final bool isSelected = designationController.text == role;
                  return ChoiceChip(
                    label: Text(role),
                    selected: isSelected,
                    onSelected: (_) {
                      setState(() {
                        designationController.text = role;
                      });
                      Navigator.pop(context);
                    },
                  );
                }).toList(),
              ),
              const SizedBox(height: 14),
            ],
          ),
        );
      },
    );
  }

  // ---------- Mandatory Validation ----------
  bool _isAnyMandatoryFieldEmpty() {
    final mandatoryControllers = [
      fullNameController,
      companyNameController,
      designationController,
      mobileController,
      emailController,
      passwordController,
      buildingController,
      areaController,
      cityController,
      stateController,
      pinController,
      panController,
      aadhaarController,
      bankAccountController,
      confirmBankAccountController,
      ifscController,
      bankNameController,
      accountHolderController,
    ];

    for (var c in mandatoryControllers) {
      if (c.text.trim().isEmpty) return true;
    }

    if (!_isValidEmail(emailController.text.trim())) return true;
    if (mobileController.text.trim().length != 10) return true;
    if (passwordController.text.trim().length != 6) return true;
    if (pinController.text.trim().length != 6) return true;
    if (aadhaarController.text.trim().length != 12) return true;

    if (bankAccountController.text.trim() !=
        confirmBankAccountController.text.trim()) return true;

    if (!acceptPolicies) return true;

    return false;
  }

  void _submitForm() {
    if (_isAnyMandatoryFieldEmpty()) {
      _showMsg("You have to fill all *mandatory fields");
      return;
    }

    _showMsg("Registration Submitted Successfully ✅");
  }

  void _showMsg(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(msg)),
    );
  }

  // ---------- UI Widgets ----------
  Widget _sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(top: 18, bottom: 10),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w800,
          color: AppColors.darkBlue,
        ),
      ),
    );
  }

  // Mandatory label with red star
  Widget _labelWithStar(String label, {bool isMandatory = true}) {
    return RichText(
      text: TextSpan(
        text: label,
        style: const TextStyle(
          color: Colors.black87,
          fontSize: 14,
          fontWeight: FontWeight.w600,
        ),
        children: [
          if (isMandatory)
            const TextSpan(
              text: " *",
              style: TextStyle(
                color: Colors.red,
                fontWeight: FontWeight.bold,
              ),
            ),
        ],
      ),
    );
  }

  Widget _inputField({
    required String label,
    required TextEditingController controller,
    bool isMandatory = false,
    TextInputType keyboardType = TextInputType.text,
    List<TextInputFormatter>? inputFormatters,
    bool obscureText = false,
    String? hintText,
    void Function(String)? onChanged,
    bool readOnly = false,
    VoidCallback? onTap,
    Widget? suffixIcon,
    Widget? prefixWidget,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: TextField(
        controller: controller,
        keyboardType: keyboardType,
        obscureText: obscureText,
        inputFormatters: inputFormatters,
        onChanged: onChanged,
        readOnly: readOnly,
        onTap: onTap,
        decoration: InputDecoration(
          label: _labelWithStar(label, isMandatory: isMandatory),
          hintText: hintText,
          suffixIcon: suffixIcon,
          prefixIcon: prefixWidget,
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
    );
  }

  // ✅ NEW SMALL UPLOAD BOX
  Widget _uploadBox({
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        margin: const EdgeInsets.only(bottom: 10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey.shade300),
        ),
        child: Row(
          children: [
            Container(
              height: 34,
              width: 34,
              decoration: BoxDecoration(
                color: AppColors.turquoise.withOpacity(0.12),
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(
                Icons.upload_file,
                size: 18,
                color: AppColors.darkBlue,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      color: Colors.black87,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      fontSize: 11,
                      color: Colors.grey,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            const Icon(Icons.arrow_forward_ios, size: 14, color: Colors.grey),
          ],
        ),
      ),
    );
  }

  Widget _mobilePrefix() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: const [
          Text("🇮🇳", style: TextStyle(fontSize: 18)),
          SizedBox(width: 6),
          Text(
            "+91",
            style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700),
          ),
          SizedBox(width: 8),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.darkBlue,
        foregroundColor: Colors.white,
        title: const Text("Trucker Registration"),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _sectionTitle("1) Personal & Company Details"),

            _inputField(
              label: "Full Name",
              controller: fullNameController,
              isMandatory: true,
            ),
            _inputField(
              label: "Company Name",
              controller: companyNameController,
              isMandatory: true,
            ),

            _inputField(
              label: "Designation",
              controller: designationController,
              isMandatory: true,
              hintText: "Select designation",
              suffixIcon: const Icon(Icons.keyboard_arrow_down_rounded),
              readOnly: true,
              onTap: _openDesignationPicker,
            ),

            _inputField(
              label: "Mobile Number",
              controller: mobileController,
              isMandatory: true,
              keyboardType: TextInputType.number,
              prefixWidget: _mobilePrefix(),
              inputFormatters: [
                FilteringTextInputFormatter.digitsOnly,
                LengthLimitingTextInputFormatter(10),
              ],
            ),

            _inputField(
              label: "Email ID",
              controller: emailController,
              isMandatory: true,
              keyboardType: TextInputType.emailAddress,
            ),

            _inputField(
              label: "Password (6-digit numeric)",
              controller: passwordController,
              isMandatory: true,
              keyboardType: TextInputType.number,
              obscureText: true,
              inputFormatters: [
                FilteringTextInputFormatter.digitsOnly,
                LengthLimitingTextInputFormatter(6),
              ],
            ),

            _sectionTitle("2) Address Details"),

            _inputField(
              label: "Building / Apartment Number",
              controller: buildingController,
              isMandatory: true,
            ),
            _inputField(
              label: "Area Name",
              controller: areaController,
              isMandatory: true,
            ),
            _inputField(
              label: "Landmark",
              controller: landmarkController,
              isMandatory: false,
            ),
            _inputField(
              label: "City",
              controller: cityController,
              isMandatory: true,
            ),
            _inputField(
              label: "State",
              controller: stateController,
              isMandatory: true,
            ),
            _inputField(
              label: "Country ",
              controller: countryController,
              isMandatory: false,
              readOnly: true,
            ),
            _inputField(
              label: "PIN Code",
              controller: pinController,
              isMandatory: true,
              keyboardType: TextInputType.number,
              inputFormatters: [
                FilteringTextInputFormatter.digitsOnly,
                LengthLimitingTextInputFormatter(6),
              ],
            ),

            _sectionTitle("3) Identity & Compliance"),

            _inputField(
              label: "GST Number",
              controller: gstController,
              isMandatory: false,
              hintText: "Optional",
            ),

            _uploadBox(
              title: "Upload GST Certificate",
              subtitle: "PNG / JPG / PDF",
              onTap: () => _showMsg("GST Certificate Upload Clicked"),
            ),

            _inputField(
              label: "PAN Card Number",
              controller: panController,
              isMandatory: true,
              hintText: "Example: ABCDE1234F",
            ),

            _uploadBox(
              title: "Upload PAN Card Front Image",
              subtitle: "PNG / JPG / PDF",
              onTap: () => _showMsg("PAN Upload Clicked"),
            ),

            _inputField(
              label: "Aadhaar Card Number",
              controller: aadhaarController,
              isMandatory: true,
              keyboardType: TextInputType.number,
              inputFormatters: [
                FilteringTextInputFormatter.digitsOnly,
                LengthLimitingTextInputFormatter(12),
              ],
            ),

            _uploadBox(
              title: "Upload Aadhaar Front Image",
              subtitle: "PNG / JPG / PDF",
              onTap: () => _showMsg("Aadhaar Front Upload Clicked"),
            ),

            _uploadBox(
              title: "Upload Aadhaar Back Image",
              subtitle: "PNG / JPG / PDF",
              onTap: () => _showMsg("Aadhaar Back Upload Clicked"),
            ),

            _sectionTitle("4) Bank Details"),

            _inputField(
              label: "Bank Account Number",
              controller: bankAccountController,
              isMandatory: true,
              keyboardType: TextInputType.number,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            ),

            _inputField(
              label: "Confirm Bank Account Number",
              controller: confirmBankAccountController,
              isMandatory: true,
              keyboardType: TextInputType.number,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            ),

            _inputField(
              label: "IFSC Code",
              controller: ifscController,
              isMandatory: true,
              hintText: "Example: HDFC0001234",
              inputFormatters: [
                FilteringTextInputFormatter.allow(RegExp(r"[A-Za-z0-9]")),
                LengthLimitingTextInputFormatter(11),
              ],
            ),

            _inputField(
              label: "Bank Name",
              controller: bankNameController,
              isMandatory: true,
            ),

            _inputField(
              label: "Account Holder Name",
              controller: accountHolderController,
              isMandatory: true,
              onChanged: _autoCapitalizeAccountHolder,
            ),

            _sectionTitle("5) Confirmation"),

            CheckboxListTile(
              value: acceptPolicies,
              activeColor: AppColors.darkBlue,
              title: RichText(
                text: const TextSpan(
                  text:
                  "I accept Terms & Conditions, Privacy Policy and Refund Policy",
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Colors.black87,
                  ),
                  children: [
                    TextSpan(
                      text: " *",
                      style: TextStyle(
                        color: Colors.red,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
              onChanged: (value) {
                setState(() {
                  acceptPolicies = value ?? false;
                });
              },
              controlAffinity: ListTileControlAffinity.leading,
            ),

            const SizedBox(height: 15),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.darkBlue,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: _submitForm,
                child: const Text(
                  "Submit ",
                  style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
                ),
              ),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
