// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import 'intl/messages_all.dart';

// **************************************************************************
// Generator: Flutter Intl IDE plugin
// Made by Localizely
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, lines_longer_than_80_chars
// ignore_for_file: join_return_with_assignment, prefer_final_in_for_each
// ignore_for_file: avoid_redundant_argument_values, avoid_escaping_inner_quotes

class S {
  S();

  static S? _current;

  static S get current {
    assert(
      _current != null,
      'No instance of S was loaded. Try to initialize the S delegate before accessing S.current.',
    );
    return _current!;
  }

  static const AppLocalizationDelegate delegate = AppLocalizationDelegate();

  static Future<S> load(Locale locale) {
    final name = (locale.countryCode?.isEmpty ?? false)
        ? locale.languageCode
        : locale.toString();
    final localeName = Intl.canonicalizedLocale(name);
    return initializeMessages(localeName).then((_) {
      Intl.defaultLocale = localeName;
      final instance = S();
      S._current = instance;

      return instance;
    });
  }

  static S of(BuildContext context) {
    final instance = S.maybeOf(context);
    assert(
      instance != null,
      'No instance of S present in the widget tree. Did you add S.delegate in localizationsDelegates?',
    );
    return instance!;
  }

  static S? maybeOf(BuildContext context) {
    return Localizations.of<S>(context, S);
  }

  /// `Medicine `
  String get appName {
    return Intl.message('Medicine ', name: 'appName', desc: '', args: []);
  }

  /// `Reminder`
  String get appName1 {
    return Intl.message('Reminder', name: 'appName1', desc: '', args: []);
  }

  /// `Your medicines, on time.`
  String get splashTitle {
    return Intl.message(
      'Your medicines, on time.',
      name: 'splashTitle',
      desc: '',
      args: [],
    );
  }

  /// `Add Your Medicines and\nSet Reminders`
  String get onboardingPage1Title {
    return Intl.message(
      'Add Your Medicines and\nSet Reminders',
      name: 'onboardingPage1Title',
      desc: '',
      args: [],
    );
  }

  /// `Get Reminders\nat the Right Time`
  String get onboardingPage2Title {
    return Intl.message(
      'Get Reminders\nat the Right Time',
      name: 'onboardingPage2Title',
      desc: '',
      args: [],
    );
  }

  /// `Track Your Progress`
  String get onboardingPage3Title {
    return Intl.message(
      'Track Your Progress',
      name: 'onboardingPage3Title',
      desc: '',
      args: [],
    );
  }

  /// `Keep track of your medications and\nschedule your dose times with ease.`
  String get onboardingPage1Subtitle {
    return Intl.message(
      'Keep track of your medications and\nschedule your dose times with ease.',
      name: 'onboardingPage1Subtitle',
      desc: '',
      args: [],
    );
  }

  /// `Receive notifications for your doses, so\nyou never miss your medicine.`
  String get onboardingPage2Subtitle {
    return Intl.message(
      'Receive notifications for your doses, so\nyou never miss your medicine.',
      name: 'onboardingPage2Subtitle',
      desc: '',
      args: [],
    );
  }

  /// `Review your medication history and understand\nyour daily adherence with effortless visual\nsummaries.`
  String get onboardingPage3Subtitle {
    return Intl.message(
      'Review your medication history and understand\nyour daily adherence with effortless visual\nsummaries.',
      name: 'onboardingPage3Subtitle',
      desc: '',
      args: [],
    );
  }

  /// `Skip`
  String get skip {
    return Intl.message('Skip', name: 'skip', desc: '', args: []);
  }

  /// `Next`
  String get next {
    return Intl.message('Next', name: 'next', desc: '', args: []);
  }

  /// `Back`
  String get back {
    return Intl.message('Back', name: 'back', desc: '', args: []);
  }

  /// `Get Started`
  String get getStarted {
    return Intl.message('Get Started', name: 'getStarted', desc: '', args: []);
  }

  /// `You haven't added any medicines yet. Add your first medicine to start tracking your doses.`
  String get noMedicinesYetDescription {
    return Intl.message(
      'You haven\'t added any medicines yet. Add your first medicine to start tracking your doses.',
      name: 'noMedicinesYetDescription',
      desc: '',
      args: [],
    );
  }

