// import 'package:easy_localization/easy_localization.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:hi_net_hr/main_widgets/fields/date_input_field.dart';
// import 'package:hi_net_hr/main_widgets/fields/text_input_field.dart';
// import 'package:provider/provider.dart';
// import '../../helper/filter_definition.dart';
// import '../../helper/styles.dart';
// import '../../helper/text_styles.dart';
// import '../../helper/theme_provider.dart';
// import '../../main_models/select_option.dart';
// import '../../navigation/custom_navigation.dart';
// import '../custom_button.dart';
// import '../fields/single_select_input_field.dart';
//
// typedef ApplyFiltersCallback2 = void Function(Map<String, dynamic> selectedFilters);
//
// class GenericReportFilterBottomSheet extends StatefulWidget {
//   final String title;
//   final List<ReportFilterDefinition> filters;
//   final ApplyFiltersCallback2 onApply;
//   final Map<String, dynamic>? initialFilters;
//
//   const GenericReportFilterBottomSheet({
//     super.key,
//     required this.title,
//     required this.filters,
//     required this.onApply,
//     this.initialFilters,
//   });
//
//   @override
//   State<GenericReportFilterBottomSheet> createState() => _GenericReportFilterBottomSheetState();
// }
//
// class _GenericReportFilterBottomSheetState extends State<GenericReportFilterBottomSheet> {
//   Map<String, dynamic> _selectedFilters = {};
//   Map<String, String?> _selectedLinkDisplayValues = {};
//   Map<String, TextEditingController> _textControllers = {};
//   bool _isSelectingLink = false;
//   ReportFilterDefinition? _activeLinkFilter;
//
//   @override
//   void initState() {
//     super.initState();
//     if (widget.initialFilters != null) {
//       _selectedFilters = Map.from(widget.initialFilters!);
//     }
//
//     for (var filterDef in widget.filters) {
//       final fieldName = filterDef.fieldName;
//       if (fieldName != null) {
//         if (!_selectedFilters.containsKey(fieldName) && filterDef.defaultValue != null) {
//           _selectedFilters[fieldName] = filterDef.defaultValue;
//         } else if (filterDef.fieldType == 'Checkbox' && !_selectedFilters.containsKey(fieldName)) {
//           _selectedFilters[fieldName] = filterDef.defaultValue ?? false;
//         }
//         if (filterDef.fieldType == 'Text' || filterDef.fieldType == 'TextArea') {
//           _textControllers[fieldName] = TextEditingController(
//               text: _selectedFilters[fieldName]?.toString() ?? filterDef.defaultValue?.toString() ?? ''
//           );
//         }
//       }
//     }
//     _populateInitialDisplayValues();
//   }
//
//   @override
//   void dispose() {
//     _textControllers.forEach((_, controller) => controller.dispose());
//     super.dispose();
//   }
//
//   Future<void> _populateInitialDisplayValues() async {
//     Map<String, String?> initialDisplays = {};
//     final sourceFilters = _selectedFilters.isNotEmpty ? _selectedFilters : widget.initialFilters;
//
//     if (sourceFilters == null) return;
//
//     for (var filterDef in widget.filters) {
//       if (filterDef.fieldType == 'Link' && filterDef.fieldName != null && filterDef.linkedDoctype != null) {
//         final fieldName = filterDef.fieldName!;
//         final initialValue = sourceFilters[fieldName];
//         if (initialValue != null && initialValue is String && initialValue.isNotEmpty) {
//           final displayName = await _fetchLinkDisplayName(filterDef.linkedDoctype!, initialValue);
//           initialDisplays[fieldName] = displayName ?? initialValue;
//         }
//       }
//     }
//     if (mounted) {
//       setState(() {
//         _selectedLinkDisplayValues = initialDisplays;
//       });
//     }
//   }
//
//   Future<String?> _fetchLinkDisplayName(String doctype, String value) async {
//     // هذا هو المكان الذي يجب أن تستدعي فيه الـ API (مثلاً SearchRepo.searchLink)
//     // للبحث عن الـ 'value' (الذي هو ID) في الـ 'doctype' المحدد
//     // وإرجاع حقل اسم العرض المناسب.
//     // مثال مبسط:
//     print("Fetching display name for $doctype with value: $value");
//     // try {
//     //   final results = await SearchRepo.searchLink(
//     //       doctype: doctype,
//     //       query: value, //  البحث بالـ ID مباشرة
//     //       searchFields: ['name'] // افترض أن 'name' هو حقل الـ ID
//     //   );
//     //   if (results != null && results.isNotEmpty) {
//     //     final matchedResult = results.firstWhere((r) => r['name'] == value, orElse: () => results.first);
//     //     // افترض أن هناك حقل عرض مثل 'item_name', 'customer_name', أو 'title'
//     //     // أو استخدم 'name' إذا لم يكن هناك حقل عرض مخصص
//     //     return matchedResult['display_name'] ?? matchedResult[doctype.toLowerCase()+'_name'] ?? matchedResult['name'] ?? value;
//     //   }
//     // } catch (e) {
//     //   print("Error fetching display name for $doctype ($value): $e");
//     // }
//     return value;
//   }
//
//   void _clearAllFilters() {
//     if (!mounted) return;
//     setState(() {
//       Map<String, dynamic> newSelectedFilters = {};
//       _textControllers.forEach((fieldName, controller) {
//         controller.clear();
//         final filterDef = widget.filters.firstWhere((f) => f.fieldName == fieldName,
//             orElse: () => ReportFilterDefinition(fieldName: null, fieldType: 'Unknown'));
//         if (filterDef.defaultValue != null) {
//           newSelectedFilters[fieldName] = filterDef.defaultValue;
//           if (filterDef.fieldType == 'Text' || filterDef.fieldType == 'TextArea') {
//             controller.text = filterDef.defaultValue.toString();
//           }
//         } else if (filterDef.fieldType == 'Checkbox') {
//           newSelectedFilters[fieldName] = false;
//         }
//       });
//       _selectedFilters = newSelectedFilters;
//       _selectedLinkDisplayValues = {};
//       for (var filterDef in widget.filters) {
//         if (filterDef.fieldName != null && !_selectedFilters.containsKey(filterDef.fieldName!)) {
//           if (filterDef.defaultValue != null) {
//             _selectedFilters[filterDef.fieldName!] = filterDef.defaultValue;
//           } else if (filterDef.fieldType == 'Checkbox') {
//             _selectedFilters[filterDef.fieldName!] = false;
//           }
//         }
//       }
//     });
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final themeProvider = Provider.of<ThemeProvider>(context);
//
//     return Column(
//       mainAxisSize: MainAxisSize.min,
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Row(
//           children: [
//             if (_isSelectingLink)
//               InkWell(
//                 onTap: _goBackToFilterList,
//                 borderRadius: BorderRadius.circular(20.r),
//                 child: Padding(
//                   padding:  EdgeInsetsDirectional.only(end: 12.w, top: 4.h, bottom: 4.h, start: 4.w),
//                   child: Icon(Icons.arrow_back_ios, size: 18.sp, color: themeProvider.textColorTheme),
//                 ),
//               ),
//             Expanded(
//               child: Text(
//                 _isSelectingLink ? "${tr("Select")} ${tr(_activeLinkFilter?.displayLabel ?? '')}" : tr(widget.title),
//                 style: AppTextStyles.w500.copyWith(fontSize: 16.sp, color: themeProvider.textColorTheme),
//                 overflow: TextOverflow.ellipsis,
//               ),
//             ),
//             if (!_isSelectingLink)
//               InkWell(
//                 onTap: () => CustomNavigator.pop(),
//                 borderRadius: BorderRadius.circular(20.r),
//                 child: Icon(Icons.clear, size: 22.sp, color: themeProvider.textColorTheme),),],
//         ),
//         SizedBox(height: 12.h),
//         Flexible(
//           child: AnimatedSwitcher(
//             duration:  const Duration(milliseconds: 250),
//             transitionBuilder: (Widget child, Animation<double> animation) {
//               return FadeTransition(opacity: animation, child: child);
//             },
//             child: _isSelectingLink && _activeLinkFilter != null ? _buildSelectorContent(themeProvider) : _buildFilterListContent(themeProvider),
//           ),
//         ),
//         if (!_isSelectingLink)
//           Padding( // Add padding around buttons
//             padding: EdgeInsets.only(top: 16.h, bottom: MediaQuery.of(context).padding.bottom > 0 ? 0 : 8.h),
//             child: Row(
//               children: [
//                 Expanded(
//                   child: CustomButton(
//                     height: 45.h,
//                     color: Colors.transparent,
//                     borderColor: Styles.PRIMARY_COLOR,
//                     txtColor: Styles.PRIMARY_COLOR,
//                     text: tr("Clear"),
//                     onTap: _clearAllFilters,
//                   ),
//                 ),
//                 SizedBox(width: 16.w),
//                 Expanded(
//                   child: CustomButton(height: 45.h, text: tr("Apply Changes"), onTap: _applyFiltersAndPop,),
//                 ),],),),],);
//   }
//
//   Widget _buildFilterListContent(ThemeProvider themeProvider) {
//     return KeyedSubtree(
//       key: ValueKey('FilterListContent_${widget.title}'),
//       child: (widget.filters.isEmpty) ? Center(
//         child: Padding(
//           padding: EdgeInsets.symmetric(vertical: 30.h),
//           child: Text(tr("No filters available."), textAlign: TextAlign.center, style: TextStyle(color: themeProvider.textColorTheme)),
//         ),
//       ) : ListView.separated(
//         shrinkWrap: true,physics:  AlwaysScrollableScrollPhysics(),
//         padding: EdgeInsets.only(bottom: 16.h), itemCount: widget.filters.length,
//         separatorBuilder: (context, index) => SizedBox(height: 16.h),
//         itemBuilder: (context, index) {
//           if (widget.filters[index].fieldType == 'Hidden') {
//             return const SizedBox.shrink();
//           }
//           return _buildFilterField(widget.filters[index], themeProvider);
//         },
//       ),);
//   }
//
//   Widget _buildSelectorContent(ThemeProvider themeProvider) {
//     if (_activeLinkFilter == null) {
//       return SizedBox.shrink(key: ValueKey('SelectorPlaceholder_${widget.title}'));
//     }
//     final fieldName = _activeLinkFilter!.fieldName!;
//     final doctype = _activeLinkFilter!.linkedDoctype;
//     if (doctype == null || doctype.isEmpty) {
//       return KeyedSubtree(key: ValueKey('LinkSelectorError_${widget.title}_$fieldName'),child: Center());
//     }
//
//     return KeyedSubtree(
//       key: ValueKey('InlineLinkSelector_${widget.title}_$fieldName'),
//       child: InlineLinkSelector(
//         doctype: doctype,
//         currentValue: _selectedFilters[fieldName]?.toString(),
//         themeProvider: themeProvider,
//         onSelected: (selectedItem) {
//           final selectedName = selectedItem['name'] as String?;
//           final selectedDisplay = selectedItem['display_name'] ??selectedItem[doctype.toLowerCase() + '_name'] ??
//               selectedItem['title'] ?? selectedName;
//           if (selectedName != null) {
//             if (!mounted) return;
//             setState(() {
//               _selectedFilters[fieldName] = selectedName;
//               _selectedLinkDisplayValues[fieldName] = selectedDisplay ?? selectedName;
//               _goBackToFilterList();
//             });
//           }
//         },
//         onCancel: _goBackToFilterList,
//         onClear: () {
//           if (!mounted) return;
//           setState(() {
//             _selectedFilters.remove(fieldName);
//             _selectedLinkDisplayValues.remove(fieldName);
//             _goBackToFilterList();
//           });
//         },
//       ),
//     );
//   }
//
//   Widget _buildFilterField(ReportFilterDefinition filter, ThemeProvider themeProvider) {
//     final fieldName = filter.fieldName;
//     final fieldLabel = tr(filter.displayLabel);
//
//     if (fieldName == null || fieldName.isEmpty) {
//       return _buildUnsupportedField(filter, themeProvider, tr('Configuration Error: Missing fieldName'));
//     }
//
//     switch (filter.fieldType) {
//       case 'Select':
//         return _buildSelectField(filter, fieldName, fieldLabel, themeProvider);
//       case 'Link':
//         return _buildLinkFieldTrigger(filter, fieldName, fieldLabel, themeProvider);
//       case 'Date':
//         return _buildDateField(filter, fieldName, fieldLabel, themeProvider);
//       case 'Checkbox':
//         return _buildCheckboxField(filter, fieldName, fieldLabel, themeProvider);
//       case 'Text':
//       case 'TextArea':
//         return _buildTextField(filter, fieldName, fieldLabel, themeProvider);
//       case 'Hidden':
//         return const SizedBox.shrink();
//       default:
//         return _buildUnsupportedField(filter, themeProvider, "${tr("Unsupported filter type:")} ${filter.fieldType ?? 'N/A'}");
//     }
//   }
//
//   Widget _buildTextField(ReportFilterDefinition filter, String fieldName, String fieldLabel, ThemeProvider themeProvider) {
//     _textControllers[fieldName] ??= TextEditingController(text: _selectedFilters[fieldName]?.toString() ?? filter.defaultValue?.toString() ?? '');
//
//     return TextInputField(
//       key: ValueKey('text_field_${widget.title}_${fieldName}'),
//       labelText: fieldLabel,
//       controller: _textControllers[fieldName],
//       hintText: tr(filter.hintText ?? "${tr("Enter")} $fieldLabel"),
//       color: themeProvider.cardThem,
//       borderColor: Styles.BORDER_COLOR,
//       withBottomPadding: false,
//       maxLines: filter.fieldType == 'TextArea' ? 3 : 1,
//     );
//   }
//
//   Widget _buildSelectField(ReportFilterDefinition filter, String fieldName, String fieldLabel, ThemeProvider themeProvider) {
//     final List<SelectOption> valueSet = (filter.fieldOptions ?? []).map((opt) {
//       if (opt is Map<String, String>) {
//         return SelectOption(tr(opt['label'] ?? opt['value']!), opt['value']!);
//       } else if (opt is String) {
//         return SelectOption(tr(opt), opt);
//       }
//       return SelectOption(tr(opt.toString()), opt.toString());
//     }).toList();
//
//     dynamic currentSelectedValue = _selectedFilters[fieldName];
//     SelectOption? initialSelection;
//
//     if (currentSelectedValue != null) {
//       try {
//         initialSelection = valueSet.firstWhere(
//               (so) => so.value.toString() == currentSelectedValue.toString(),
//         );
//       } on StateError { initialSelection = null; }
//     } else if (filter.defaultValue != null) {
//       try {
//         initialSelection = valueSet.firstWhere(
//               (so) => so.value.toString() == filter.defaultValue.toString(),
//         );
//       } on StateError { initialSelection = null;}
//     }
//
//     return SingleSelectInputField(
//       key: ValueKey('select_field_${widget.title}_${fieldName}_${initialSelection?.value ?? 'null'}'),
//       labelText: fieldLabel,
//       hintText: tr(filter.hintText ?? "${tr("Select")} $fieldLabel"),
//       color: themeProvider.cardThem,
//       borderColor: Styles.BORDER_COLOR,
//       valueSet: valueSet,
//       initialValue: initialSelection,
//       onChange: (selectedOption) {
//         if (!mounted) return;
//         setState(() {
//           if (selectedOption == null) {
//             _selectedFilters.remove(fieldName);
//           } else {
//             _selectedFilters[fieldName] = selectedOption.value;
//           }
//           _selectedLinkDisplayValues.remove(fieldName);
//         });
//       },
//       withBottomPadding: false, // تم التحكم به في ListView.separated
//     );
//   }
//
//   Widget _buildLinkFieldTrigger(ReportFilterDefinition filter, String fieldName, String fieldLabel, ThemeProvider themeProvider) {
//     final linkedDoctype = filter.linkedDoctype;
//     if (linkedDoctype == null || linkedDoctype.isEmpty) {
//       return _buildUnsupportedField(filter, themeProvider, "${tr("Configuration Error for Link:")} ${tr("Missing Doctype")}");
//     }
//
//     final currentActualValue = _selectedFilters[fieldName];
//     final currentDisplayValue = _selectedLinkDisplayValues[fieldName] ?? currentActualValue?.toString();
//     SelectOption? initialDisplayOption;
//
//     if (currentActualValue != null) {
//       initialDisplayOption = SelectOption(currentDisplayValue ?? currentActualValue.toString(), currentActualValue.toString());
//     }
//
//     return GestureDetector(
//       onTap: () {
//         if (!mounted) return;
//         setState(() {
//           _activeLinkFilter = filter;
//           _isSelectingLink = true;
//         });
//       },
//       child: AbsorbPointer(
//         child: SingleSelectInputField(
//           key: ValueKey('link_trigger_${widget.title}_${fieldName}_${initialDisplayOption?.value ?? 'null'}'),
//           labelText: fieldLabel,
//           hintText: tr(filter.hintText ?? "${tr("Select")} $fieldLabel"),
//           color: themeProvider.cardThem,
//           borderColor: Styles.BORDER_COLOR,
//           initialValue: initialDisplayOption,
//           valueSet: const [], onChange: null, showDropIcon: true, withBottomPadding: false,
//         ),
//       ),
//     );
//   }
//
//   Widget _buildDateField(ReportFilterDefinition filter, String fieldName, String fieldLabel, ThemeProvider themeProvider) {
//     DateTime? currentDateValue;
//     final dynamic storedValue = _selectedFilters[fieldName];
//     final dynamic defaultValue = filter.defaultValue;
//     if (storedValue is String && storedValue.isNotEmpty) {
//       currentDateValue = DateTime.tryParse(storedValue);
//     } else if (storedValue is DateTime) {
//       currentDateValue = storedValue;
//     }
//
//     if (currentDateValue == null && defaultValue != null) {
//       if (defaultValue is String && defaultValue.isNotEmpty) {
//         currentDateValue = DateTime.tryParse(defaultValue);
//       } else if (defaultValue is DateTime) {
//         currentDateValue = defaultValue;
//       }
//     }
//
//     return DateInputField(
//       key: ValueKey('date_field_${widget.title}_$fieldName'),
//       labelText: fieldLabel,
//       hintText: tr(filter.hintText ?? "${tr("Select")} $fieldLabel"),
//       initialValue: currentDateValue,
//       color: themeProvider.cardThem,
//       borderColor: Styles.BORDER_COLOR,
//       withBottomPadding: false,
//       suffixIcon: Image.asset("assets/images/calendar.png", height: 20.h, width: 20.w, color: themeProvider.textColorTheme.withOpacity(0.6)),
//       onChange: (newDate) {
//         if (!mounted) return;
//         setState(() {
//           _selectedFilters[fieldName] = newDate != null ? DateFormat('yyyy-MM-dd').format(newDate) : null;
//         });
//       },
//     );
//   }
//
//   Widget _buildCheckboxField(ReportFilterDefinition filter, String fieldName, String fieldLabel, ThemeProvider themeProvider) {
//     bool currentValue = false;
//     final dynamic storedValue = _selectedFilters[fieldName];
//     final dynamic defaultValue = filter.defaultValue;
//
//     if (storedValue != null) {
//       currentValue = (storedValue == '1' || storedValue == 1 || storedValue == true);
//     } else if (defaultValue != null) {currentValue = (defaultValue == '1' || defaultValue == 1 || defaultValue == true);}
//
//     return Padding(
//       padding: EdgeInsets.symmetric(vertical: 0.h),
//       child: InkWell(
//         onTap: () {
//           if (!mounted) return;
//           setState(() {
//             _selectedFilters[fieldName] = !currentValue;
//           });
//         },
//         child: Row(
//           children: [
//             Checkbox(
//               value: currentValue,
//               onChanged: (newValue) {
//                 if (!mounted) return;
//                 setState(() {
//                   _selectedFilters[fieldName] = newValue ?? false;
//                 });
//               },
//               activeColor: Styles.PRIMARY_COLOR,
//               checkColor: Colors.white,
//               side: BorderSide(color: themeProvider.textColorTheme.withOpacity(0.6)),
//             ),
//             SizedBox(width: 10.w),
//             Expanded(child: Text(fieldLabel,
//                   style: AppTextStyles.w400.copyWith(fontSize: 13.sp, color: themeProvider.textColorTheme)),),
//           ],),),);
//   }
//
//   Widget _buildUnsupportedField(ReportFilterDefinition filter, ThemeProvider themeProvider, String message) {
//     return Padding(
//       padding: EdgeInsets.symmetric(vertical: 8.h),
//       child: Text("$message: ${tr(filter.displayLabel)} (${filter.fieldType})", style: TextStyle(color: Colors.orange[700], fontSize: 12.sp)),
//     );
//   }
//
//   void _applyFiltersAndPop() {
//     _textControllers.forEach((fieldName, controller) {
//       if (controller.text.trim().isNotEmpty) {
//         _selectedFilters[fieldName] = controller.text.trim();
//       } else {
//         final filterDef = widget.filters.firstWhere((f) => f.fieldName == fieldName,
//             orElse: () => ReportFilterDefinition(fieldName: null, fieldType: 'Unknown')); // Fallback
//         if (filterDef.defaultValue != null && filterDef.defaultValue.toString().isNotEmpty) {
//           _selectedFilters[fieldName] = filterDef.defaultValue;
//         } else {
//           _selectedFilters.remove(fieldName);
//         }
//       }
//     });
//
//     final Map<String, dynamic> filtersToApply = Map.from(_selectedFilters);
//
//     filtersToApply.updateAll((key, value) {
//       final filterDef = widget.filters.firstWhere((f) => f.fieldName == key,
//           orElse: () => ReportFilterDefinition(fieldName: null, fieldType: 'Unknown'));
//
//       if (filterDef.fieldType == 'Checkbox') {
//         return (value == true || value == '1' || value == 1) ? 1 : 0;
//       }
//       if (value is DateTime) {
//         return DateFormat('yyyy-MM-dd').format(value);
//       }
//       return value;
//     });
//
//     final Map<String, dynamic> finalFiltersToApply = {};
//     filtersToApply.forEach((key, value) {
//       final filterDef = widget.filters.firstWhere((f) => f.fieldName == key, orElse: () => ReportFilterDefinition(fieldName: null, fieldType: 'Unknown'));
//       if (value != null && value.toString().isNotEmpty) {
//         finalFiltersToApply[key] = value;
//       } else if (filterDef.isMandatory == true) {
//         finalFiltersToApply[key] = value;
//       } else if (filterDef.fieldType == 'Checkbox') {
//         finalFiltersToApply[key] = value;
//       }
//     });
//
//     print("GenericReportFilterBottomSheet: Applying filters: $finalFiltersToApply");
//     widget.onApply(finalFiltersToApply);
//   }
//
//   void _goBackToFilterList() {
//     if (mounted) {
//       setState(() {
//         _isSelectingLink = false;
//         _activeLinkFilter = null;
//       });
//     }
//   }
// }