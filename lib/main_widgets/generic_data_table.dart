import 'package:flutter/material.dart';
import 'package:solva/helper/theme_provider.dart';
import 'package:provider/provider.dart';
import 'package:solva/helper/styles.dart';

class GenericDataTable extends StatelessWidget {
  final List<DataColumn> columns;
  final List<DataRow> rows;
  final double? dataRowMinHeight;
  final double? dataRowMaxHeight;
  final double? headingRowHeight;

  const GenericDataTable({
    Key? key,
    required this.columns,
    required this.rows,
    this.dataRowMinHeight,
    this.dataRowMaxHeight,
    this.headingRowHeight,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeProvider>(
      builder: (context, themeProvider, child) {
        return SingleChildScrollView(
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: DataTable(
              showCheckboxColumn:false ,
              headingRowColor: WidgetStateProperty.all(Styles.GREY_COLOR.withOpacity(0.1)),
              dataRowColor: WidgetStateProperty.all(themeProvider.cardThem),
              dividerThickness: 0.5,
              horizontalMargin: 10,
              columnSpacing: 20,
              border: TableBorder.all(color: Styles.LIGHT_GREY_COLOR, width: 1),
              dataRowMinHeight: dataRowMinHeight,
              dataRowMaxHeight: dataRowMaxHeight,
              headingRowHeight: headingRowHeight,
              columns: columns,
              rows: rows,
            ),
          ),
        );
      },
    );
  }
}