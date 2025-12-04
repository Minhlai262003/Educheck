import 'package:educheck_web/src/core/theme/app_colors.dart';
import 'package:educheck_web/src/domain/entities/base_entity.dart';
import 'package:educheck_web/src/domain/entities/subject_offers_entity.dart';
import 'package:educheck_web/src/presentation/module/admin/base_widget/waiting_data_widget.dart';
import 'package:educheck_web/src/presentation/module/teacher/home/home_bloc.dart';
import 'package:educheck_web/src/presentation/module/teacher/base_widget/title_page_widget.dart';
import 'package:educheck_web/src/presentation/module/teacher/subject_offer/subject_offer_bloc.dart';
import 'package:educheck_web/src/presentation/module/teacher/subject_offer/widget/hover_card_widget.dart';
import 'package:educheck_web/src/presentation/module/teacher/subject_offer_details/subject_offer_details.dart';
import 'package:educheck_web/src/setup_locator.dart';
import 'package:flutter/material.dart';

class SubjectOfferPage extends StatefulWidget {
  final HomeBlocTeacher homeBloc;
  const SubjectOfferPage({super.key, required this.homeBloc});

  @override
  State<SubjectOfferPage> createState() => _SubjectOfferPageState();
}

class _SubjectOfferPageState extends State<SubjectOfferPage> {
  final ScrollController _controller = ScrollController();
  late SubjectOfferBloc bloc;
  @override
  void initState() {
    super.initState();
    bloc = SubjectOfferBloc(serviceLocator());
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
        int crossAxisCount = (constraints.maxWidth / 320).floor();
        return Column(
          children: [
            TitlePageWidget(
              nameTitle: " My Subject Offers",
              sizeWidth: constraints.maxWidth,
            ),
            const SizedBox(height: 10),
            Expanded(
              child: Card(
                color: AppColors.card,
                child: Container(
                  margin: const EdgeInsets.all(15),
                  child: StreamBuilder<BaseEntity<List<SubjectOffersEntity>>>(
                    stream: bloc.listSubjectOfferStream,
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return WaitingDataWidget();
                      } else if (snapshot.hasError) {
                        return Center(child: Text("Error: ${snapshot.error}"));
                      } else if (snapshot.data?.data?.isEmpty ?? true) {
                        return Center(child: Text("No data"));
                      }

                      final offers = snapshot.data!.data!;

                      return GridView.builder(
                        controller: _controller,
                        itemCount: offers.length,
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: crossAxisCount,
                          crossAxisSpacing: 15.0,
                          mainAxisSpacing: 15.0,
                          mainAxisExtent: 240,
                        ),
                        itemBuilder: (context, index) {
                          final data = offers[index];
                          return HoverCardWidget(
                            data: data,
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder:
                                      (context) => SubjectOfferDetails(
                                        subjectOfferID: data.id!,
                                        subjectName: data.subject!.name!,
                                      ),
                                ),
                              );
                            },
                          );
                        },
                      );
                    },
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