  /// `Home`
  String get home {
    return Intl.message('Home', name: 'home', desc: '', args: []);
  }

  /// `Analytics`
  String get analytics {
    return Intl.message('Analytics', name: 'analytics', desc: '', args: []);
  }

  /// `Settings`
  String get settings {
    return Intl.message('Settings', name: 'settings', desc: '', args: []);
  }

  /// `No Medicines Yet`
  String get noMedicinesYet {
    return Intl.message(
      'No Medicines Yet',
      name: 'noMedicinesYet',
      desc: '',
      args: [],
    );
  }

  /// `Medicine Details`
  String get medicineDetails {
    return Intl.message(
      'Medicine Details',
      name: 'medicineDetails',
      desc: '',
      args: [],
    );
  }

  /// `Medicine Name`
  String get medicineName {
    return Intl.message(
      'Medicine Name',
      name: 'medicineName',
      desc: '',
      args: [],
    );
  }

  /// `Enter medicine name`
  String get enterMedicineName {
    return Intl.message(
      'Enter medicine name',
      name: 'enterMedicineName',
      desc: '',
      args: [],
    );
  }

  /// `Dose Amount`
  String get doseAmount {
    return Intl.message('Dose Amount', name: 'doseAmount', desc: '', args: []);
  }

  /// `Dose`
  String get dose {
    return Intl.message('Dose', name: 'dose', desc: '', args: []);
  }

  /// `Food Instructions`
  String get foodInstructions {
    return Intl.message(
      'Food Instructions',
      name: 'foodInstructions',
      desc: '',
      args: [],
    );
  }

  /// `No Instruction`
  String get noInstruction {
    return Intl.message(
      'No Instruction',
      name: 'noInstruction',
      desc: '',
      args: [],
    );
  }

  /// `Before Food`
  String get beforeFood {
    return Intl.message('Before Food', name: 'beforeFood', desc: '', args: []);
  }

  /// `After Food`
  String get afterFood {
    return Intl.message('After Food', name: 'afterFood', desc: '', args: []);
  }

  /// `With Food`
  String get withFood {
    return Intl.message('With Food', name: 'withFood', desc: '', args: []);
  }

  /// `On an empty stomach`
  String get emptyStomach {
    return Intl.message(
      'On an empty stomach',
      name: 'emptyStomach',
      desc: '',
      args: [],
    );
  }

  /// `Enter your medicine information and schedule.`
  String get enterMedicineInformationAndSchedule {
    return Intl.message(
      'Enter your medicine information and schedule.',
      name: 'enterMedicineInformationAndSchedule',
      desc: '',
      args: [],
    );
  }

  /// `Add Medicine`
  String get addMedicine {
    return Intl.message(
      'Add Medicine',
      name: 'addMedicine',
      desc: '',
      args: [],
    );
  }

  /// `Medicine Information`
  String get medicineInformation {
    return Intl.message(
      'Medicine Information',
      name: 'medicineInformation',
      desc: '',
      args: [],
    );
  }

  /// `Once daily`
  String get onceDaily {
    return Intl.message('Once daily', name: 'onceDaily', desc: '', args: []);
  }

  /// `Twice daily`
  String get twiceDaily {
    return Intl.message('Twice daily', name: 'twiceDaily', desc: '', args: []);
  }

  /// `Three times daily`
  String get threeTimesDaily {
    return Intl.message(
      'Three times daily',
      name: 'threeTimesDaily',
      desc: '',
      args: [],
    );
  }

  /// `Custom`
  String get custom {
    return Intl.message('Custom', name: 'custom', desc: '', args: []);
  }

  /// `Schedule`
  String get schedule {
    return Intl.message('Schedule', name: 'schedule', desc: '', args: []);
  }

  /// `Start Date`
  String get startDate {
    return Intl.message('Start Date', name: 'startDate', desc: '', args: []);
  }

  /// `End Date`
  String get endDate {
    return Intl.message('End Date', name: 'endDate', desc: '', args: []);
  }

  /// `Frequency`
  String get frequency {
    return Intl.message('Frequency', name: 'frequency', desc: '', args: []);
  }

