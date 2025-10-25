import 'package:sixam_mart_store/features/splash/controllers/splash_controller.dart';
import 'package:sixam_mart_store/features/store/domain/models/item_model.dart';
import 'package:sixam_mart_store/features/order/domain/models/order_details_model.dart';
import 'package:sixam_mart_store/features/order/domain/models/order_model.dart';
import 'package:sixam_mart_store/helper/price_converter_helper.dart';
import 'package:sixam_mart_store/util/dimensions.dart';
import 'package:sixam_mart_store/util/styles.dart';
import 'package:sixam_mart_store/common/widgets/custom_image_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

  // class OrderItemWidget extends StatelessWidget {
  //   final OrderModel? order;
  //   final OrderDetailsModel orderDetails;
  //   const OrderItemWidget({super.key, required this.order, required this.orderDetails});
  //
  //   @override
  //   Widget build(BuildContext context) {
  //     String addOnText = '';
  //     for (var addOn in orderDetails.addOns!) {
  //       addOnText = '$addOnText${(addOnText.isEmpty) ? '' : ',  '}${addOn.name} (${addOn.quantity})';
  //     }
  //
  //     String variationText = '';
  //     if(orderDetails.variation!.isNotEmpty) {
  //       if(orderDetails.variation!.isNotEmpty) {
  //         List<String> variationTypes = orderDetails.variation![0].type!.split('-');
  //         if(variationTypes.length == orderDetails.itemDetails!.choiceOptions!.length) {
  //           int index = 0;
  //           for (var choice in orderDetails.itemDetails!.choiceOptions!) {
  //             variationText = '$variationText${(index == 0) ? '' : ',  '}${choice.title} - ${variationTypes[index]}';
  //             index = index + 1;
  //           }
  //         }else {
  //           variationText = orderDetails.itemDetails!.variations![0].type!;
  //         }
  //       }
  //     }else if(orderDetails.foodVariation!.isNotEmpty) {
  //       for(FoodVariation variation in orderDetails.foodVariation!) {
  //         variationText += '${variationText.isNotEmpty ? ', ' : ''}${variation.name} (';
  //         for(VariationValue value in variation.variationValues!) {
  //           variationText += '${variationText.endsWith('(') ? '' : ', '}${value.level}';
  //         }
  //         variationText += ')';
  //       }
  //     }
  //
  //     return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
  //       Row(children: [
  //         orderDetails.itemDetails!.imageFullUrl != null ? ClipRRect(
  //           borderRadius: BorderRadius.circular(Dimensions.radiusSmall),
  //           child: CustomImageWidget(
  //             height: 50, width: 50, fit: BoxFit.cover,
  //             image: '${orderDetails.itemDetails!.imageFullUrl}',
  //           ),
  //         ) : const SizedBox(),
  //         SizedBox(width: orderDetails.itemDetails!.imageFullUrl != null ? Dimensions.paddingSizeSmall : 0),
  //
  //         Expanded(
  //           child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
  //             Row(children: [
  //               Expanded(child: Text(
  //                 orderDetails.itemDetails!.name!,
  //                 style: robotoMedium.copyWith(fontSize: Dimensions.fontSizeSmall),
  //                 maxLines: 2, overflow: TextOverflow.ellipsis,
  //               )),
  //               Text('${'quantity'.tr}:', style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeSmall)),
  //               Text(
  //                 orderDetails.quantity.toString(),
  //                 style: robotoMedium.copyWith(color: Theme.of(context).primaryColor, fontSize: Dimensions.fontSizeSmall),
  //               ),
  //             ]),
  //             const SizedBox(height: Dimensions.paddingSizeExtraSmall),
  //
  //             Row(children: [
  //               Expanded(child: Text(
  //                 PriceConverterHelper.convertPrice(orderDetails.price),
  //                 style: robotoMedium,
  //               )),
  //               ((Get.find<SplashController>().configModel!.moduleConfig!.module!.unit! && orderDetails.itemDetails!.unitType != null)
  //               || (Get.find<SplashController>().configModel!.moduleConfig!.module!.vegNonVeg! && Get.find<SplashController>().configModel!.toggleVegNonVeg!)) ? Container(
  //                 padding: const EdgeInsets.symmetric(vertical: Dimensions.paddingSizeExtraSmall, horizontal: Dimensions.paddingSizeSmall),
  //                 decoration: BoxDecoration(
  //                   borderRadius: BorderRadius.circular(Dimensions.radiusSmall),
  //                   color: Theme.of(context).primaryColor.withValues(alpha: 0.1),
  //                 ),
  //                 child: Text(
  //                   Get.find<SplashController>().configModel!.moduleConfig!.module!.unit! ? orderDetails.itemDetails!.unitType ?? ''
  //                       : orderDetails.itemDetails!.veg == 0 ? 'non_veg'.tr : 'veg'.tr,
  //                   style: robotoMedium.copyWith(fontSize: Dimensions.fontSizeExtraSmall, color: Theme.of(context).primaryColor),
  //                 ),
  //               ) : const SizedBox(),
  //             ]),
  //
  //           ]),
  //         ),
  //       ]),
  //
  //       addOnText.isNotEmpty ? Padding(
  //         padding: const EdgeInsets.only(top: Dimensions.paddingSizeExtraSmall),
  //         child: Row(children: [
  //           const SizedBox(width: 60),
  //           Text('${'addons'.tr}: ', style: robotoMedium.copyWith(fontSize: Dimensions.fontSizeSmall)),
  //           Flexible(child: Text(
  //               addOnText,
  //               style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeSmall, color: Theme.of(context).disabledColor,
  //           ))),
  //         ]),
  //       ) : const SizedBox(),
  //
  //       variationText.isNotEmpty ? Padding(
  //         padding: const EdgeInsets.only(top: Dimensions.paddingSizeExtraSmall),
  //         child: Row(children: [
  //           const SizedBox(width: 60),
  //           Text('${'variations'.tr}: ', style: robotoMedium.copyWith(fontSize: Dimensions.fontSizeSmall)),
  //           Flexible(child: Text(
  //               variationText,
  //               style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeSmall, color: Theme.of(context).disabledColor,
  //           ))),
  //         ]),
  //       ) : const SizedBox(),
  //
  //       const Divider(height: Dimensions.paddingSizeLarge),
  //       const SizedBox(height: Dimensions.paddingSizeSmall),
  //     ]);
  //   }
  // }




