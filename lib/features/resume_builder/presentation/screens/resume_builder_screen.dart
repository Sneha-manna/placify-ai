import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:form_builder_validators/form_builder_validators.dart';
import '../providers/resume_provider.dart';
import '../../../../core/theme/app_colors.dart';

class ResumeBuilderScreen extends ConsumerStatefulWidget {
  const ResumeBuilderScreen({super.key});

  @override
  ConsumerState<ResumeBuilderScreen> createState() => _ResumeBuilderScreenState();
}

class _ResumeBuilderScreenState extends ConsumerState<ResumeBuilderScreen> {
  int _currentStep = 0;
  final _formKey = GlobalKey<FormBuilderState>();

  void _onStepContinue() {
    if (_currentStep < 6) {
      _saveCurrentStep();
      setState(() => _currentStep += 1);
    } else {
      _saveCurrentStep();
      _saveToFirebaseAndPreview();
    }
  }

  void _onStepCancel() {
    if (_currentStep > 0) {
      setState(() => _currentStep -= 1);
    } else {
      context.pop();
    }
  }

  void _saveCurrentStep() {
    _formKey.currentState?.save();
    if (_formKey.currentState?.value != null) {
      ref.read(activeResumeProvider.notifier).updateData(_formKey.currentState!.value);
    }
  }

  Future<void> _saveToFirebaseAndPreview() async {
    // Basic validation
    if (_formKey.currentState?.saveAndValidate() ?? false) {
       ref.read(activeResumeProvider.notifier).updateData(_formKey.currentState!.value);
       await ref.read(activeResumeProvider.notifier).save();
       if (mounted) {
         ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Resume Saved!')));
         context.push('/resume/preview');
       }
    } else {
       ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Please fix errors in the form.')));
    }
  }

  @override
  Widget build(BuildContext context) {
    final activeResume = ref.watch(activeResumeProvider);
    final initialData = activeResume?.data ?? {};

    return Scaffold(
      appBar: AppBar(
        title: const Text('Resume Builder'),
        actions: [
          TextButton(
             onPressed: _saveToFirebaseAndPreview,
             child: const Text('Preview', style: TextStyle(color: AppColors.primary)),
          ),
        ],
      ),
      body: activeResume == null 
        ? const Center(child: CircularProgressIndicator())
        : FormBuilder(
            key: _formKey,
            initialValue: initialData,
            child: Stepper(
              type: StepperType.vertical,
              physics: const ClampingScrollPhysics(),
              currentStep: _currentStep,
              onStepContinue: _onStepContinue,
              onStepCancel: _onStepCancel,
              onStepTapped: (step) => setState(() => _currentStep = step),
              controlsBuilder: (context, details) {
                final isLast = _currentStep == 6;
                return Padding(
                  padding: const EdgeInsets.only(top: 24.0),
                  child: Row(
                    children: [
                      Expanded(
                        child: ElevatedButton(
                          onPressed: details.onStepContinue,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.primary,
                            foregroundColor: Colors.white,
                          ),
                          child: Text(isLast ? 'Save & Preview' : 'Continue'),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: OutlinedButton(
                          onPressed: details.onStepCancel,
                          child: const Text('Back'),
                        ),
                      ),
                    ],
                  ),
                );
              },
              steps: [
                Step(
                  title: const Text('Personal Info'),
                  isActive: _currentStep >= 0,
                  content: Column(
                    children: [
                      FormBuilderTextField(
                        name: 'fullName',
                        decoration: const InputDecoration(labelText: 'Full Name'),
                        validator: FormBuilderValidators.required(),
                      ),
                      const SizedBox(height: 16),
                      FormBuilderTextField(
                        name: 'email',
                        decoration: const InputDecoration(labelText: 'Email Address'),
                        validator: FormBuilderValidators.compose([
                          FormBuilderValidators.required(),
                          FormBuilderValidators.email(),
                        ]),
                      ),
                      const SizedBox(height: 16),
                      FormBuilderTextField(
                        name: 'phone',
                        decoration: const InputDecoration(labelText: 'Phone Number'),
                      ),
                      const SizedBox(height: 16),
                      FormBuilderTextField(
                        name: 'linkedin',
                        decoration: const InputDecoration(labelText: 'LinkedIn URL'),
                      ),
                    ],
                  ),
                ),
                Step(
                  title: const Text('Education'),
                  isActive: _currentStep >= 1,
                  content: Column(
                    children: [
                      FormBuilderTextField(
                        name: 'degree',
                        decoration: const InputDecoration(labelText: 'Degree / Course'),
                      ),
                      const SizedBox(height: 16),
                      FormBuilderTextField(
                        name: 'university',
                        decoration: const InputDecoration(labelText: 'University / College'),
                      ),
                      const SizedBox(height: 16),
                      FormBuilderTextField(
                        name: 'gradYear',
                        decoration: const InputDecoration(labelText: 'Graduation Year'),
                      ),
                      const SizedBox(height: 16),
                      FormBuilderTextField(
                        name: 'cgpa',
                        decoration: const InputDecoration(labelText: 'CGPA / Percentage'),
                      ),
                    ],
                  ),
                ),
                Step(
                  title: const Text('Skills'),
                  isActive: _currentStep >= 2,
                  content: FormBuilderTextField(
                    name: 'skills',
                    maxLines: 4,
                    decoration: const InputDecoration(
                      labelText: 'Skills (comma separated)',
                      hintText: 'e.g., Flutter, Dart, Firebase, Python',
                    ),
                  ),
                ),
                Step(
                  title: const Text('Projects'),
                  isActive: _currentStep >= 3,
                  content: Column(
                    children: [
                      FormBuilderTextField(
                        name: 'projectTitle',
                        decoration: const InputDecoration(labelText: 'Project Title'),
                      ),
                      const SizedBox(height: 16),
                      FormBuilderTextField(
                        name: 'projectDesc',
                        maxLines: 4,
                        decoration: const InputDecoration(labelText: 'Project Description / Bullets'),
                      ),
                    ],
                  ),
                ),
                Step(
                  title: const Text('Experience / Internships'),
                  isActive: _currentStep >= 4,
                  content: Column(
                    children: [
                       FormBuilderTextField(
                        name: 'expRole',
                        decoration: const InputDecoration(labelText: 'Role / Position'),
                      ),
                       const SizedBox(height: 16),
                       FormBuilderTextField(
                        name: 'expCompany',
                        decoration: const InputDecoration(labelText: 'Company'),
                      ),
                       const SizedBox(height: 16),
                       FormBuilderTextField(
                        name: 'expDesc',
                        maxLines: 4,
                        decoration: const InputDecoration(labelText: 'Description / Bullets'),
                      ),
                    ],
                  ),
                ),
                Step(
                  title: const Text('Certifications'),
                  isActive: _currentStep >= 5,
                  content: FormBuilderTextField(
                    name: 'certifications',
                    maxLines: 3,
                    decoration: const InputDecoration(labelText: 'Certifications'),
                  ),
                ),
                Step(
                  title: const Text('Achievements'),
                  isActive: _currentStep >= 6,
                  content: FormBuilderTextField(
                    name: 'achievements',
                    maxLines: 3,
                    decoration: const InputDecoration(labelText: 'Achievements'),
                  ),
                ),
              ],
            ),
          ),
    );
  }
}
