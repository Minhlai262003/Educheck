import 'package:educheck_web/src/domain/entities/base_entity.dart';
import 'package:educheck_web/src/presentation/module/admin/base_widget/waiting_data_widget.dart';
import 'package:educheck_web/src/presentation/module/admin/schedule/schedule_bloc.dart';
import 'package:flutter/material.dart';

class DraggablePeriodSelector extends StatefulWidget {
  final int minPeriod;
  final int maxPeriod;
  final void Function(int from, int to) onChanged;

  final int? fromPeriod;
  final int? toPeriod;
  final ScheduleBloc scheduleBloc;
  const DraggablePeriodSelector({
    super.key,
    this.minPeriod = 1,
    this.maxPeriod = 15,
    required this.onChanged,
    this.fromPeriod,
    this.toPeriod,
    required this.scheduleBloc,
  });

  @override
  State<DraggablePeriodSelector> createState() =>
      _DraggablePeriodSelectorState();
}

class _DraggablePeriodSelectorState extends State<DraggablePeriodSelector> {
  int? startIndex;
  int? endIndex;

  List<int> get periods => List.generate(
    widget.maxPeriod - widget.minPeriod + 1,
    (index) => widget.minPeriod + index,
  );

  @override
  void initState() {
    super.initState();
    _initializeSelection();
  }

  @override
  void didUpdateWidget(covariant DraggablePeriodSelector oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.fromPeriod != oldWidget.fromPeriod ||
        widget.toPeriod != oldWidget.toPeriod) {
      _initializeSelection();
    }
  }

  void _initializeSelection() {
    if (widget.fromPeriod != null && widget.toPeriod != null) {
      setState(() {
        int from = widget.fromPeriod! - widget.minPeriod;
        int to = widget.toPeriod! - widget.minPeriod;
        if (from > to) {
          final tmp = from;
          from = to;
          to = tmp;
        }
        startIndex = from;
        endIndex = to;
      });
    }
  }

  void _onSelect(int index) {
    setState(() {
      if (startIndex == null || endIndex != null) {
        startIndex = index;
        endIndex = null;
        widget.onChanged(index + widget.minPeriod, index + widget.minPeriod);
      } else {
        endIndex = index;
        int from = startIndex!;
        int to = endIndex!;
        if (from > to) {
          final tmp = from;
          from = to;
          to = tmp;
        }
        widget.onChanged(from + widget.minPeriod, to + widget.minPeriod);
      }
    });
  }

  bool _isSelected(int index) {
    if (startIndex == null) return false;
    if (endIndex == null) return index == startIndex;
    final from = startIndex!;
    final to = endIndex!;
    return index >= (from < to ? from : to) && index <= (from > to ? from : to);
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<BaseEntity<List<int>>>(
      stream: widget.scheduleBloc.listAvailablePeriodsStream,
      builder: (context, snapshot) {
        if (snapshot.hasData && snapshot.data!.data != null) {
          final availablePeriods = snapshot.data!.data!;
          if (availablePeriods.isEmpty) {
            return Center(
              child: Text(
                'No available periods',
                style: TextStyle(color: Colors.red),
              ),
            );
          }
          return _buildPeriodSelector(availablePeriods);
        } else if (snapshot.hasError) {
          return Center(
            child: Text(
              'Error: ${snapshot.error}',
              style: TextStyle(color: Colors.red),
            ),
          );
        } else {
          return Center(child: WaitingDataWidget());
        }
      },
    );
  }

  Wrap _buildPeriodSelector(List<int> availablePeriods) {
    return Wrap(
      spacing: 8,
      children:
          periods.asMap().entries.map((entry) {
            final index = entry.key;
            final period = entry.value;

            final isSelected = _isSelected(index);
            final isAvailable = availablePeriods.contains(period);

            return GestureDetector(
              onTap:
                  isAvailable ||
                          (widget.fromPeriod != null &&
                              widget.toPeriod != null &&
                              period >= widget.fromPeriod! &&
                              period <= widget.toPeriod!)
                      ? () => _onSelect(index)
                      : null,
              child: Container(
                width: 40,
                height: 40,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color:
                      isAvailable ||
                              (widget.fromPeriod != null &&
                                  widget.toPeriod != null &&
                                  period >= widget.fromPeriod! &&
                                  period <= widget.toPeriod!)
                          ? (isSelected ? Colors.green : Colors.grey[300])
                          : Colors.grey[200],
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: isAvailable ? Colors.black12 : Colors.grey,
                  ),
                ),
                child: Text(
                  '$period',
                  style: TextStyle(
                    color:
                        isAvailable ||
                                (widget.fromPeriod != null &&
                                    widget.toPeriod != null &&
                                    period >= widget.fromPeriod! &&
                                    period <= widget.toPeriod!)
                            ? (isSelected ? Colors.white : Colors.black)
                            : Colors.grey,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            );
          }).toList(),
    );
  }
}
