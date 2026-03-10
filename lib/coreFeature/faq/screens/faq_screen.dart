/*
 * @Author: Km Muzahid
 * @Date: 2026-02-08 11:05:36
 * @Email: km.muzahid@gmail.com
 */
import 'package:auto_route/auto_route.dart';
import 'package:core_kit/list_loader/smart_list_loader.dart';
import 'package:core_kit/text/common_text.dart';
import 'package:flutter/material.dart';
import 'package:mygarage/common_widgets/appbar/appbar_simple.dart';
import 'package:mygarage/config/bloc/cubit_scope.dart';
import 'package:mygarage/config/color/app_color.dart';
import 'package:mygarage/constant/app_string.dart';
import 'package:mygarage/coreFeature/faq/cubit/faq_cubit.dart';
import 'package:mygarage/coreFeature/faq/model/faq_model.dart';

@RoutePage()
class FaqScreen extends StatelessWidget {
  const FaqScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarSimple(title: AppString.faq_help),
      body: CubitScope(
        create: () => FaqCubit()..getFaqs(),
        builder: (context, cubit, state) {
          return SmartListLoader(
            onRefresh: () => cubit.getFaqs(isRefresh: true),
            isLoading: state.isLoading,
            onLoadMore: (page) => cubit.getFaqs(page: page),
            itemCount: state.faqList.length,
            itemBuilder: (context, index) {
              final faq = state.faqList[index];
              return _faqBuilder(context, FaqModel(question: faq.question, answer: faq.answer));
            },
          );
        }
      ),
    );
  }

  Widget _faqBuilder(BuildContext context, FaqModel faq) {
    return Theme(
      data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
        child: Card(
          color: AppColor.faqColor,
          elevation: .5,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
          child: ExpansionTile(
            title: CommonText(
              text: faq.question,
              textAlign: TextAlign.left,
              maxLines: 4,
              style: const TextStyle(fontSize: 16, color: Colors.black),
            ),
            childrenPadding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 4.0),
            expandedCrossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Divider(height: 1, color: Colors.grey[300]),
              const SizedBox(height: 12),
              CommonText(
                text: faq.answer,
                maxLines: 20,
                textAlign: TextAlign.left,
                style: TextStyle(color: Colors.grey[700], fontSize: 14, height: 1.5),
              ),
              const SizedBox(height: 4),
            ],
          ),
        ),
      ),
    );
  }
}