///...........................

class SimpleOrderItemWidget extends StatelessWidget {
  final OrderDetailsModel orderDetails;
  const SimpleOrderItemWidget({super.key, required this.orderDetails});

  @override
  Widget build(BuildContext context) {
    /// ✅ Addons Text
    String addOnText = '';
    if (orderDetails.addOns != null && orderDetails.addOns!.isNotEmpty) {
      for (var addOn in orderDetails.addOns!) {
        if (addOnText.isNotEmpty) {
          addOnText += ', '; // 👉 पहले data हो तो comma लगाएँ
        }
        addOnText += '${addOn.quantity} x ${addOn.name}'; // सही format
      }
      print("addOnText: $addOnText");
    }

    /// ✅ Variations Text
    String variationText = '';
    if (orderDetails.variation != null && orderDetails.variation!.isNotEmpty) {
      List<String> variationTypes = orderDetails.variation![0].type!.split('-');
      if (variationTypes.length == orderDetails.itemDetails!.choiceOptions!.length) {
        int index = 0;
        for (var choice in orderDetails.itemDetails!.choiceOptions!) {
          variationText +=
          '${index == 0 ? '' : ', '}${choice.title} - ${variationTypes[index]}';
          index++;
        }
      }
    } else if (orderDetails.foodVariation != null &&
        orderDetails.foodVariation!.isNotEmpty) {
      for (var variation in orderDetails.foodVariation!) {
        variationText +=
        '${variationText.isEmpty ? '' : ', '}${variation.name} (';
        for (var value in variation.variationValues!) {
          variationText +=
          '${variationText.endsWith('(') ? '' : ', '}${value.level}';
        }
        variationText += ')';
      }
      print("variationText$variationText");
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            /// ✅ Veg / Non-Veg Icon
            if (Get.find<SplashController>()
                .configModel!
                .moduleConfig!
                .module!
                .vegNonVeg!)
              Container(
                height: 16,
                width: 16,
                decoration: BoxDecoration(
                  border: Border.all(
                    color: orderDetails.itemDetails!.veg == 1
                        ? Colors.green
                        : Colors.red,
                    width: 1.5,
                  ),
                  borderRadius: BorderRadius.circular(3),
                ),
                child: Center(
                  child: Container(
                    height: 8,
                    width: 8,
                    decoration: BoxDecoration(
                      color: orderDetails.itemDetails!.veg == 1
                          ? Colors.green
                          : Colors.red,
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
              ),
            const SizedBox(width: 8),

            /// ✅ Quantity + Name with Dotted Underline
            Expanded(
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final itemName = orderDetails.itemDetails!.name!;
                  final prefix = "${orderDetails.quantity} x ";

                  final namePainter = TextPainter(
                    text: TextSpan(
                        text: itemName,
                        style: robotoMedium.copyWith(fontSize: 15)),
                    maxLines: 1,
                    textDirection: TextDirection.ltr,
                  )..layout(maxWidth: constraints.maxWidth);

                  final prefixPainter = TextPainter(
                    text: TextSpan(
                        text: prefix,
                        style: robotoMedium.copyWith(fontSize: 15)),
                    maxLines: 1,
                    textDirection: TextDirection.ltr,
                  )..layout();

                  return Stack(
                    children: [
                      Text(
                        "$prefix$itemName",
                        style: robotoMedium.copyWith(fontSize: 15),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      Positioned(
                        bottom: 0,
                        left: prefixPainter.width,
                        child: CustomPaint(
                          size: Size(namePainter.width, 1),
                          painter: DottedLinePainter(),
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),

            /// ✅ Price
            Text(
              PriceConverterHelper.convertPrice(orderDetails.price),
              style: robotoMedium.copyWith(fontSize: 14),
            ),
          ],
        ),



        /// ✅ Variations
        if (variationText.isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(top: 4, left: 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Variation:",
                  style: robotoMedium.copyWith(
                    fontSize: 13,
                    color: Theme.of(context).disabledColor,
                  ),
                ),

                const SizedBox(height: 2),

                ...variationText.split(RegExp(r',(?![^()]*\))')).map((v) {
                  return Padding(
                    padding: const EdgeInsets.only(top: 2),
                    child: Text(
                      v.trim(),
                      style: robotoRegular.copyWith(
                        fontSize: 13,
                        color: Theme.of(context).disabledColor,
                      ),
                    ),
                  );
                }).toList(),
              ],
            ),
          ),
        /// ✅ Addons
        if (addOnText.isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(top: 4, left: 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Addons:",
                  style: robotoMedium.copyWith(
                    fontSize: 13,
                    color: Theme.of(context).disabledColor,
                  ),
                ),

                const SizedBox(height: 2),

                ...addOnText.split(RegExp(r',(?![^()]*\))')).map((addon) {
                  return Padding(
                    padding: const EdgeInsets.only(top: 2),
                    child: Text(
                      addon.trim(),
                      style: robotoRegular.copyWith(
                        fontSize: 13,
                        color: Theme.of(context).disabledColor,
                      ),
                    ),
                  );
                }).toList(),
              ],
            ),
          ),


        const SizedBox(height: 8),
        dottedDivider(),
        const SizedBox(height: 6),
      ],
    );
  }
}

/// ✅ Dotted line under item name
class DottedLinePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    const dashWidth = 4.0;
    const dashSpace = 3.0;
    final paint = Paint()
      ..color = Colors.grey.shade800
      ..strokeWidth = 1;

    double startX = 0;
    while (startX < size.width) {
      final endX = (startX + dashWidth) > size.width ? size.width : startX + dashWidth;
      canvas.drawLine(Offset(startX, 0), Offset(endX, 0), paint);
      startX += dashWidth + dashSpace;
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

/// ✅ Dotted Divider
Widget dottedDivider() {
  return LayoutBuilder(
    builder: (context, constraints) {
      final width = constraints.constrainWidth();
      const dashWidth = 4.0;
      const dashSpace = 4.0;
      final dashCount = (width / (dashWidth + dashSpace)).floor();

      return Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: List.generate(dashCount, (index) {
          return SizedBox(
            width: dashWidth,
            height: 1,
            child: DecoratedBox(
              decoration: BoxDecoration(color: Colors.grey.shade300),
            ),
          );
        }),
      );
    },
  );
}

