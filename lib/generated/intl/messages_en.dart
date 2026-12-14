// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a en locale. All the
// messages from the main program should be duplicated here with the same
// function name.

// Ignore issues from commonly used lints in this file.
// ignore_for_file:unnecessary_brace_in_string_interps, unnecessary_new
// ignore_for_file:prefer_single_quotes,comment_references, directives_ordering
// ignore_for_file:annotate_overrides,prefer_generic_function_type_aliases
// ignore_for_file:unused_import, file_names, avoid_escaping_inner_quotes
// ignore_for_file:unnecessary_string_interpolations, unnecessary_string_escapes

import 'package:intl/intl.dart';
import 'package:intl/message_lookup_by_library.dart';

final messages = new MessageLookup();

typedef String MessageIfAbsent(String messageStr, List<dynamic> args);

class MessageLookup extends MessageLookupByLibrary {
  String get localeName => 'en';

  static String m0(completed, total) => "${completed} of ${total} doses taken";

  static String m1(medicineName, doseAmount) =>
      "It is time to take ${medicineName}. Your dose is ${doseAmount}.";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
    "about": MessageLookupByLibrary.simpleMessage("About"),
    "aboutApp": MessageLookupByLibrary.simpleMessage("About App"),
    "addDoseTime": MessageLookupByLibrary.simpleMessage("Add Dose Time"),
    "addInstructionsOrNotesOptional": MessageLookupByLibrary.simpleMessage(
      "Add instructions or notes (optional)",
    ),
    "addMedicine": MessageLookupByLibrary.simpleMessage("Add Medicine"),
    "additionalNotes": MessageLookupByLibrary.simpleMessage("Additional Notes"),
    "afterFood": MessageLookupByLibrary.simpleMessage("After Food"),
    "afternoon": MessageLookupByLibrary.simpleMessage("AFTERNOON"),
    "analytics": MessageLookupByLibrary.simpleMessage("Analytics"),
    "appLanguage": MessageLookupByLibrary.simpleMessage("App Language"),
    "appName": MessageLookupByLibrary.simpleMessage("Medicine "),
    "appName1": MessageLookupByLibrary.simpleMessage("Reminder"),
    "appVersion": MessageLookupByLibrary.simpleMessage("App Version"),
    "appearance": MessageLookupByLibrary.simpleMessage("Appearance"),
    "arabic": MessageLookupByLibrary.simpleMessage("Arabic"),
    "back": MessageLookupByLibrary.simpleMessage("Back"),
    "beforeFood": MessageLookupByLibrary.simpleMessage("Before Food"),
    "cancel": MessageLookupByLibrary.simpleMessage("Cancel"),
    "chooseLanguage": MessageLookupByLibrary.simpleMessage("Choose Language"),
    "chooseMedicationDays": MessageLookupByLibrary.simpleMessage(
      "Choose the days you take your medicine",
    ),
    "choosePreferredLanguage": MessageLookupByLibrary.simpleMessage(
      "Choose your preferred language",
    ),
    "choosePreferredTheme": MessageLookupByLibrary.simpleMessage(
      "Choose your preferred theme",
    ),
    "chooseTheme": MessageLookupByLibrary.simpleMessage("Choose Theme"),
    "close": MessageLookupByLibrary.simpleMessage("Close"),
    "custom": MessageLookupByLibrary.simpleMessage("Custom"),
    "dailyDoses": MessageLookupByLibrary.simpleMessage("Daily Doses"),
    "dark": MessageLookupByLibrary.simpleMessage("Dark"),
    "defaultSound": MessageLookupByLibrary.simpleMessage("Default"),
    "delete": MessageLookupByLibrary.simpleMessage("Delete"),
    "deleteMedicine": MessageLookupByLibrary.simpleMessage("Delete Medicine"),
    "deleteMedicineConfirmation": MessageLookupByLibrary.simpleMessage(
      "Are you sure you want to delete this medicine?",
    ),
    "differentDoseDescription": MessageLookupByLibrary.simpleMessage(
      "Set a different dose for each day",
    ),
    "dose": MessageLookupByLibrary.simpleMessage("Dose"),
    "doseAmount": MessageLookupByLibrary.simpleMessage("Dose Amount"),
    "doseForEachDay": MessageLookupByLibrary.simpleMessage("Dose for each day"),
    "doseTimes": MessageLookupByLibrary.simpleMessage("Dose Times"),
    "dosesTaken": m0,
    "duplicateDoseTimes": MessageLookupByLibrary.simpleMessage(
      "Each dose must have a different time.",
    ),
    "duration": MessageLookupByLibrary.simpleMessage("Duration"),
    "editMedicine": MessageLookupByLibrary.simpleMessage("Edit Medicine"),
    "emptyStomach": MessageLookupByLibrary.simpleMessage("On an empty stomach"),
    "enableReminders": MessageLookupByLibrary.simpleMessage("Enable Reminders"),
    "endDate": MessageLookupByLibrary.simpleMessage("End Date"),
    "english": MessageLookupByLibrary.simpleMessage("English"),
    "enterMedicineInformationAndSchedule": MessageLookupByLibrary.simpleMessage(
      "Enter your medicine information and schedule.",
    ),
    "enterMedicineName": MessageLookupByLibrary.simpleMessage(
      "Enter medicine name",
    ),
    "evening": MessageLookupByLibrary.simpleMessage("EVENING"),
    "foodInstructions": MessageLookupByLibrary.simpleMessage(
      "Food Instructions",
    ),
    "frequency": MessageLookupByLibrary.simpleMessage("Frequency"),
    "friday": MessageLookupByLibrary.simpleMessage("Fri"),
    "getNotifiedAtEachScheduledDose": MessageLookupByLibrary.simpleMessage(
      "Get notified at each scheduled dose",
    ),
    "getStarted": MessageLookupByLibrary.simpleMessage("Get Started"),
    "home": MessageLookupByLibrary.simpleMessage("Home"),
    "invalidDose": MessageLookupByLibrary.simpleMessage("Invalid dose"),
    "language": MessageLookupByLibrary.simpleMessage("Language"),
    "learnMoreAboutApp": MessageLookupByLibrary.simpleMessage(
      "Learn more about Medicine Reminder",
    ),
    "light": MessageLookupByLibrary.simpleMessage("Light"),
    "loading": MessageLookupByLibrary.simpleMessage("Loading..."),
    "medicationSummary": MessageLookupByLibrary.simpleMessage(
      "Medication Summary",
    ),
    "medicineDetails": MessageLookupByLibrary.simpleMessage("Medicine Details"),
    "medicineInformation": MessageLookupByLibrary.simpleMessage(
      "Medicine Information",
    ),
    "medicineName": MessageLookupByLibrary.simpleMessage("Medicine Name"),
    "medicineNotificationBody": m1,
    "medicineNotificationTitle": MessageLookupByLibrary.simpleMessage(
      "Medicine Reminder",
    ),
    "medicinePerformance": MessageLookupByLibrary.simpleMessage(
      "Medicine Performance",
    ),
    "missed": MessageLookupByLibrary.simpleMessage("Missed"),
    "monday": MessageLookupByLibrary.simpleMessage("Mon"),
    "morning": MessageLookupByLibrary.simpleMessage("MORNING"),
    "next": MessageLookupByLibrary.simpleMessage("Next"),
    "night": MessageLookupByLibrary.simpleMessage("NIGHT"),
    "noDataAvailable": MessageLookupByLibrary.simpleMessage(
      "No data available",
    ),
    "noInstruction": MessageLookupByLibrary.simpleMessage("No Instruction"),
    "noMedicinesYet": MessageLookupByLibrary.simpleMessage("No Medicines Yet"),
    "noMedicinesYetDescription": MessageLookupByLibrary.simpleMessage(
      "You haven\'t added any medicines yet. Add your first medicine to start tracking your doses.",
    ),
    "noPlannedEndDate": MessageLookupByLibrary.simpleMessage(
      "There is no planned end date",
    ),
    "notifications": MessageLookupByLibrary.simpleMessage("Notifications"),
    "onboardingPage1Subtitle": MessageLookupByLibrary.simpleMessage(
      "Keep track of your medications and\nschedule your dose times with ease.",
    ),
    "onboardingPage1Title": MessageLookupByLibrary.simpleMessage(
      "Add Your Medicines and\nSet Reminders",
    ),
    "onboardingPage2Subtitle": MessageLookupByLibrary.simpleMessage(
      "Receive notifications for your doses, so\nyou never miss your medicine.",
    ),
    "onboardingPage2Title": MessageLookupByLibrary.simpleMessage(
      "Get Reminders\nat the Right Time",
    ),
    "onboardingPage3Subtitle": MessageLookupByLibrary.simpleMessage(
      "Review your medication history and understand\nyour daily adherence with effortless visual\nsummaries.",
    ),
    "onboardingPage3Title": MessageLookupByLibrary.simpleMessage(
      "Track Your Progress",
    ),
    "onceDaily": MessageLookupByLibrary.simpleMessage("Once daily"),
    "ongoing": MessageLookupByLibrary.simpleMessage("Ongoing"),
    "ongoingMedication": MessageLookupByLibrary.simpleMessage(
      "Ongoing Medication",
    ),
    "pending": MessageLookupByLibrary.simpleMessage("Pending"),
    "pleaseEnterAtLeastOneDose": MessageLookupByLibrary.simpleMessage(
      "Please enter at least one dose.",
    ),
    "pleaseEnterDoseAmount": MessageLookupByLibrary.simpleMessage(
      "Please enter dose amount",
    ),
    "pleaseEnterMedicineName": MessageLookupByLibrary.simpleMessage(
      "Please enter medicine name",
    ),
    "pleaseEnterValidDose": MessageLookupByLibrary.simpleMessage(
      "Please enter a valid dose",
    ),
    "pleaseSelectAllDoseTimes": MessageLookupByLibrary.simpleMessage(
      "Please select a time for every dose.",
    ),
    "pleaseSelectAtLeastOneDay": MessageLookupByLibrary.simpleMessage(
      "Please select at least one day",
    ),
    "pleaseSetDoseForAllSelectedDays": MessageLookupByLibrary.simpleMessage(
      "Please set a dose for all selected days.",
    ),
    "privacyPolicy": MessageLookupByLibrary.simpleMessage("Privacy Policy"),
    "rateApp": MessageLookupByLibrary.simpleMessage("Rate App"),
    "readPrivacyPolicy": MessageLookupByLibrary.simpleMessage(
      "Read our privacy policy",
    ),
    "receiveReminders": MessageLookupByLibrary.simpleMessage(
      "Receive reminders for scheduled doses",
    ),
    "reminderSound": MessageLookupByLibrary.simpleMessage("Reminder Sound"),
    "reminderTime": MessageLookupByLibrary.simpleMessage("Reminder Time"),
    "reminders": MessageLookupByLibrary.simpleMessage("Reminders"),
    "requiredField": MessageLookupByLibrary.simpleMessage("Required"),
    "sameDoseDescription": MessageLookupByLibrary.simpleMessage(
      "Use the same dose on all days",
    ),
    "sameDoseEveryDay": MessageLookupByLibrary.simpleMessage(
      "Same dose every day",
    ),
    "saturday": MessageLookupByLibrary.simpleMessage("Sat"),
    "saveChanges": MessageLookupByLibrary.simpleMessage("Save Changes"),
    "schedule": MessageLookupByLibrary.simpleMessage("Schedule"),
    "scheduleEveryDay": MessageLookupByLibrary.simpleMessage("Every day"),
    "scheduleInformation": MessageLookupByLibrary.simpleMessage(
      "Schedule Information",
    ),
    "selectedDays": MessageLookupByLibrary.simpleMessage("Selected days"),
    "setDoseForEachDay": MessageLookupByLibrary.simpleMessage(
      "Enter the dose for each day",
    ),
    "settings": MessageLookupByLibrary.simpleMessage("Settings"),
    "shareFeedback": MessageLookupByLibrary.simpleMessage(
      "Share your feedback",
    ),
    "silent": MessageLookupByLibrary.simpleMessage("Silent"),
    "skip": MessageLookupByLibrary.simpleMessage("Skip"),
    "splashTitle": MessageLookupByLibrary.simpleMessage(
      "Your medicines, on time.",
    ),
    "startDate": MessageLookupByLibrary.simpleMessage("Start Date"),
    "sunday": MessageLookupByLibrary.simpleMessage("Sun"),
    "system": MessageLookupByLibrary.simpleMessage("System"),
    "taken": MessageLookupByLibrary.simpleMessage("Taken"),
    "theme": MessageLookupByLibrary.simpleMessage("Theme"),
    "thisWeek": MessageLookupByLibrary.simpleMessage("This Week"),
    "threeTimesDaily": MessageLookupByLibrary.simpleMessage(
      "Three times daily",
    ),
    "thursday": MessageLookupByLibrary.simpleMessage("Thu"),
    "todaysAdherence": MessageLookupByLibrary.simpleMessage(
      "Today\'s Adherence",
    ),
    "todaysMedicines": MessageLookupByLibrary.simpleMessage(
      "Today\'s Medicines",
    ),
    "tuesday": MessageLookupByLibrary.simpleMessage("Tue"),
    "twiceDaily": MessageLookupByLibrary.simpleMessage("Twice daily"),
    "upcoming": MessageLookupByLibrary.simpleMessage("Upcoming"),
    "version": MessageLookupByLibrary.simpleMessage("Version"),
    "wednesday": MessageLookupByLibrary.simpleMessage("Wed"),
    "weeklyChart": MessageLookupByLibrary.simpleMessage("Weekly Chart"),
    "withFood": MessageLookupByLibrary.simpleMessage("With Food"),
  };
}
