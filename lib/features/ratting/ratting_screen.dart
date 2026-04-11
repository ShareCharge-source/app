import 'package:auto_route/auto_route.dart';
import 'package:core_kit/core_kit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mygarage/common_widgets/appbar/appbar_simple.dart';
import 'package:mygarage/config/bloc/cubit_scope.dart';
import 'package:mygarage/config/color/app_color.dart';
import 'package:mygarage/constant/app_string.dart';
import 'package:mygarage/coreFeature/auth/cubit/auth_cubit.dart';
import 'package:mygarage/features/ratting/cubit/ratting_cubit.dart';
import 'package:mygarage/features/ratting/cubit/ratting_state.dart';
import 'package:mygarage/features/ratting/model/review_model.dart';

@RoutePage()
class RattingScreen extends StatelessWidget {
  const RattingScreen({super.key, this.parkingId, this.isReadOnly = true});

  final bool isReadOnly;
  final String? parkingId;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarSimple(title: AppString.feedback),
      body: CubitScope(
        create: () => RattingCubit(
          parkingId: parkingId,
          authCubit: context.read<AuthCubit>(),
        )..getReviews(),
        builder: (context, cubit, state) {
          return SmartListLoader(
            // ✅ directly return
            padding: const EdgeInsets.all(16),
            isLoading: state.isLoading,
            topWidget: isReadOnly == false
                ? _ReviewPostingWidget(cubit: cubit, state: state)
                : null,
            onRefresh: () => cubit.getReviews(isRefresh: true),
            onLoadMore: (page) => cubit.getReviews(page: page),
            itemCount: state.reviews.length,
            itemBuilder: (context, index) {
              final review = state.reviews[index];
              return _buildReviewCard(review);
            },
          );
        },
      ),
    );
  }

  Widget _buildReviewCard(ReviewModel review) {
    return Container(
      margin: const EdgeInsets.only(bottom: 6),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColor.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColor.outlineColor, width: 1),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // User avatar using CommonImage
              Container(
                width: 48,
                height: 48,
                margin: const EdgeInsets.only(right: 12),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(color: AppColor.outlineColor, width: 1),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(24),
                  child: review.image != null && review.image!.isNotEmpty
                      ? CommonImage(src: review.image!, borderRadius: 24)
                      : Container(
                          color: AppColor.background,
                          child: const Icon(
                            Icons.person,
                            color: Colors.grey,
                            size: 24,
                          ),
                        ),
                ),
              ),

              // User info (name and date)
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CommonText(
                      text: review.name,
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                      textColor: Colors.black,
                    ),
                    if (review.date != null && review.date!.isNotEmpty)
                      Padding(
                        padding: const EdgeInsets.only(top: 4),
                        child: CommonText(
                          text: review.date!,
                          fontSize: 12,
                          textColor: Colors.grey.shade500,
                        ),
                      ),
                  ],
                ),
              ),

              // Rating stars aligned to right
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: AppColor.background,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: List.generate(5, (index) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 2),
                      child: Icon(
                        index < review.rating.toInt()
                            ? Icons.star
                            : Icons.star_border,
                        color: AppColor.primary,
                        size: 16,
                      ),
                    );
                  }),
                ),
              ),
            ],
          ),
          12.height,

          // Review text
          CommonText(
            text: review.review ?? AppString.feedback,
            fontSize: 14,
            textColor: Colors.black87,
            maxLines: 6,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}

class _ReviewPostingWidget extends StatefulWidget {
  final RattingCubit cubit;
  final RattingState state;

  const _ReviewPostingWidget({required this.cubit, required this.state});

  @override
  State<_ReviewPostingWidget> createState() => _ReviewPostingWidgetState();
}

class _ReviewPostingWidgetState extends State<_ReviewPostingWidget> {
  late TextEditingController reviewController;
  double selectedRating = 3.0;

  @override
  void initState() {
    super.initState();
    reviewController = TextEditingController();
  }

  @override
  void dispose() {
    reviewController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      margin: const EdgeInsets.only(bottom: 6),
      decoration: BoxDecoration(
        color: AppColor.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColor.outlineColor, width: 1),
        boxShadow: [
          BoxShadow(
            color: Colors.amber.withValues(alpha: 0.08),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CommonText(
                text: AppString.ratting,
                fontSize: 14,
                fontWeight: FontWeight.w600,
                textColor: Colors.black87,
              ),
              8.height,
              Container(
                padding: const EdgeInsets.symmetric(
                  vertical: 12,
                  horizontal: 16,
                ),
                decoration: BoxDecoration(
                  color: AppColor.background,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    CommonRatingBar(
                      rating: selectedRating,
                      onRatingChanged: (value) {
                        setState(() {
                          selectedRating = value;
                        });
                      },
                    ),
                    CommonText(
                      text: '${selectedRating.toInt()}/5',
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      textColor: Colors.amber,
                    ),
                  ],
                ),
              ),
            ],
          ),
          16.height,
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CommonText(
                text: AppString.feedback,
                fontSize: 14,
                fontWeight: FontWeight.w600,
                textColor: Colors.black87,
              ),
              8.height,
              CommonMultilineTextField(
                height: 180,
                controller: reviewController,
                hintText: AppString.write_feedback,
                validationType: .validateRequired,
              ),
            ],
          ),
          16.height,
          CommonButton(
            titleText: AppString.submit_feedback,
            buttonColor: AppColor.primary,
            titleColor: Colors.white,
            buttonRadius: 12,
            isLoading: widget.state.isReviewPosting,
            onTap: widget.state.isReviewPosting || reviewController.text.isEmpty
                ? null
                : () {
                    widget.cubit.postReview(
                      ratting: selectedRating,
                      review: reviewController.text,
                    );
                    reviewController.clear();
                    setState(() {
                      selectedRating = 5.0;
                    });
                  },
          ).center,
        ],
      ),
    );
  }
}