  /// `Reminder Time`
  String get reminderTime {
    return Intl.message(
      'Reminder Time',
      name: 'reminderTime',
      desc: '',
      args: [],
    );
  }

  /// `Dose Times`
  String get doseTimes {
    return Intl.message('Dose Times', name: 'doseTimes', desc: '', args: []);
  }

  /// `Add Dose Time`
  String get addDoseTime {
    return Intl.message(
      'Add Dose Time',
      name: 'addDoseTime',
      desc: '',
      args: [],
    );
  }

  /// `Ongoing Medication`
  String get ongoingMedication {
    return Intl.message(
      'Ongoing Medication',
      name: 'ongoingMedication',
      desc: '',
      args: [],
    );
  }

  /// `There is no planned end date`
  String get noPlannedEndDate {
    return Intl.message(
      'There is no planned end date',
      name: 'noPlannedEndDate',
      desc: '',
      args: [],
    );
  }

  /// `Reminders`
  String get reminders {
    return Intl.message('Reminders', name: 'reminders', desc: '', args: []);
  }

  /// `Enable Reminders`
  String get enableReminders {
    return Intl.message(
      'Enable Reminders',
      name: 'enableReminders',
      desc: '',
      args: [],
    );
  }

  /// `Get notified at each scheduled dose`
  String get getNotifiedAtEachScheduledDose {
    return Intl.message(
      'Get notified at each scheduled dose',
      name: 'getNotifiedAtEachScheduledDose',
      desc: '',
      args: [],
    );
  }

  /// `Additional Notes`
  String get additionalNotes {
    return Intl.message(
      'Additional Notes',
      name: 'additionalNotes',
      desc: '',
      args: [],
    );
  }

  /// `Add instructions or notes (optional)`
  String get addInstructionsOrNotesOptional {
    return Intl.message(
      'Add instructions or notes (optional)',
      name: 'addInstructionsOrNotesOptional',
      desc: '',
      args: [],
    );
  }

  /// `Mon`
  String get monday {
    return Intl.message('Mon', name: 'monday', desc: '', args: []);
  }

  /// `Tue`
  String get tuesday {
    return Intl.message('Tue', name: 'tuesday', desc: '', args: []);
  }

  /// `Wed`
  String get wednesday {
    return Intl.message('Wed', name: 'wednesday', desc: '', args: []);
  }

  /// `Thu`
  String get thursday {
    return Intl.message('Thu', name: 'thursday', desc: '', args: []);
  }

  /// `Fri`
  String get friday {
    return Intl.message('Fri', name: 'friday', desc: '', args: []);
  }

  /// `Sat`
  String get saturday {
    return Intl.message('Sat', name: 'saturday', desc: '', args: []);
  }

  /// `Sun`
  String get sunday {
    return Intl.message('Sun', name: 'sunday', desc: '', args: []);
  }

  /// `Every day`
  String get scheduleEveryDay {
    return Intl.message(
      'Every day',
      name: 'scheduleEveryDay',
      desc: '',
      args: [],
    );
  }

  /// `Selected days`
  String get selectedDays {
    return Intl.message(
      'Selected days',
      name: 'selectedDays',
      desc: '',
      args: [],
    );
  }

  /// `Choose the days you take your medicine`
  String get chooseMedicationDays {
    return Intl.message(
      'Choose the days you take your medicine',
      name: 'chooseMedicationDays',
      desc: '',
      args: [],
    );
  }

  /// `Same dose every day`
  String get sameDoseEveryDay {
    return Intl.message(
      'Same dose every day',
      name: 'sameDoseEveryDay',
      desc: '',
      args: [],
    );
  }

  /// `Use the same dose on all days`
  String get sameDoseDescription {
    return Intl.message(
      'Use the same dose on all days',
      name: 'sameDoseDescription',
      desc: '',
      args: [],
    );
  }

  /// `Set a different dose for each day`
  String get differentDoseDescription {
    return Intl.message(
      'Set a different dose for each day',
      name: 'differentDoseDescription',
      desc: '',
      args: [],
    );
  }

  /// `Dose for each day`
  String get doseForEachDay {
    return Intl.message(
      'Dose for each day',
      name: 'doseForEachDay',
      desc: '',
      args: [],
    );
  }

