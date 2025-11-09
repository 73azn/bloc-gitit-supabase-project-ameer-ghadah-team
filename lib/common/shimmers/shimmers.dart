import 'package:flutter/material.dart';
import 'package:shimmer_animation/shimmer_animation.dart';

Widget taskShimmer() {
  return Container(
    clipBehavior: Clip.hardEdge,
    decoration: BoxDecoration(
      color: Color(0xFFFFF5F2),
      borderRadius: BorderRadius.all(Radius.circular(18)),
      boxShadow: [
        BoxShadow(
          spreadRadius: 0.2,
          blurRadius: 8,
          color: const Color.fromARGB(83, 0, 0, 0),
        ),
      ],
    ),
    child: Shimmer(
      duration: Duration(seconds: 3), //Default value
      interval: Duration(seconds: 5), //Default value: Duration(seconds: 0)
      color: Colors.black, //Default value
      colorOpacity: 0, //Default value
      enabled: true,
      direction: ShimmerDirection.fromLTRB(),

      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          decoration: BoxDecoration(
            color: const Color(0x00FFF5F2),
            borderRadius: BorderRadius.all(Radius.circular(18)),
          ),
          width: 331,
          height: 94,
        ),
      ),
    ),
  );
}

Widget headersShimmer() {
  return Container(
    clipBehavior: Clip.hardEdge,
    decoration: BoxDecoration(
      color: Color(0xFFD6A99D),
      borderRadius: BorderRadius.all(Radius.circular(18)),
    ),
    child: Shimmer(
      duration: Duration(seconds: 3), //Default value
      interval: Duration(seconds: 5), //Default value: Duration(seconds: 0)
      color: Colors.black, //Default value
      colorOpacity: 0, //Default value
      enabled: true,
      direction: ShimmerDirection.fromLTRB(),

      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          decoration: BoxDecoration(
            color: const Color(0x00FFF5F2),
            borderRadius: BorderRadius.all(Radius.circular(18)),
          ),
          width: 331,
          height: 94,
        ),
      ),
    ),
  );
}

Widget tasksShimmer() => Expanded(
  child: ListView.separated(
    padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
    itemBuilder: (BuildContext context, int index) {
      return taskShimmer();
    },
    separatorBuilder: (BuildContext context, int index) {
      return SizedBox(height: 16);
    },
    itemCount: 4,
  ),
);

Widget tasksShimmerHorizontal() => SizedBox(
  height: 134,

  child: ListView.separated(
    scrollDirection: Axis.horizontal,
    padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
    itemBuilder: (BuildContext context, int index) {
      return taskShimmer();
    },
    separatorBuilder: (BuildContext context, int index) {
      return SizedBox(width: 16);
    },
    itemCount: 4,
  ),
);


// Widget taskTracker(){

// }