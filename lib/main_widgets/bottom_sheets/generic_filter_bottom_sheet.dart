// import 'package:easy_localization/easy_localization.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:hi_net_hr/helper/styles.dart';
// import 'package:hi_net_hr/helper/text_styles.dart';
// import 'package:hi_net_hr/helper/theme_provider.dart';
// import 'package:hi_net_hr/main_models/select_option.dart';
// import 'package:hi_net_hr/main_widgets/custom_button.dart';
// import 'package:hi_net_hr/main_widgets/fields/single_select_input_field.dart';
// import 'package:hi_net_hr/navigation/custom_navigation.dart';
// import 'package:provider/provider.dart';
// import '../../helper/filter_definition.dart';
//
// typedef ApplyFiltersCallback = void Function(Map<String, dynamic> selectedFilters);
//
// class GenericFilterBottomSheet extends StatefulWidget {
//   final String title;
//   final List<FilterDefinition> filters;
//   final ApplyFiltersCallback onApply;
//   final Map<String, dynamic>? initialFilters;
//
//   const GenericFilterBottomSheet({
//     super.key,
//     required this.title,
//     required this.filters,
//     required this.onApply,
//     this.initialFilters,
//   });
//
//   @override
//   State<GenericFilterBottomSheet> createState() => _GenericFilterBottomSheetState();
// }
//
// class _GenericFilterBottomSheetState extends State<GenericFilterBottomSheet> {
//   Map<String, dynamic> _selectedFilters = {};
//   Map<String, String?> _selectedLinkDisplayValues = {};
//   bool _isSelectingLink = false;
//   FilterDefinition? _activeLinkFilter;
//
//   @override
//   void initState() {
//     super.initState();
//     if (widget.initialFilters != null) {
//       _selectedFilters = Map.from(widget.initialFilters!);
//       _populateInitialDisplayValues();
//     }
//   }
//
//   Future<void> _populateInitialDisplayValues() async {
//     Map<String, String?> initialDisplays = {};
//     if (widget.initialFilters == null) return;
//
//     for (var filterDef in widget.filters) {
//       if (filterDef.fieldType == 'Link' && filterDef.fieldName != null) {
//         final fieldName = filterDef.fieldName!;
//         final initialValue = widget.initialFilters![fieldName];
//         if (initialValue != null && initialValue is String && initialValue.isNotEmpty) {
//           initialDisplays[fieldName] = initialValue;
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
//   void _clearAllFilters() {
//     if (_selectedFilters.isNotEmpty || _selectedLinkDisplayValues.isNotEmpty) {
//       if (!mounted) return;
//       setState(() {
//         _selectedFilters = {};
//         _selectedLinkDisplayValues = {};
//       });
//     }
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
//                 _isSelectingLink ? "${tr("Select")} ${_activeLinkFilter?.displayLabel ?? ''}" : widget.title,
//                 style: AppTextStyles.w500.copyWith(fontSize: 16.sp, color: themeProvider.textColorTheme),
//                 overflow: TextOverflow.ellipsis,
//               ),
//             ),
//             if (!_isSelectingLink)
//               InkWell(
//                 onTap: () => CustomNavigator.pop(),
//                 borderRadius: BorderRadius.circular(20.r),
//                 child: Icon(Icons.clear, size: 22.sp, color: themeProvider.textColorTheme),
//               ),
//           ],
//         ),
//         SizedBox(height: 12.h),
//         Flexible(
//           child: AnimatedSwitcher(
//             duration:  Duration(milliseconds: 250),
//             transitionBuilder: (Widget child, Animation<double> animation) {
//               return FadeTransition(opacity: animation, child: child);
//             },
//             child: _isSelectingLink && _activeLinkFilter != null
//                 ? _buildSelectorContent(themeProvider)
//                 : _buildFilterListContent(themeProvider),
//           ),
//         ),
//         if (!_isSelectingLink)
//           Row(
//             children: [
//               Expanded(
//                 child: CustomButton(
//                   color: Colors.transparent,
//                   borderColor: Styles.PRIMARY_COLOR,
//                   txtColor: Styles.PRIMARY_COLOR,
//                   text: tr("Clear"),
//                   onTap: _clearAllFilters,
//                 ),
//               ),
//               SizedBox(width: 16.w),
//               Expanded(
//                 child: CustomButton(
//                   text: tr("Apply Changes"),
//                   onTap: _applyFiltersAndPop,
//                 ),
//               ),
//             ],
//           ),
//         SizedBox(height: MediaQuery.of(context).padding.bottom > 0 ? 0 : 10.h),
//       ],
//     );
//   }
//
//   Widget _buildFilterListContent(ThemeProvider themeProvider) {
//     return KeyedSubtree(
//       key: ValueKey('FilterListContent_${widget.title}'),
//       child: (widget.filters.isEmpty) ? Center(
//         child: Padding(
//           padding: EdgeInsets.symmetric(vertical: 30.h, horizontal: 16.w),
//           child: Text(tr("No filters available."), textAlign: TextAlign.center),
//         ),
//       ) : ListView.separated(
//         shrinkWrap: true,
//         itemCount: widget.filters.length,
//         separatorBuilder: (context, index) => SizedBox(height: 16.h),
//         itemBuilder: (context, index) {
//           return _buildFilterField(widget.filters[index], themeProvider);
//         },
//       ),
//     );
//   }
//
//   Widget _buildSelectorContent(ThemeProvider themeProvider) {
//     if (_activeLinkFilter == null) {
//       return SizedBox.shrink(key: ValueKey('SelectorPlaceholder_${widget.title}'));
//     }
//
//     final fieldName = _activeLinkFilter!.fieldName!;
//     final doctype = _activeLinkFilter!.linkedDoctype;
//
//     if (doctype == null || doctype.isEmpty) {
//       return KeyedSubtree(
//         key: ValueKey('LinkSelectorError_${widget.title}_$fieldName'),
//         child: Center(
//           child: Padding(
//             padding: EdgeInsets.all(20.h),
//             child: Column(
//               mainAxisSize: MainAxisSize.min,
//               children: [
//                 Icon(Icons.error_outline, color: Colors.red, size: 40),
//                 SizedBox(height: 10.h),
//                 Text(
//                   tr("Configuration Error for") + " '${_activeLinkFilter!.displayLabel}'",
//                   textAlign: TextAlign.center,
//                   style: TextStyle(color: Colors.red[700]),
//                 ),
//                 SizedBox(height: 20.h),
//                 ElevatedButton(onPressed: _goBackToFilterList, child: Text(tr("Back")))
//               ],
//             ),
//           ),
//         ),
//       );
//     }
//
//     return KeyedSubtree(
//       key: ValueKey('InlineLinkSelector_${widget.title}_$fieldName'),
//       child: InlineLinkSelector(
//         doctype: doctype,
//         currentValue: _selectedFilters[fieldName],
//         themeProvider: themeProvider,
//         onSelected: (selectedItem) {
//           final selectedName = selectedItem['name'] as String?;
//           final selectedDisplay = selectedItem['display'] as String?;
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
//   Widget _buildFilterField(FilterDefinition filter, ThemeProvider themeProvider) {
//     final fieldName = filter.fieldName;
//     final fieldLabel = filter.displayLabel;
//
//     if (fieldName == null || fieldName.isEmpty) {
//       return _buildUnsupportedField(filter, themeProvider, tr('Configuration Error'));
//     }
//
//     if (filter.fieldType == 'Select') {
//       return _buildSelectField(filter, fieldName, fieldLabel, themeProvider);
//     }
//     else if (filter.fieldType == 'Link') {
//       return _buildLinkFieldTrigger(filter, fieldName, fieldLabel, themeProvider);
//     }
//     else {
//       return _buildUnsupportedField(filter, themeProvider, tr("Unsupported type:") + " ${filter.fieldType ?? 'N/A'}");
//     }
//   }
//
//   Widget _buildSelectField(FilterDefinition filter, String fieldName, String fieldLabel, ThemeProvider themeProvider) {
//     final options = filter.fieldOptions?.map((e) => e.toString()).toList() ?? [];
//     final valueSet = options.toSet().map((o) => SelectOption(o, o)).toList();
//     final currentSelectedValue = _selectedFilters[fieldName];
//     SelectOption? initialSelection;
//
//     if (currentSelectedValue != null) {
//       try {
//         initialSelection = valueSet.firstWhere(
//               (so) => so.value == currentSelectedValue,
//         );
//       } on StateError {
//         WidgetsBinding.instance.addPostFrameCallback((_) {
//           if(mounted) {
//             if (_selectedFilters[fieldName] == currentSelectedValue) {
//               setState(() {
//                 _selectedFilters.remove(fieldName);
//               });
//             }
//           }
//         });
//         initialSelection = null;
//       }
//     }
//
//     return SingleSelectInputField(
//       key: ValueKey('select_field_${widget.title}_${fieldName}_${currentSelectedValue ?? 'null'}'),
//       labelText: fieldLabel,
//       hintText: "${tr("Select")} $fieldLabel",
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
//       withBottomPadding: true,
//     );
//   }
//
//   Widget _buildLinkFieldTrigger(FilterDefinition filter, String fieldName, String fieldLabel, ThemeProvider themeProvider) {
//     final linkedDoctype = filter.linkedDoctype;
//
//     if (linkedDoctype == null || linkedDoctype.isEmpty) {
//       return _buildUnsupportedField(filter, themeProvider, tr("Configuration Error"));
//     }
//
//     final currentActualValue = _selectedFilters[fieldName];
//     final currentDisplayValue = _selectedLinkDisplayValues[fieldName] ?? currentActualValue;
//     SelectOption? initialDisplayOption;
//
//     if (currentActualValue != null) {
//       initialDisplayOption = SelectOption(currentDisplayValue ?? currentActualValue.toString(), currentActualValue);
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
//           key: ValueKey('link_trigger_${widget.title}_${fieldName}_${currentActualValue ?? 'null'}_${currentDisplayValue ?? 'null'}'),
//           labelText: fieldLabel,
//           hintText: "${tr("Select")} $fieldLabel",
//           color: themeProvider.cardThem,
//           borderColor: Styles.BORDER_COLOR,
//           initialValue: initialDisplayOption,
//           valueSet:  [],
//           onChange: null,
//           showDropIcon: true,
//           withBottomPadding: true,
//         ),
//       ),
//     );
//   }
//
//   Widget _buildUnsupportedField(FilterDefinition filter, ThemeProvider themeProvider, String message) {
//     return SizedBox(height: 0.1.h,);
//   }
//
//   void _applyFiltersAndPop() {
//     final filtersToApply = Map<String, dynamic>.from(_selectedFilters)
//       ..removeWhere((key, value) => value == null || (value is String && value.isEmpty));
//
//     widget.onApply(filtersToApply);
//     CustomNavigator.pop();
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