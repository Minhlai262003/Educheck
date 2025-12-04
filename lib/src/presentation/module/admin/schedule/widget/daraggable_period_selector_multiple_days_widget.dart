import 'package:flutter/material.dart';

class DaraggablePeriodSelectorMultipleDaysWidget extends StatefulWidget {
  final int minPeriod;
  final int maxPeriod;
  final void Function(int from, int to) onChanged;

  final int? fromPeriod;
  final int? toPeriod;
  const DaraggablePeriodSelectorMultipleDaysWidget({
    super.key,
    this.minPeriod = 1,
    this.maxPeriod = 15,
    required this.onChanged,
    this.fromPeriod,
    this.toPeriod,
  });

  @override
  State<DaraggablePeriodSelectorMultipleDaysWidget> createState() =>
      _DaraggablePeriodSelectorMultipleDaysWidgetState();
}

class _DaraggablePeriodSelectorMultipleDaysWidgetState
    extends State<DaraggablePeriodSelectorMultipleDaysWidget> {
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
  void didUpdateWidget(
    covariant DaraggablePeriodSelectorMultipleDaysWidget oldWidget,
  ) {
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
    return _buildPeriodSelector();
  }

  Wrap _buildPeriodSelector() {
    return Wrap(
      spacing: 8,
      children:
          periods.asMap().entries.map((entry) {
            final index = entry.key;
            final period = entry.value;

            final isSelected = _isSelected(index);

            return GestureDetector(
              onTap: () => _onSelect(index),
              child: Container(
                width: 40,
                height: 40,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: isSelected ? Colors.green : Colors.grey[300],
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  '$period',
                  style: TextStyle(
                    color: isSelected ? Colors.white : Colors.black,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            );
          }).toList(),
    );
  }
}