  /// `Enter the dose for each day`
  String get setDoseForEachDay {
    return Intl.message(
      'Enter the dose for each day',
      name: 'setDoseForEachDay',
      desc: '',
      args: [],
    );
  }

  /// `Please enter medicine name`
  String get pleaseEnterMedicineName {
    return Intl.message(
      'Please enter medicine name',
      name: 'pleaseEnterMedicineName',
      desc: '',
      args: [],
    );
  }

  /// `Please enter dose amount`
  String get pleaseEnterDoseAmount {
    return Intl.message(
      'Please enter dose amount',
      name: 'pleaseEnterDoseAmount',
      desc: '',
      args: [],
    );
  }

  /// `Please enter a valid dose`
  String get pleaseEnterValidDose {
    return Intl.message(
      'Please enter a valid dose',
      name: 'pleaseEnterValidDose',
      desc: '',
      args: [],
    );
  }

  /// `Required`
  String get requiredField {
    return Intl.message('Required', name: 'requiredField', desc: '', args: []);
  }

  /// `Invalid dose`
  String get invalidDose {
    return Intl.message(
      'Invalid dose',
      name: 'invalidDose',
      desc: '',
      args: [],
    );
  }

  /// `Today's Medicines`
  String get todaysMedicines {
    return Intl.message(
      'Today\'s Medicines',
      name: 'todaysMedicines',
      desc: '',
      args: [],
    );
  }

  /// `Today's Adherence`
  String get todaysAdherence {
    return Intl.message(
      'Today\'s Adherence',
      name: 'todaysAdherence',
      desc: '',
      args: [],
    );
  }

  /// `Taken`
  String get taken {
    return Intl.message('Taken', name: 'taken', desc: '', args: []);
  }

  /// `Pending`
  String get pending {
    return Intl.message('Pending', name: 'pending', desc: '', args: []);
  }

  /// `Missed`
  String get missed {
    return Intl.message('Missed', name: 'missed', desc: '', args: []);
  }

  /// `{completed} of {total} doses taken`
  String dosesTaken(Object completed, Object total) {
    return Intl.message(
      '$completed of $total doses taken',
      name: 'dosesTaken',
      desc: '',
      args: [completed, total],
    );
  }

  /// `MORNING`
  String get morning {
    return Intl.message('MORNING', name: 'morning', desc: '', args: []);
  }

  /// `AFTERNOON`
  String get afternoon {
    return Intl.message('AFTERNOON', name: 'afternoon', desc: '', args: []);
  }

  /// `EVENING`
  String get evening {
    return Intl.message('EVENING', name: 'evening', desc: '', args: []);
  }

  /// `NIGHT`
  String get night {
    return Intl.message('NIGHT', name: 'night', desc: '', args: []);
  }

  /// `Upcoming`
  String get upcoming {
    return Intl.message('Upcoming', name: 'upcoming', desc: '', args: []);
  }

  /// `Please enter at least one dose.`
  String get pleaseEnterAtLeastOneDose {
    return Intl.message(
      'Please enter at least one dose.',
      name: 'pleaseEnterAtLeastOneDose',
      desc: '',
      args: [],
    );
  }

  /// `Please set a dose for all selected days.`
  String get pleaseSetDoseForAllSelectedDays {
    return Intl.message(
      'Please set a dose for all selected days.',
      name: 'pleaseSetDoseForAllSelectedDays',
      desc: '',
      args: [],
    );
  }

  /// `Please select at least one day`
  String get pleaseSelectAtLeastOneDay {
    return Intl.message(
      'Please select at least one day',
      name: 'pleaseSelectAtLeastOneDay',
      desc: '',
      args: [],
    );
  }

  /// `Each dose must have a different time.`
  String get duplicateDoseTimes {
    return Intl.message(
      'Each dose must have a different time.',
      name: 'duplicateDoseTimes',
      desc: '',
      args: [],
    );
  }

  /// `Please select a time for every dose.`
  String get pleaseSelectAllDoseTimes {
    return Intl.message(
      'Please select a time for every dose.',
      name: 'pleaseSelectAllDoseTimes',
      desc: '',
      args: [],
    );
  }

