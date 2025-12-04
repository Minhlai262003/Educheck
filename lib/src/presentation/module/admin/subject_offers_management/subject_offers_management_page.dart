import 'package:educheck_web/src/core/theme/app_colors.dart';
import 'package:educheck_web/src/core/theme/app_text_style.dart';
import 'package:educheck_web/src/core/utils/date_formatter.dart';
import 'package:educheck_web/src/domain/entities/base_entity.dart';
import 'package:educheck_web/src/domain/entities/paginated_entity.dart';
import 'package:educheck_web/src/domain/entities/subject_offers_entity.dart';
import 'package:educheck_web/src/presentation/module/admin/base_widget/notification_listener_widget.dart';
import 'package:educheck_web/src/presentation/module/admin/base_widget/pagination_widget.dart';
import 'package:educheck_web/src/presentation/module/admin/base_widget/row_content_widget.dart';
import 'package:educheck_web/src/presentation/module/admin/base_widget/row_title_widget.dart';
import 'package:educheck_web/src/presentation/module/admin/base_widget/title_page_widget.dart';
import 'package:educheck_web/src/presentation/module/admin/base_widget/waiting_data_widget.dart';
import 'package:educheck_web/src/presentation/module/admin/schedule/schedule_page.dart';
import 'package:educheck_web/src/presentation/module/admin/subject_offers_management/subject_offers_management_bloc.dart';
import 'package:educheck_web/src/presentation/module/admin/subject_offers_management/widget/create_and_update_subject_offer_widget.dart';
import 'package:educheck_web/src/presentation/module/admin/subject_offers_management/widget/search_subject_offer_widget.dart';
import 'package:educheck_web/src/setup_locator.dart';

import 'package:flutter/material.dart';

class SubjectOffersManagementPage extends StatefulWidget {
  const SubjectOffersManagementPage({super.key});

  @override
  State<SubjectOffersManagementPage> createState() =>
      _SubjectOffersManagementPageState();
}

