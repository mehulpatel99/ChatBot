import 'package:flutter/material.dart';

import '../utils/CommonMethods.dart';
import '../values/AppFontStyleAndSize.dart';
import '../values/Color.dart';
import '../values/ImageSrc.dart';


class CustomTabView extends StatefulWidget {
  final int? itemCount;
  final IndexedWidgetBuilder? tabBuilder;
  final IndexedWidgetBuilder? pageBuilder;
  final Widget? stub;
  final ValueChanged<int>? onPositionChange;
  final ValueChanged<double>? onScroll;
  final int? initPosition;

  CustomTabView({
    @required this.itemCount,
    @required this.tabBuilder,
    @required this.pageBuilder,
    this.stub,
    this.onPositionChange,
    this.onScroll,
    this.initPosition,
  });

  @override
  _CustomTabsState createState() => _CustomTabsState();
}

class _CustomTabsState extends State<CustomTabView>
    with TickerProviderStateMixin {
  TabController? controller;
  int? _currentCount;
  int? _currentPosition;

  @override
  void initState() {
    _currentPosition = widget.initPosition ?? 0;
    controller = TabController(
      length: widget.itemCount!,
      vsync: this,
      initialIndex: _currentPosition!,
    );
    controller!.addListener(onPositionChange);
    controller!.animation!.addListener(onScroll);
    _currentCount = widget.itemCount;
    super.initState();
  }

  @override
  void didUpdateWidget(CustomTabView oldWidget) {
    if (_currentCount != widget.itemCount) {
      controller!.animation!.removeListener(onScroll);
      controller!.removeListener(onPositionChange);
      controller!.dispose();

      if (widget.initPosition != null) {
        _currentPosition = widget.initPosition;
      }

      if (_currentPosition! > widget.itemCount! - 1) {
        _currentPosition = widget.itemCount! - 1;
        _currentPosition = _currentPosition! < 0 ? 0 : _currentPosition;
        if (widget.onPositionChange is ValueChanged<int>) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (mounted) {
              widget.onPositionChange!(_currentPosition!);
            }
          });
        }
      }

      _currentCount = widget.itemCount;
      setState(() {
        controller = TabController(
          length: widget.itemCount!,
          vsync: this,
          initialIndex: _currentPosition!,
        );
        controller!.addListener(onPositionChange);
        controller!.animation!.addListener(onScroll);
      });
    } else if (widget.initPosition != null) {
      controller!.animateTo(widget.initPosition!);
    }

    super.didUpdateWidget(oldWidget);
  }

  @override
  void dispose() {
    controller!.animation!.removeListener(onScroll);
    controller!.removeListener(onPositionChange);
    controller!.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.itemCount! < 1) return widget.stub ?? Container();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        // Stack(
        //   children: [
            /*ClipRRect(
              borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(20.0),
                  bottomRight: Radius.circular(20.0)),
              child: Image.asset(
                ImageSrc.header_bg,
                width: MediaQuery.of(context).size.width,
                height: 120,
                fit: BoxFit.fill,
              ),
            ),*/
            Container(
              height: 130,
              // color: primaryColor1,
              decoration: BoxDecoration(
                  gradient: LinearGradient(colors: [primaryColor1, primaryColor2]),
                  // borderRadius: BorderRadius.only(bottomLeft: Radius.circular(20.0), bottomRight: Radius.circular(20.0))
                  boxShadow: const [
                    BoxShadow(
                      color: Colors.black26, //grey.withOpacity(1),
                      spreadRadius: 1,
                      blurRadius: 5,
                      offset: Offset(0, 0),
                    ),
                  ]),
              alignment: Alignment.center,
              padding: const EdgeInsets.all(10),
              child: Column(
                // crossAxisAlignment: CrossAxisAlignment.end,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    margin: const EdgeInsets.only(top: 15.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        IconButton(
                            alignment: Alignment.centerLeft,
                            onPressed: ()=> Navigator.pop(context),
                            icon: // Icon(Icons.arrow_back_ios, color:whiteColor),
                            Image.asset(ImageSrc.ic_back,
                            width: 24, height: 24, color: whiteColor)),
                        Text('Review',
                            style: CommonMethods.setTextStyle(
                                AppFontStyleAndSize.title, AppFontStyleAndSize.bold,
                                color: whiteColor)),
                        const IconButton(
                            onPressed: null,
                            icon: Icon(Icons.arrow_back, color: Colors.transparent)),
                      ],
                    ),
                  ),
                  TabBar(
                    isScrollable: true,
                    controller: controller,
                    labelColor: blackColor,
                    unselectedLabelColor: blackColor, //Theme.of(context).hintColor,
                    indicator: BoxDecoration(
                      /*border: Border(
                          bottom: BorderSide(
                            color: Theme.of(context).primaryColor,
                            width: 2,
                          ),
                        ),*/
                      gradient:
                          const LinearGradient(colors: [whiteColor, whiteColor]),
                      borderRadius: BorderRadius.circular(32.0),
                    ),
                    tabs: List.generate(
                      widget.itemCount!,
                      (index) => widget.tabBuilder!(context, index),
                    ),
                  ),
                ],
              ),
            ),
          // ],
        // ),
        // SizedBox(height: 5),
        // Divider(height: 1, color: greyColor),
        Expanded(
          child: TabBarView(
            controller: controller,
            children: List.generate(
              widget.itemCount!,
              (index) => widget.pageBuilder!(context, index),
            ),
          ),
        ),
      ],
    );
  }

  onPositionChange() {
    if (!controller!.indexIsChanging) {
      _currentPosition = controller!.index;
      if (widget.onPositionChange is ValueChanged<int>) {
        widget.onPositionChange!(_currentPosition!);
      }
    }
  }

  onScroll() {
    if (widget.onScroll is ValueChanged<double>) {
      widget.onScroll!(controller!.animation!.value);
    }
  }
}
