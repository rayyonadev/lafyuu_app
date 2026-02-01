import 'package:books/src/theme/app_colors.dart';
import 'package:books/src/theme/app_style.dart';
import 'package:flutter/material.dart';
import 'package:easy_stepper/easy_stepper.dart';

class OrderDetailScreen extends StatefulWidget {
  const OrderDetailScreen({super.key});

  @override
  State<OrderDetailScreen> createState() => _OrderDetailScreenState();
}

class _OrderDetailScreenState extends State<OrderDetailScreen> {
  int activeStep = 0;

  static const Color blue = Color(0xFF40BFFF);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Order Details",style: AppStyle.medium20(AppColors.textColor),),
      ),
      body:ListView(
        children: [
          Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 24),
                child: EasyStepper(
                  activeStep: activeStep,
                  alignment: Alignment.center,
                  stepRadius: 14,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  lineStyle: const LineStyle(
                    lineLength: 40,
                    lineThickness: 2,
                    lineType: LineType.normal,
                    defaultLineColor: blue,
                    finishedLineColor: blue,
                  ),
                  steps: [
                    EasyStep(
                      customStep: _buildStep(0),
                      title: 'Packing',
                    ),
                    EasyStep(
                      customStep: _buildStep(1),
                      title: 'Shipping',
                    ),
                    EasyStep(
                      customStep: _buildStep(2),
                      title: 'Arriving',
                    ),
                    EasyStep(
                      customStep: _buildStep(3),
                      title: 'Success',
                    ),
                  ],
                ),
              ),
              SizedBox(height: 10,),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 17),
                child: Text("Product",style: AppStyle.medium20(AppColors.textColor),),
              ),
              SizedBox(height: 10,),
              cartItem(),
              cartItem(),
              SizedBox(height: 10,),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 17),
                child: Text("Shipping Details",style: AppStyle.medium20(AppColors.textColor),),
              ),
              SizedBox(height: 10,),
              shoppingDetail(),
              SizedBox(height: 10,),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 17),
                child: Text("Payment Details",style: AppStyle.medium20(AppColors.textColor),),
              ),
              SizedBox(height: 10,),
              paymentDetail(),
              SizedBox(height: 20,),
            ],
          ),
        ],
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
        child: SizedBox(
          height: 48,
          child: ElevatedButton(
            onPressed: () {
              if (activeStep < 3) {
                setState(() {
                  activeStep++;
                });
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: blue,
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child:  Text(
              "Notify Me",
              style: AppStyle.medium16(AppColors.white)
            ),
          ),
        ),
      ),
    );
  }
  Widget _buildStep(int index) {
    final bool isFinished = index < activeStep;
    final bool isActive = index == activeStep;

    return Container(
      width: 22,
      height: 22,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: isFinished || isActive ? blue : Colors.white,
        border: Border.all(
          color: blue,
          width: 2,
        ),
      ),
      child: isFinished
          ? const Icon(
        Icons.check,
        size: 12,
        color: Colors.white,
      )
          : null,
    );
  }
  Widget cartItem() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Image.network(
                'https://images.unsplash.com/photo-1542291026-7eec264c27ff',
                width: 90,
                height: 90,
                fit: BoxFit.contain,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Nike Air Zoom Pegasus 36 Miami',
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(fontWeight: FontWeight.w600),
                    ),
                    const SizedBox(height: 13),
                    const Text(
                      '\$299.43',
                      style: TextStyle(
                        color: Colors.blue,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 10),
                  ],
                ),
              ),
              IconButton(onPressed: (){}, icon: Icon(Icons.favorite_border_outlined))
            ],
          ),
          const SizedBox(height: 12),
        ],
      ),
    );
  }
  Widget shoppingDetail(){
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16),
      height: 205,
      width: MediaQuery.of(context).size.width,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color:Colors.grey.shade300),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16,vertical: 16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text("Date Shipping",style: AppStyle.poppins16(Colors.grey.shade400),),
                Spacer(),
                Text("January 16, 2015",style: AppStyle.poppins(AppColors.textColor),)
              ],
            ),
            SizedBox(height: 8,),
            Row(
              children: [
                Text("Shipping",style: AppStyle.poppins16(Colors.grey.shade400),),
                Spacer(),
                Text("POS Reggular",style: AppStyle.poppins(AppColors.textColor),)
              ],
            ),
            SizedBox(height: 8,),
            Row(
              children: [
                Text("No. Resi",style: AppStyle.poppins16(Colors.grey.shade400),),
                Spacer(),
                Text("000192848573",style: AppStyle.poppins(AppColors.textColor),)
              ],
            ),
            SizedBox(height: 8,),
            Row(
              children: [
                Text("Address",style: AppStyle.poppins16(Colors.grey.shade400),),
                Spacer(),
                Text("2727 Lakeshore Rd ...",style: AppStyle.poppins(AppColors.textColor,),)
              ],
            ),
          ],
        ),
      ),
    );
  }
  Widget paymentDetail(){
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16),
      height: 165,
      width: MediaQuery.of(context).size.width,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color:Colors.grey.shade300),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16,vertical: 16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text("Items (3)",style: AppStyle.poppins16(Colors.grey.shade400),),
                Spacer(),
                Text("\$598.86",style: AppStyle.poppins(AppColors.textColor),)
              ],
            ),
            SizedBox(height: 8,),
            Row(
              children: [
                Text("Shipping",style: AppStyle.poppins16(Colors.grey.shade400),),
                Spacer(),
                Text("\$40.000",style: AppStyle.poppins(AppColors.textColor),)
              ],
            ),
            SizedBox(height: 8,),
            Row(
              children: [
                Text("Import charges",style: AppStyle.poppins16(Colors.grey.shade400),),
                Spacer(),
                Text("\$128.00",style: AppStyle.poppins(AppColors.textColor),)
              ],
            ),
            SizedBox(height: 8,),
            Row(
              children: [
                Text("Total Price",style: AppStyle.medium16(AppColors.textColor),),
                Spacer(),
                Text("\$766.86",style: AppStyle.poppins(Colors.blue),)
              ],
            ),
          ],
        ),
      ),
    );
  }
}
