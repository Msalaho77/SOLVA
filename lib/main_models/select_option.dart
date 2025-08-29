import 'package:equatable/equatable.dart';

class SelectOption extends Equatable {
  final dynamic value;
  final String label;
  final String? subLabel;
  final int? id;

  const SelectOption(this.value, this.label, {this.subLabel, this.id});

  @override
  List<Object?> get props => [value, label, id];
}