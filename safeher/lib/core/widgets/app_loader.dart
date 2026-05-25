import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

/// Custom loading widget for SafeHer app
class AppLoader extends StatelessWidget {
  final AppLoaderType type;
  final AppLoaderSize size;
  final Color? color;
  final String? message;
  final bool showMessage;
  final double? width;
  final double? height;
  final EdgeInsetsGeometry? padding;
  final TextStyle? messageStyle;

  const AppLoader({
    super.key,
    this.type = AppLoaderType.circular,
    this.size = AppLoaderSize.medium,
    this.color,
    this.message,
    this.showMessage = false,
    this.width,
    this.height,
    this.padding,
    this.messageStyle,
  });

  @override
  Widget build(BuildContext context) {
    final loaderColor = color ?? AppColors.primary;
    final loaderSize = _getLoaderSize();
    
    Widget loader;
    
    switch (type) {
      case AppLoaderType.circular:
        loader = SizedBox(
          width: width ?? loaderSize.size,
          height: height ?? loaderSize.size,
          child: CircularProgressIndicator(
            strokeWidth: loaderSize.strokeWidth,
            valueColor: AlwaysStoppedAnimation<Color>(loaderColor),
          ),
        );
        break;
        
      case AppLoaderType.linear:
        loader = SizedBox(
          width: width ?? loaderSize.size,
          height: height ?? loaderSize.height,
          child: LinearProgressIndicator(
            backgroundColor: loaderColor.withOpacity(0.2),
            valueColor: AlwaysStoppedAnimation<Color>(loaderColor),
          ),
        );
        break;
        
      case AppLoaderType.dots:
        loader = SizedBox(
          width: width ?? loaderSize.size,
          height: height ?? loaderSize.size,
          child: _DotsLoader(
            color: loaderColor,
            size: loaderSize.dotSize,
          ),
        );
        break;
        
      case AppLoaderType.pulse:
        loader = SizedBox(
          width: width ?? loaderSize.size,
          height: height ?? loaderSize.size,
          child: _PulseLoader(
            color: loaderColor,
            size: loaderSize.size,
          ),
        );
        break;
        
      case AppLoaderType.spinner:
        loader = SizedBox(
          width: width ?? loaderSize.size,
          height: height ?? loaderSize.size,
          child: _SpinnerLoader(
            color: loaderColor,
            size: loaderSize.size,
            strokeWidth: loaderSize.strokeWidth,
          ),
        );
        break;
    }
    
    if (showMessage && message != null) {
      return Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          loader,
          if (showMessage && message != null) ...[
            SizedBox(height: loaderSize.messageSpacing),
            Text(
              message!,
              style: messageStyle ?? _getMessageStyle(),
              textAlign: TextAlign.center,
            ),
          ],
        ],
      );
    }
    
    return Padding(
      padding: padding ?? EdgeInsets.zero,
      child: loader,
    );
  }
  
  /// Get loader size configuration
  _LoaderSize _getLoaderSize() {
    switch (size) {
      case AppLoaderSize.small:
        return _LoaderSize(
          size: 24,
          height: 4,
          strokeWidth: 2,
          dotSize: 6,
          messageSpacing: 8,
        );
        
      case AppLoaderSize.medium:
        return _LoaderSize(
          size: 32,
          height: 6,
          strokeWidth: 3,
          dotSize: 8,
          messageSpacing: 12,
        );
        
      case AppLoaderSize.large:
        return _LoaderSize(
          size: 48,
          height: 8,
          strokeWidth: 4,
          dotSize: 12,
          messageSpacing: 16,
        );
    }
  }
  
  /// Get message text style
  TextStyle _getMessageStyle() {
    switch (size) {
      case AppLoaderSize.small:
        return TextStyle(
          fontSize: 12,
          color: AppColors.textSecondary,
        );
        
      case AppLoaderSize.medium:
        return TextStyle(
          fontSize: 14,
          color: AppColors.textSecondary,
        );
        
      case AppLoaderSize.large:
        return TextStyle(
          fontSize: 16,
          color: AppColors.textSecondary,
        );
    }
  }
}

/// Loader type enum
enum AppLoaderType {
  circular,
  linear,
  dots,
  pulse,
  spinner,
}

/// Loader size enum
enum AppLoaderSize {
  small,
  medium,
  large,
}

/// Internal loader size configuration class
class _LoaderSize {
  final double size;
  final double height;
  final double strokeWidth;
  final double dotSize;
  final double messageSpacing;

  const _LoaderSize({
    required this.size,
    required this.height,
    required this.strokeWidth,
    required this.dotSize,
    required this.messageSpacing,
  });
}

/// Dots loader animation
class _DotsLoader extends StatefulWidget {
  final Color color;
  final double size;

  const _DotsLoader({
    required this.color,
    required this.size,
  });

  @override
  State<_DotsLoader> createState() => _DotsLoaderState();
}