  /// `Schedule Information`
  String get scheduleInformation {
    return Intl.message(
      'Schedule Information',
      name: 'scheduleInformation',
      desc: '',
      args: [],
    );
  }

  /// `Daily Doses`
  String get dailyDoses {
    return Intl.message('Daily Doses', name: 'dailyDoses', desc: '', args: []);
  }

  /// `Duration`
  String get duration {
    return Intl.message('Duration', name: 'duration', desc: '', args: []);
  }

  /// `Ongoing`
  String get ongoing {
    return Intl.message('Ongoing', name: 'ongoing', desc: '', args: []);
  }

  /// `Delete Medicine`
  String get deleteMedicine {
    return Intl.message(
      'Delete Medicine',
      name: 'deleteMedicine',
      desc: '',
      args: [],
    );
  }

  /// `Edit Medicine`
  String get editMedicine {
    return Intl.message(
      'Edit Medicine',
      name: 'editMedicine',
      desc: '',
      args: [],
    );
  }

  /// `Are you sure you want to delete this medicine?`
  String get deleteMedicineConfirmation {
    return Intl.message(
      'Are you sure you want to delete this medicine?',
      name: 'deleteMedicineConfirmation',
      desc: '',
      args: [],
    );
  }

  /// `Cancel`
  String get cancel {
    return Intl.message('Cancel', name: 'cancel', desc: '', args: []);
  }

  /// `Delete`
  String get delete {
    return Intl.message('Delete', name: 'delete', desc: '', args: []);
  }

  /// `Loading...`
  String get loading {
    return Intl.message('Loading...', name: 'loading', desc: '', args: []);
  }

  /// `Save Changes`
  String get saveChanges {
    return Intl.message(
      'Save Changes',
      name: 'saveChanges',
      desc: '',
      args: [],
    );
  }

  /// `Medication Summary`
  String get medicationSummary {
    return Intl.message(
      'Medication Summary',
      name: 'medicationSummary',
      desc: '',
      args: [],
    );
  }

  /// `This Week`
  String get thisWeek {
    return Intl.message('This Week', name: 'thisWeek', desc: '', args: []);
  }

  /// `Weekly Chart`
  String get weeklyChart {
    return Intl.message(
      'Weekly Chart',
      name: 'weeklyChart',
      desc: '',
      args: [],
    );
  }

  /// `Medicine Performance`
  String get medicinePerformance {
    return Intl.message(
      'Medicine Performance',
      name: 'medicinePerformance',
      desc: '',
      args: [],
    );
  }

  /// `No data available`
  String get noDataAvailable {
    return Intl.message(
      'No data available',
      name: 'noDataAvailable',
      desc: '',
      args: [],
    );
  }

  /// `Appearance`
  String get appearance {
    return Intl.message('Appearance', name: 'appearance', desc: '', args: []);
  }

  /// `Theme`
  String get theme {
    return Intl.message('Theme', name: 'theme', desc: '', args: []);
  }

  /// `Choose Theme`
  String get chooseTheme {
    return Intl.message(
      'Choose Theme',
      name: 'chooseTheme',
      desc: '',
      args: [],
    );
  }

  /// `Choose your preferred theme`
  String get choosePreferredTheme {
    return Intl.message(
      'Choose your preferred theme',
      name: 'choosePreferredTheme',
      desc: '',
      args: [],
    );
  }

  /// `Light`
  String get light {
    return Intl.message('Light', name: 'light', desc: '', args: []);
  }

  /// `Dark`
  String get dark {
    return Intl.message('Dark', name: 'dark', desc: '', args: []);
  }

  /// `System`
  String get system {
    return Intl.message('System', name: 'system', desc: '', args: []);
  }

  /// `Language`
  String get language {
    return Intl.message('Language', name: 'language', desc: '', args: []);
  }

  /// `App Language`
  String get appLanguage {
    return Intl.message(
      'App Language',
      name: 'appLanguage',
      desc: '',
      args: [],
    );
  }

  /// `Choose Language`
  String get chooseLanguage {
    return Intl.message(
      'Choose Language',
      name: 'chooseLanguage',
      desc: '',
      args: [],
    );
  }

