// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a ar locale. All the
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
  String get localeName => 'ar';

  static String m0(completed, total) =>
      "تم تناول ${completed} من أصل ${total} جرعات";

  static String m1(medicineName, doseAmount) =>
      "حان موعد تناول ${medicineName}. جرعتك هي ${doseAmount}.";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
    "about": MessageLookupByLibrary.simpleMessage("حول التطبيق"),
    "aboutApp": MessageLookupByLibrary.simpleMessage("عن التطبيق"),
    "addDoseTime": MessageLookupByLibrary.simpleMessage("إضافة موعد جرعة"),
    "addInstructionsOrNotesOptional": MessageLookupByLibrary.simpleMessage(
      "أضف تعليمات أو ملاحظات (اختياري)",
    ),
    "addMedicine": MessageLookupByLibrary.simpleMessage("إضافة دواء"),
    "additionalNotes": MessageLookupByLibrary.simpleMessage("ملاحظات إضافية"),
    "afterFood": MessageLookupByLibrary.simpleMessage("بعد الطعام"),
    "afternoon": MessageLookupByLibrary.simpleMessage("بعد الظهر"),
    "analytics": MessageLookupByLibrary.simpleMessage("الإحصائيات"),
    "appLanguage": MessageLookupByLibrary.simpleMessage("لغة التطبيق"),
    "appName": MessageLookupByLibrary.simpleMessage("منبّه "),
    "appName1": MessageLookupByLibrary.simpleMessage("الدواء"),
    "appVersion": MessageLookupByLibrary.simpleMessage("إصدار التطبيق"),
    "appearance": MessageLookupByLibrary.simpleMessage("المظهر"),
    "arabic": MessageLookupByLibrary.simpleMessage("العربية"),
    "back": MessageLookupByLibrary.simpleMessage("رجوع"),
    "beforeFood": MessageLookupByLibrary.simpleMessage("قبل الطعام"),
    "cancel": MessageLookupByLibrary.simpleMessage("إلغاء"),
    "chooseLanguage": MessageLookupByLibrary.simpleMessage("اختر اللغة"),
    "chooseMedicationDays": MessageLookupByLibrary.simpleMessage(
      "اختر أيام تناول الدواء",
    ),
    "choosePreferredLanguage": MessageLookupByLibrary.simpleMessage(
      "اختر لغتك المفضلة",
    ),
    "choosePreferredTheme": MessageLookupByLibrary.simpleMessage(
      "اختر المظهر المناسب لك",
    ),
    "chooseTheme": MessageLookupByLibrary.simpleMessage("اختر المظهر"),
    "close": MessageLookupByLibrary.simpleMessage("إغلاق"),
    "custom": MessageLookupByLibrary.simpleMessage("مخصص"),
    "dailyDoses": MessageLookupByLibrary.simpleMessage("الجرعات اليومية"),
    "dark": MessageLookupByLibrary.simpleMessage("داكن"),
    "defaultSound": MessageLookupByLibrary.simpleMessage("الافتراضي"),
    "delete": MessageLookupByLibrary.simpleMessage("حذف"),
    "deleteMedicine": MessageLookupByLibrary.simpleMessage("حذف الدواء"),
    "deleteMedicineConfirmation": MessageLookupByLibrary.simpleMessage(
      "هل أنت متأكد من حذف هذا الدواء؟",
    ),
    "differentDoseDescription": MessageLookupByLibrary.simpleMessage(
      "تحديد جرعة مختلفة لكل يوم",
    ),
    "dose": MessageLookupByLibrary.simpleMessage("الجرعة"),
    "doseAmount": MessageLookupByLibrary.simpleMessage("مقدار الجرعة"),
    "doseForEachDay": MessageLookupByLibrary.simpleMessage("الجرعة لكل يوم"),
    "doseTimes": MessageLookupByLibrary.simpleMessage("مواعيد الجرعات"),
    "dosesTaken": m0,
    "duplicateDoseTimes": MessageLookupByLibrary.simpleMessage(
      "يجب اختيار وقت مختلف لكل جرعة.",
    ),
    "duration": MessageLookupByLibrary.simpleMessage("المدة"),
    "editMedicine": MessageLookupByLibrary.simpleMessage("تعديل الدواء"),
    "emptyStomach": MessageLookupByLibrary.simpleMessage("على معدة فارغة"),
    "enableReminders": MessageLookupByLibrary.simpleMessage("تفعيل التذكيرات"),
    "endDate": MessageLookupByLibrary.simpleMessage("تاريخ الانتهاء"),
    "english": MessageLookupByLibrary.simpleMessage("الإنجليزية"),
    "enterMedicineInformationAndSchedule": MessageLookupByLibrary.simpleMessage(
      "أدخل بيانات الدواء ومواعيد تناوله.",
    ),
    "enterMedicineName": MessageLookupByLibrary.simpleMessage(
      "أدخل اسم الدواء",
    ),
    "evening": MessageLookupByLibrary.simpleMessage("المساء"),
    "foodInstructions": MessageLookupByLibrary.simpleMessage(
      "تعليمات تناول الطعام",
    ),
    "frequency": MessageLookupByLibrary.simpleMessage("عدد مرات التناول"),
    "friday": MessageLookupByLibrary.simpleMessage("الجمعة"),
    "getNotifiedAtEachScheduledDose": MessageLookupByLibrary.simpleMessage(
      "احصل على إشعار عند كل موعد جرعة محدد",
    ),
    "getStarted": MessageLookupByLibrary.simpleMessage("ابدأ الآن"),
    "home": MessageLookupByLibrary.simpleMessage("الرئيسية"),
    "invalidDose": MessageLookupByLibrary.simpleMessage("جرعة غير صالحة"),
    "language": MessageLookupByLibrary.simpleMessage("اللغة"),
    "learnMoreAboutApp": MessageLookupByLibrary.simpleMessage(
      "تعرف على تطبيق منبّه الدواء",
    ),
    "light": MessageLookupByLibrary.simpleMessage("فاتح"),
    "loading": MessageLookupByLibrary.simpleMessage("جاري التحميل..."),
    "medicationSummary": MessageLookupByLibrary.simpleMessage("ملخص الأدوية"),
    "medicineDetails": MessageLookupByLibrary.simpleMessage("تفاصيل الدواء"),
    "medicineInformation": MessageLookupByLibrary.simpleMessage(
      "معلومات الدواء",
    ),
    "medicineName": MessageLookupByLibrary.simpleMessage("اسم الدواء"),
    "medicineNotificationBody": m1,
    "medicineNotificationTitle": MessageLookupByLibrary.simpleMessage(
      "تذكير بالدواء",
    ),
    "medicinePerformance": MessageLookupByLibrary.simpleMessage("أداء الأدوية"),
    "missed": MessageLookupByLibrary.simpleMessage("لم يتم التناول"),
    "monday": MessageLookupByLibrary.simpleMessage("الإثنين"),
    "morning": MessageLookupByLibrary.simpleMessage("الصباح"),
    "next": MessageLookupByLibrary.simpleMessage("التالي"),
    "night": MessageLookupByLibrary.simpleMessage("الليل"),
    "noDataAvailable": MessageLookupByLibrary.simpleMessage("لا توجد بيانات"),
    "noInstruction": MessageLookupByLibrary.simpleMessage("بدون تعليمات"),
    "noMedicinesYet": MessageLookupByLibrary.simpleMessage(
      "لا توجد أدوية حتى الآن",
    ),
    "noMedicinesYetDescription": MessageLookupByLibrary.simpleMessage(
      "لم تضف أي أدوية حتى الآن. أضف دواءك الأول لبدء متابعة جرعاتك.",
    ),
    "noPlannedEndDate": MessageLookupByLibrary.simpleMessage(
      "لا يوجد تاريخ انتهاء محدد",
    ),
    "notifications": MessageLookupByLibrary.simpleMessage("الإشعارات"),
    "onboardingPage1Subtitle": MessageLookupByLibrary.simpleMessage(
      "نظّم أدويتك وحدّد مواعيد جرعاتك\nبسهولة وفي مكان واحد.",
    ),
    "onboardingPage1Title": MessageLookupByLibrary.simpleMessage(
      "أضف أدويتك\nوحدّد مواعيدها",
    ),
    "onboardingPage2Subtitle": MessageLookupByLibrary.simpleMessage(
      "تصلك تنبيهات بمواعيد جرعاتك\nلتتذكّر تناول دوائك في الوقت المحدد.",
    ),
    "onboardingPage2Title": MessageLookupByLibrary.simpleMessage(
      "تلقَّ تذكيراتك\nفي الوقت المناسب",
    ),
    "onboardingPage3Subtitle": MessageLookupByLibrary.simpleMessage(
      "راجع سجل أدويتك وتابع مدى التزامك اليومي\nمن خلال ملخصات مرئية واضحة.",
    ),
    "onboardingPage3Title": MessageLookupByLibrary.simpleMessage(
      "تابع مدى التزامك بالعلاج",
    ),
    "onceDaily": MessageLookupByLibrary.simpleMessage("مرة واحدة يوميًا"),
    "ongoing": MessageLookupByLibrary.simpleMessage("مستمر"),
    "ongoingMedication": MessageLookupByLibrary.simpleMessage("دواء مستمر"),
    "pending": MessageLookupByLibrary.simpleMessage("قيد الانتظار"),
    "pleaseEnterAtLeastOneDose": MessageLookupByLibrary.simpleMessage(
      "يرجى إدخال جرعة واحدة على الأقل.",
    ),
    "pleaseEnterDoseAmount": MessageLookupByLibrary.simpleMessage(
      "من فضلك أدخل مقدار الجرعة",
    ),
    "pleaseEnterMedicineName": MessageLookupByLibrary.simpleMessage(
      "من فضلك أدخل اسم الدواء",
    ),
    "pleaseEnterValidDose": MessageLookupByLibrary.simpleMessage(
      "من فضلك أدخل جرعة صحيحة",
    ),
    "pleaseSelectAllDoseTimes": MessageLookupByLibrary.simpleMessage(
      "يرجى تحديد وقت لكل جرعة.",
    ),
    "pleaseSelectAtLeastOneDay": MessageLookupByLibrary.simpleMessage(
      "يرجى اختيار يوم واحد على الأقل",
    ),
    "pleaseSetDoseForAllSelectedDays": MessageLookupByLibrary.simpleMessage(
      "يرجى تحديد جرعة لكل الأيام المختارة.",
    ),
    "privacyPolicy": MessageLookupByLibrary.simpleMessage("سياسة الخصوصية"),
    "rateApp": MessageLookupByLibrary.simpleMessage("قيّم التطبيق"),
    "readPrivacyPolicy": MessageLookupByLibrary.simpleMessage(
      "اقرأ سياسة الخصوصية",
    ),
    "receiveReminders": MessageLookupByLibrary.simpleMessage(
      "استقبل تذكيرات بمواعيد جرعاتك",
    ),
    "reminderSound": MessageLookupByLibrary.simpleMessage("صوت التذكير"),
    "reminderTime": MessageLookupByLibrary.simpleMessage("أوقات التذكير"),
    "reminders": MessageLookupByLibrary.simpleMessage("التذكيرات"),
    "requiredField": MessageLookupByLibrary.simpleMessage("مطلوب"),
    "sameDoseDescription": MessageLookupByLibrary.simpleMessage(
      "استخدام نفس الجرعة في جميع الأيام",
    ),
    "sameDoseEveryDay": MessageLookupByLibrary.simpleMessage(
      "نفس الجرعة كل يوم",
    ),
    "saturday": MessageLookupByLibrary.simpleMessage("السبت"),
    "saveChanges": MessageLookupByLibrary.simpleMessage("حفظ التعديلات"),
    "schedule": MessageLookupByLibrary.simpleMessage("الجدول الزمني"),
    "scheduleEveryDay": MessageLookupByLibrary.simpleMessage("كل يوم"),
    "scheduleInformation": MessageLookupByLibrary.simpleMessage(
      "معلومات الجدول",
    ),
    "selectedDays": MessageLookupByLibrary.simpleMessage("أيام محددة"),
    "setDoseForEachDay": MessageLookupByLibrary.simpleMessage(
      "أدخلي الجرعة لكل يوم",
    ),
    "settings": MessageLookupByLibrary.simpleMessage("الإعدادات"),
    "shareFeedback": MessageLookupByLibrary.simpleMessage("شاركنا رأيك"),
    "silent": MessageLookupByLibrary.simpleMessage("صامت"),
    "skip": MessageLookupByLibrary.simpleMessage("تخطي"),
    "splashTitle": MessageLookupByLibrary.simpleMessage(
      "رفيقك اليومي لتذكيرك بمواعيد أدويتك",
    ),
    "startDate": MessageLookupByLibrary.simpleMessage("تاريخ البدء"),
    "sunday": MessageLookupByLibrary.simpleMessage("الأحد"),
    "system": MessageLookupByLibrary.simpleMessage("حسب إعدادات الجهاز"),
    "taken": MessageLookupByLibrary.simpleMessage("تم التناول"),
    "theme": MessageLookupByLibrary.simpleMessage("السمة"),
    "thisWeek": MessageLookupByLibrary.simpleMessage("هذا الأسبوع"),
    "threeTimesDaily": MessageLookupByLibrary.simpleMessage("ثلاث مرات يوميًا"),
    "thursday": MessageLookupByLibrary.simpleMessage("الخميس"),
    "todaysAdherence": MessageLookupByLibrary.simpleMessage("الالتزام اليوم"),
    "todaysMedicines": MessageLookupByLibrary.simpleMessage("أدوية اليوم"),
    "tuesday": MessageLookupByLibrary.simpleMessage("الثلاثاء"),
    "twiceDaily": MessageLookupByLibrary.simpleMessage("مرتين يوميًا"),
    "upcoming": MessageLookupByLibrary.simpleMessage("قادمة"),
    "version": MessageLookupByLibrary.simpleMessage("الإصدار"),
    "wednesday": MessageLookupByLibrary.simpleMessage("الأربعاء"),
    "weeklyChart": MessageLookupByLibrary.simpleMessage(
      "الرسم البياني الأسبوعي",
    ),
    "withFood": MessageLookupByLibrary.simpleMessage("مع الطعام"),
  };
}