class _DotsLoaderState extends State<_DotsLoader>
    with TickerProviderStateMixin {
  late List<AnimationController> _controllers;
  late List<Animation<double>> _animations;

  @override
  void initState() {
    super.initState();
    _controllers = List.generate(3, (index) {
      return AnimationController(
        duration: Duration(milliseconds: 600 + (index * 200)),
        vsync: this,
      );
    });
    
    _animations = _controllers.map((controller) {
      return Tween<double>(begin: 0.0, end: 1.0).animate(
        CurvedAnimation(parent: controller, curve: Curves.easeInOut),
      );
    }).toList();
    
    for (final controller in _controllers) {
      controller.repeat(reverse: true);
    }
  }

  @override
  void dispose() {
    for (final controller in _controllers) {
      controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(3, (index) {
        return AnimatedBuilder(
          animation: _animations[index],
          builder: (context, child) {
            return Container(
              margin: EdgeInsets.symmetric(horizontal: widget.size * 0.2),
              child: Transform.scale(
                scale: 0.5 + (_animations[index].value * 0.5),
                child: Container(
                  width: widget.size,
                  height: widget.size,
                  decoration: BoxDecoration(
                    color: widget.color,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            );
          },
        );
      }),
    );
  }
}

/// Pulse loader animation
class _PulseLoader extends StatefulWidget {
  final Color color;
  final double size;

  const _PulseLoader({
    required this.color,
    required this.size,
  });

  @override
  State<_PulseLoader> createState() => _PulseLoaderState();
}

class _PulseLoaderState extends State<_PulseLoader>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    );
    
    _animation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
    
    _controller.repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        return Container(
          width: widget.size,
          height: widget.size,
          decoration: BoxDecoration(
            color: widget.color.withOpacity(1.0 - _animation.value),
            shape: BoxShape.circle,
          ),
        );
      },
    );
  }
}

/// Spinner loader animation
class _SpinnerLoader extends StatefulWidget {
  final Color color;
  final double size;
  final double strokeWidth;

  const _SpinnerLoader({
    required this.color,
    required this.size,
    required this.strokeWidth,
  });

  @override
  State<_SpinnerLoader> createState() => _SpinnerLoaderState();
}

class _SpinnerLoaderState extends State<_SpinnerLoader>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 1200),
      vsync: this,
    );
    
    _controller.repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return RotationTransition(
      turns: _controller,
      child: CustomPaint(
        size: Size(widget.size, widget.size),
        painter: _SpinnerPainter(
          color: widget.color,
          strokeWidth: widget.strokeWidth,
        ),
      ),
    );
  }
}

/// Custom painter for spinner loader
class _SpinnerPainter extends CustomPainter {
  final Color color;
  final double strokeWidth;

  _SpinnerPainter({
    required this.color,
    required this.strokeWidth,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;

    final center = Offset(size.width / 2, size.height / 2);
    final radius = (size.width - strokeWidth) / 2;

    // Draw arc with gradient opacity
    final rect = Rect.fromCircle(center: center, radius: radius);
    canvas.drawArc(
      rect,
      0,
      2.5, // 270 degrees
      false,
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

/// Convenience loader constructors
class AppCircularLoader extends StatelessWidget {
  final AppLoaderSize size;
  final Color? color;
  final String? message;
  final bool showMessage;
  final double? width;
  final double? height;
  final EdgeInsetsGeometry? padding;
  final TextStyle? messageStyle;

  const AppCircularLoader({
    super.key,
    this.size = AppLoaderSize.medium,
    this.color,
    this.message,
    this.showMessage = false,
    this.width,
    this.height,
    this.padding,
    this.messageStyle,
  });

  @override
  Widget build(BuildContext context) {
    return AppLoader(
      type: AppLoaderType.circular,
      size: size,
      color: color,
      message: message,
      showMessage: showMessage,
      width: width,
      height: height,
      padding: padding,
      messageStyle: messageStyle,
    );
  }
}

class AppLinearLoader extends StatelessWidget {
  final AppLoaderSize size;
  final Color? color;
  final String? message;
  final bool showMessage;
  final double? width;
  final double? height;
  final EdgeInsetsGeometry? padding;
  final TextStyle? messageStyle;

  const AppLinearLoader({
    super.key,
    this.size = AppLoaderSize.medium,
    this.color,
    this.message,
    this.showMessage = false,
    this.width,
    this.height,
    this.padding,
    this.messageStyle,
  });

  @override
  Widget build(BuildContext context) {
    return AppLoader(
      type: AppLoaderType.linear,
      size: size,
      color: color,
      message: message,
      showMessage: showMessage,
      width: width,
      height: height,
      padding: padding,
      messageStyle: messageStyle,
    );
  }
}

class AppDotsLoader extends StatelessWidget {
  final AppLoaderSize size;
  final Color? color;
  final String? message;
  final bool showMessage;
  final double? width;
  final double? height;
  final EdgeInsetsGeometry? padding;
  final TextStyle? messageStyle;

  const AppDotsLoader({
    super.key,
    this.size = AppLoaderSize.medium,
    this.color,
    this.message,
    this.showMessage = false,
    this.width,
    this.height,
    this.padding,
    this.messageStyle,
  });

  @override
  Widget build(BuildContext context) {
    return AppLoader(
      type: AppLoaderType.dots,
      size: size,
      color: color,
      message: message,
      showMessage: showMessage,
      width: width,
      height: height,
      padding: padding,
      messageStyle: messageStyle,
    );
  }
}

/// Full screen loader overlay
class AppFullScreenLoader extends StatelessWidget {
  final String? message;
  final Color? backgroundColor;
  final Color? loaderColor;
  final AppLoaderType loaderType;
  final AppLoaderSize loaderSize;

  const AppFullScreenLoader({
    super.key,
    this.message,
    this.backgroundColor,
    this.loaderColor,
    this.loaderType = AppLoaderType.circular,
    this.loaderSize = AppLoaderSize.large,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: backgroundColor ?? Colors.black54,
      child: Center(
        child: Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.black26,
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: AppLoader(
            type: loaderType,
            size: loaderSize,
            color: loaderColor,
            message: message,
            showMessage: message != null,
          ),
        ),
      ),
    );
  }
}