  /// `Choose your preferred language`
  String get choosePreferredLanguage {
    return Intl.message(
      'Choose your preferred language',
      name: 'choosePreferredLanguage',
      desc: '',
      args: [],
    );
  }

  /// `Arabic`
  String get arabic {
    return Intl.message('Arabic', name: 'arabic', desc: '', args: []);
  }

  /// `English`
  String get english {
    return Intl.message('English', name: 'english', desc: '', args: []);
  }

  /// `Notifications`
  String get notifications {
    return Intl.message(
      'Notifications',
      name: 'notifications',
      desc: '',
      args: [],
    );
  }

  /// `Receive reminders for scheduled doses`
  String get receiveReminders {
    return Intl.message(
      'Receive reminders for scheduled doses',
      name: 'receiveReminders',
      desc: '',
      args: [],
    );
  }

  /// `Reminder Sound`
  String get reminderSound {
    return Intl.message(
      'Reminder Sound',
      name: 'reminderSound',
      desc: '',
      args: [],
    );
  }

  /// `Default`
  String get defaultSound {
    return Intl.message('Default', name: 'defaultSound', desc: '', args: []);
  }

  /// `Silent`
  String get silent {
    return Intl.message('Silent', name: 'silent', desc: '', args: []);
  }

  /// `About`
  String get about {
    return Intl.message('About', name: 'about', desc: '', args: []);
  }

  /// `About App`
  String get aboutApp {
    return Intl.message('About App', name: 'aboutApp', desc: '', args: []);
  }

  /// `Learn more about Medicine Reminder`
  String get learnMoreAboutApp {
    return Intl.message(
      'Learn more about Medicine Reminder',
      name: 'learnMoreAboutApp',
      desc: '',
      args: [],
    );
  }

  /// `Privacy Policy`
  String get privacyPolicy {
    return Intl.message(
      'Privacy Policy',
      name: 'privacyPolicy',
      desc: '',
      args: [],
    );
  }

  /// `Read our privacy policy`
  String get readPrivacyPolicy {
    return Intl.message(
      'Read our privacy policy',
      name: 'readPrivacyPolicy',
      desc: '',
      args: [],
    );
  }

  /// `Rate App`
  String get rateApp {
    return Intl.message('Rate App', name: 'rateApp', desc: '', args: []);
  }

  /// `Share your feedback`
  String get shareFeedback {
    return Intl.message(
      'Share your feedback',
      name: 'shareFeedback',
      desc: '',
      args: [],
    );
  }

  /// `App Version`
  String get appVersion {
    return Intl.message('App Version', name: 'appVersion', desc: '', args: []);
  }

  /// `Version`
  String get version {
    return Intl.message('Version', name: 'version', desc: '', args: []);
  }

  /// `Close`
  String get close {
    return Intl.message('Close', name: 'close', desc: '', args: []);
  }

  /// `Medicine Reminder`
  String get medicineNotificationTitle {
    return Intl.message(
      'Medicine Reminder',
      name: 'medicineNotificationTitle',
      desc: '',
      args: [],
    );
  }

  /// `It is time to take {medicineName}. Your dose is {doseAmount}.`
  String medicineNotificationBody(String medicineName, String doseAmount) {
    return Intl.message(
      'It is time to take $medicineName. Your dose is $doseAmount.',
      name: 'medicineNotificationBody',
      desc: '',
      args: [medicineName, doseAmount],
    );
  }
}

class AppLocalizationDelegate extends LocalizationsDelegate<S> {
  const AppLocalizationDelegate();

  List<Locale> get supportedLocales {
    return const <Locale>[
      Locale.fromSubtags(languageCode: 'en'),
      Locale.fromSubtags(languageCode: 'ar'),
    ];
  }

  @override
  bool isSupported(Locale locale) => _isSupported(locale);
  @override
  Future<S> load(Locale locale) => S.load(locale);
  @override
  bool shouldReload(AppLocalizationDelegate old) => false;

  bool _isSupported(Locale locale) {
    for (var supportedLocale in supportedLocales) {
      if (supportedLocale.languageCode == locale.languageCode) {
        return true;
      }
    }
    return false;
  }
}
