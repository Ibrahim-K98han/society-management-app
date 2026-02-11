import 'package:flutter/material.dart';
import 'package:hvisitor_society_flutter/features/all_visitor/presentation/screen/widget/vehicle_info_step.dart';
import 'package:hvisitor_society_flutter/features/all_visitor/presentation/screen/widget/visit_info_step.dart';
import 'package:hvisitor_society_flutter/features/all_visitor/presentation/screen/widget/visitor_info_step.dart';
import 'package:hvisitor_society_flutter/utils/constraints.dart';
import 'package:hvisitor_society_flutter/widgets/primary_button.dart';
import '../../../../utils/utils.dart';
import '../../../../widgets/custom_app_bar.dart';
import '../../../../widgets/custom_text.dart';

class AddVisitorScreen extends StatefulWidget {
  const AddVisitorScreen({super.key});

  @override
  State<AddVisitorScreen> createState() => _AddVisitorScreenState();
}

class _AddVisitorScreenState extends State<AddVisitorScreen> {
  int currentStep = 0;

  void _nextStep() {
    if (currentStep < 2) {
      setState(() {
        currentStep++;
      });
    } else {
      _saveVisitor();
    }
  }

  void _previousStep() {
    if (currentStep > 0) {
      setState(() {
        currentStep--;
      });
    }
  }

  void _saveVisitor() {
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: CustomAppBar(title: 'Create Add New'),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF79C999), Color(0xFFECF5F4)],
          ),
        ),
        child: Padding(
          padding: Utils.symmetric(h: 0.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Utils.verticalSpace(100.0),
              _buildStepIndicator(),
              Expanded(
                child: SingleChildScrollView(
                  padding: Utils.only(top: 10.0, left: 20.0, right: 20.0),
                  child: _buildCurrentStep(),
                ),
              ),
              Padding(
                padding: Utils.only(right: 20.0, left: 20.0, bottom: 10.0),
                child: Row(
                  children: [
                    if (currentStep > 0) ...[
                      Expanded(
                        child: OutlinedButton(
                          onPressed: _previousStep,
                          style: OutlinedButton.styleFrom(
                            side: BorderSide(color: primaryColor),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(50),
                            ),
                            padding: EdgeInsets.symmetric(vertical: 14),
                          ),
                          child: CustomText(
                            text: 'Back',
                            color: primaryColor,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      SizedBox(width: 10),
                    ],
                    Expanded(
                      child: PrimaryButton(
                        borderRadiusSize: 50.0,
                        text: currentStep < 2 ? 'Next' : 'Save Now',
                        onPressed: _nextStep,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStepIndicator() {
    return Container(
      color: Colors.transparent,
      padding: Utils.symmetric(),
      child: Row(
        children: [
          _buildStep(1, 'Visitor Info', currentStep >= 0),
          _buildStepConnector(currentStep >= 1),
          _buildStep(2, 'Vehicle Info', currentStep >= 1),
          _buildStepConnector(currentStep >= 2),
          _buildStep(3, 'Visit Info', currentStep >= 2),
        ],
      ),
    );
  }

  Widget _buildStep(int stepNum, String title, bool isActive) {
    return Column(
      children: [
        Container(
          width: 28,
          height: 28,
          decoration: BoxDecoration(
            color: isActive ? primaryColor : Colors.white,
            border: Border.all(
              color: isActive ? primaryColor : Colors.grey[300]!,
              width: 2,
            ),
            shape: BoxShape.circle,
          ),
          child: Center(
            child: isActive && currentStep > stepNum - 1
                ? const Icon(Icons.check, color: Colors.white, size: 16)
                : Text(
                    '$stepNum',
                    style: TextStyle(
                      color: isActive ? Colors.white : Colors.grey,
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                    ),
                  ),
          ),
        ),
        Utils.verticalSpace(4),
        CustomText(text: title, color: textColor, fontWeight: FontWeight.w500),
      ],
    );
  }

  Widget _buildStepConnector(bool isActive) {
    return Expanded(
      child: Container(
        height: 1,
        margin: const EdgeInsets.only(bottom: 20),
        color: isActive ? primaryColor : Colors.grey[300],
      ),
    );
  }

  Widget _buildCurrentStep() {
    switch (currentStep) {
      case 0:
        return const VisitorInfoStep();
      case 1:
        return const VehicleInfoStep();
      case 2:
        return const VisitInfoStep();
      default:
        return const VisitorInfoStep();
    }
  }
}