class _SubjectOffersManagementPageState
    extends State<SubjectOffersManagementPage> {
  final ScrollController _controller = ScrollController();
  late SubjectOffersManagementBloc bloc;
  @override
  void initState() {
    super.initState();
    bloc = SubjectOffersManagementBloc(
      serviceLocator(),
      serviceLocator(),
      serviceLocator(),
      serviceLocator(),
      serviceLocator(),
      serviceLocator(),
      serviceLocator(),
      serviceLocator(),
      serviceLocator(),
    );
    bloc.initBloc();
  }

  @override
  void dispose() {
    super.dispose();
    bloc.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return RawScrollbar(
          controller: _controller,
          thumbVisibility: true,
          thickness: 10,
          radius: Radius.circular(8),
          thumbColor: Colors.grey,
          child: SingleChildScrollView(
            controller: _controller,
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: constraints.maxHeight),
              child: IntrinsicHeight(
                child: Container(
                  margin: EdgeInsets.fromLTRB(0, 15, 15, 0),
                  child: Stack(
                    children: [
                      Column(
                        children: [
                          TitlePageWidget(
                            nameTitle: "Subject Offers Management",
                            sizeWidth: constraints.maxWidth,
                          ),
                          SizedBox(height: 10),
                          Card(
                            color: AppColors.card,
                            child: Container(
                              margin: EdgeInsets.fromLTRB(10, 15, 15, 15),
                              child: Row(
                                mainAxisSize: MainAxisSize.max,
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  SearchSubjectOfferWidget(bloc: bloc),
                                  _buttonCreateSubjectOfferWidget(bloc),
                                ],
                              ),
                            ),
                          ),
                          SizedBox(height: 10),
                          Expanded(
                            child: Card(
                              color: AppColors.card,
                              child: Container(
                                margin: EdgeInsets.all(15),
                                child: Stack(
                                  children: [
                                    StreamBuilder<
                                      BaseEntity<
                                        PaginatedEntity<SubjectOffersEntity>
                                      >
                                    >(
                                      stream: bloc.listSubjectOfferStream,
                                      builder: (context, snapshot) {
                                        if (snapshot.connectionState ==
                                            ConnectionState.waiting) {
                                          return _stateTableWaitingWidget();
                                        } else if (snapshot.hasError) {
                                          return _stateTableErrorWidget(
                                            snapshot,
                                          );
                                        } else if (snapshot
                                                .data
                                                ?.data
                                                ?.data
                                                .isEmpty ??
                                            true) {
                                          return _stateTableEmptyData();
                                        } else {
                                          final offers = snapshot.data;
                                          final rows =
                                              offers?.data?.data
                                                  .asMap()
                                                  .entries
                                                  .map((entry) {
                                                    int index = entry.key;
                                                    var data = entry.value;
                                                    return _buildDataRow(
                                                      data,
                                                      bloc,
                                                      index,
                                                    );
                                                  })
                                                  .toList();
                                          return Table(
                                            border: TableBorder.all(),
                                            columnWidths:
                                                const <int, TableColumnWidth>{
                                                  0: FlexColumnWidth(),
                                                  1: FlexColumnWidth(),
                                                  2: FlexColumnWidth(),
                                                  3: FlexColumnWidth(),
                                                  4: FlexColumnWidth(),
                                                  5: FlexColumnWidth(),
                                                  6: FixedColumnWidth(140),
                                                },
                                            defaultVerticalAlignment:
                                                TableCellVerticalAlignment
                                                    .middle,
                                            children: <TableRow>[
                                              _rowTitle(),
                                              ...?rows,
                                            ],
                                          );
                                        }
                                      },
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          SizedBox(height: 10),
                          StreamBuilder<
                            BaseEntity<PaginatedEntity<SubjectOffersEntity>>
                          >(
                            stream: bloc.listSubjectOfferStream,
                            builder: (context, snapshot) {
                              if (snapshot.connectionState ==
                                  ConnectionState.waiting) {
                                return PaginationWidget(
                                  totalItems: 0,
                                  onPageChanged: (currentPage) {},
                                  itemsPerPage: 10,
                                  currentPage: 1,
                                );
                              } else if (snapshot.hasError) {
                                return PaginationWidget(
                                  totalItems: 0,
                                  onPageChanged: (currentPage) {},
                                  itemsPerPage: 10,
                                  currentPage: 1,
                                );
                              }
                              final item = snapshot.data?.data;
                              return PaginationWidget(
                                totalItems: item?.total ?? 0,
                                onPageChanged:
                                    (currentPage) => bloc
                                        .updatePageSubjectOffer(currentPage),
                                itemsPerPage: item?.perPage ?? 10,
                                currentPage: item?.currentPage ?? 1,
                              );
                            },
                          ),
                        ],
                      ),
                      NotificationListenerWidget(
                        notificationStream:
                            bloc.notificationDeleteSubjectOfferStream,
                        onNotificationShown: bloc.cleanNotificationStream,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Table _stateTableEmptyData() {
    return Table(
      border: TableBorder.all(),
      columnWidths: const <int, TableColumnWidth>{
        0: FlexColumnWidth(),
        1: FlexColumnWidth(),
        2: FlexColumnWidth(),
        3: FlexColumnWidth(),
        4: FlexColumnWidth(),
        5: FlexColumnWidth(),
        6: FixedColumnWidth(140),
      },
      defaultVerticalAlignment: TableCellVerticalAlignment.middle,
      children: <TableRow>[
        _rowTitle(),
        TableRow(
          children: [
            Center(child: Text('No Data')),
            Center(child: Text('No Data')),
            Center(child: Text('No Data')),
            Center(child: Text('No Data')),
            Center(child: Text('No Data')),
            Center(child: Text('No Data')),
            SizedBox.shrink(),
          ],
        ),
      ],
    );
  }

  Table _stateTableErrorWidget(
    AsyncSnapshot<BaseEntity<PaginatedEntity<SubjectOffersEntity>>> snapshot,
  ) {
    return Table(
      border: TableBorder.all(),
      columnWidths: const <int, TableColumnWidth>{
        0: FlexColumnWidth(),
        1: FlexColumnWidth(),
        2: FlexColumnWidth(),
        3: FlexColumnWidth(),
        4: FlexColumnWidth(),
        5: FlexColumnWidth(),
        6: FixedColumnWidth(140),
      },
      defaultVerticalAlignment: TableCellVerticalAlignment.middle,
      children: <TableRow>[
        _rowTitle(),
        TableRow(
          children: [
            Center(child: Text('Error: ${snapshot.error}')),
            Center(child: Text('Error: ${snapshot.error}')),
            Center(child: Text('Error: ${snapshot.error}')),
            Center(child: Text('Error: ${snapshot.error}')),
            Center(child: Text('Error: ${snapshot.error}')),
            Center(child: Text('Error: ${snapshot.error}')),
            SizedBox.shrink(),
          ],
        ),
      ],
    );
  }

  Table _stateTableWaitingWidget() {
    return Table(
      border: TableBorder.all(),
      columnWidths: const <int, TableColumnWidth>{
        0: FlexColumnWidth(),
        1: FlexColumnWidth(),
        2: FlexColumnWidth(),
        3: FlexColumnWidth(),
        4: FlexColumnWidth(),
        5: FlexColumnWidth(),
        6: FixedColumnWidth(140),
      },
      defaultVerticalAlignment: TableCellVerticalAlignment.middle,
      children: <TableRow>[
        _rowTitle(),
        TableRow(
          children: [
            WaitingDataWidget(),
            WaitingDataWidget(),
            WaitingDataWidget(),
            WaitingDataWidget(),
            WaitingDataWidget(),
            WaitingDataWidget(),
            WaitingDataWidget(),
          ],
        ),
      ],
    );
  }

  SizedBox _buttonCreateSubjectOfferWidget(SubjectOffersManagementBloc bloc) {
    return SizedBox(
      height: 48,
      child: ElevatedButton.icon(
        onPressed: () {
          showDialog(
            context: context,
            builder:
                (context) => CreateAndUpdateSubjectOfferWidget(
                  bloc: bloc,
                  subjectOffer: null,
                ),
          ).then((value) async {
            if (value == true) {
              await Future.delayed(Duration(milliseconds: 1000));
              await bloc.fetchSubjectOfferData();
            }
          });
        },
        icon: const Icon(Icons.add, color: AppColors.card),
        label: const Text("Create Subject Offer", style: AppTextStyles.button),
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
    );
  }

  TableRow _rowTitle() {
    return TableRow(
      decoration: BoxDecoration(color: AppColors.primary),
      children: <Widget>[
        RowTitleWidget(title: 'Subject'),
        RowTitleWidget(title: 'Class'),
        RowTitleWidget(title: 'Semester'),
        RowTitleWidget(title: 'Teacher'),
        RowTitleWidget(title: 'Start Date'),
        RowTitleWidget(title: 'End Date'),
        Container(height: 40),
      ],
    );
  }

  TableRow _buildDataRow(
    SubjectOffersEntity offer,
    SubjectOffersManagementBloc bloc,
    int index,
  ) {
    return TableRow(
      decoration: BoxDecoration(
        color: index % 2 != 0 ? AppColors.background : AppColors.card,
      ),
      children: [
        RowContentWidget(content: offer.subject?.name ?? ""),
        RowContentWidget(content: offer.classes?.name ?? ""),
        RowContentWidget(content: offer.semester?.name ?? ""),
        RowContentWidget(
          content: offer.teacher?.fullName ?? offer.teacher?.email ?? '-',
        ),
        RowContentWidget(
          content: DateFormatter.formatStringDateTimeVN(offer.startDate),
        ),
        RowContentWidget(
          content: DateFormatter.formatStringDateTimeVN(offer.endDate),
        ),
        Center(
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              IconButton(
                onPressed: () {
                  showDialog(
                    context: context,
                    builder:
                        (context) => CreateAndUpdateSubjectOfferWidget(
                          bloc: bloc,
                          subjectOffer: offer,
                        ),
                  ).then((value) async {
                    if (value == true) {
                      await bloc.fetchSubjectOfferData();
                    }
                  });
                },
                icon: const Icon(Icons.edit, color: Colors.green),
                tooltip: "Edit",
              ),
              IconButton(
                onPressed: () async {
                  final result = await showDialog(
                    context: context,
                    builder:
                        (context) => AlertDialog(
                          title: const Text("Confirm Delete"),
                          content: const Text(
                            "Are you sure you want to delete this subject offer?",
                          ),
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.pop(context, 'Cancel'),
                              child: const Text('Cancel'),
                            ),
                            TextButton(
                              onPressed: () => Navigator.pop(context, 'OK'),
                              child: const Text('OK'),
                            ),
                          ],
                        ),
                  );
                  if (result == "OK") {
                    await bloc.deleteSubjectOffer(offer.id!);
                    await Future.delayed(Duration(milliseconds: 1000));
                    await bloc.fetchSubjectOfferData();
                  }
                },
                icon: const Icon(Icons.delete, color: Colors.red),
                tooltip: "Delete",
              ),
              IconButton(
                onPressed:
                    () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder:
                            (context) => SchedulePage(
                              subjectOfferID: offer.id!,
                              subjectName: offer.subject!.name!,
                              className: offer.classes!.name!,
                            ),
                      ),
                    ),
                icon: Icon(Icons.schedule_outlined),
                tooltip: "Schedule",
              ),
            ],
          ),
        ),
      ],
    );
  }
}
