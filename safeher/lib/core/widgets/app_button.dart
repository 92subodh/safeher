import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

/// Custom button widget for SafeHer app
class AppButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final AppButtonType type;
  final AppButtonSize size;
  final bool isLoading;
  final bool isDisabled;
  final IconData? icon;
  final double? width;
  final double? height;
  final EdgeInsetsGeometry? padding;
  final BorderRadius? borderRadius;
  final Color? customColor;
  final TextStyle? textStyle;
  final Widget? child;

  const AppButton({
    super.key,
    required this.text,
    this.onPressed,
    this.type = AppButtonType.primary,
    this.size = AppButtonSize.medium,
    this.isLoading = false,
    this.isDisabled = false,
    this.icon,
    this.width,
    this.height,
    this.padding,
    this.borderRadius,
    this.customColor,
    this.textStyle,
    this.child,
  });

  @override
  Widget build(BuildContext context) {
    final isEnabled = onPressed != null && !isDisabled && !isLoading;
    
    // Determine button style based on type
    final buttonStyle = _getButtonStyle(context);
    
    // Determine button size
    final buttonSize = _getButtonSize();
    
    // Determine content
    final buttonContent = _buildButtonContent();
    
    // Build button based on type
    switch (type) {
      case AppButtonType.primary:
        return SizedBox(
          width: width,
          height: height ?? buttonSize.height,
          child: ElevatedButton(
            onPressed: isEnabled ? onPressed : null,
            style: buttonStyle,
            child: buttonContent,
          ),
        );
        
      case AppButtonType.secondary:
        return SizedBox(
          width: width,
          height: height ?? buttonSize.height,
          child: OutlinedButton(
            onPressed: isEnabled ? onPressed : null,
            style: buttonStyle,
            child: buttonContent,
          ),
        );
        
      case AppButtonType.text:
        return SizedBox(
          width: width,
          height: height ?? buttonSize.height,
          child: TextButton(
            onPressed: isEnabled ? onPressed : null,
            style: buttonStyle,
            child: buttonContent,
          ),
        );
        
      case AppButtonType.icon:
        return SizedBox(
          width: width ?? buttonSize.height,
          height: height ?? buttonSize.height,
          child: FloatingActionButton(
            onPressed: isEnabled ? onPressed : null,
            backgroundColor: buttonStyle.backgroundColor?.resolve({}),
            foregroundColor: buttonStyle.foregroundColor?.resolve({}),
            elevation: buttonStyle.elevation?.resolve({}) ?? 0,
            shape: RoundedRectangleBorder(
              borderRadius: borderRadius ?? BorderRadius.circular(buttonSize.height / 2),
            ),
            child: buttonContent,
          ),
        );
        
      case AppButtonType.emergency:
        return SizedBox(
          width: width,
          height: height ?? buttonSize.height,
          child: ElevatedButton(
            onPressed: isEnabled ? onPressed : null,
            style: buttonStyle.copyWith(
              backgroundColor: MaterialStateProperty.all(AppColors.emergency),
              foregroundColor: MaterialStateProperty.all(Colors.white),
            ),
            child: buttonContent,
          ),
        );
        
      case AppButtonType.success:
        return SizedBox(
          width: width,
          height: height ?? buttonSize.height,
          child: ElevatedButton(
            onPressed: isEnabled ? onPressed : null,
            style: buttonStyle.copyWith(
              backgroundColor: MaterialStateProperty.all(AppColors.success),
              foregroundColor: MaterialStateProperty.all(Colors.white),
            ),
            child: buttonContent,
          ),
        );
        
      case AppButtonType.warning:
        return SizedBox(
          width: width,
          height: height ?? buttonSize.height,
          child: ElevatedButton(
            onPressed: isEnabled ? onPressed : null,
            style: buttonStyle.copyWith(
              backgroundColor: MaterialStateProperty.all(AppColors.warning),
              foregroundColor: MaterialStateProperty.all(Colors.white),
            ),
            child: buttonContent,
          ),
        );
    }
  }
  
  /// Build button content with icon and text
  Widget _buildButtonContent() {
    if (isLoading) {
      return SizedBox(
        width: 20,
        height: 20,
        child: CircularProgressIndicator(
          strokeWidth: 2,
          valueColor: AlwaysStoppedAnimation<Color>(
            type == AppButtonType.primary || type == AppButtonType.emergency || 
            type == AppButtonType.success || type == AppButtonType.warning
                ? Colors.white
                : AppColors.primary,
          ),
        ),
      );
    }
    
    if (child != null) {
      return child!;
    }
    
    if (icon != null) {
      return Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: _getButtonSize().iconSize),
          const SizedBox(width: 8),
          Text(text, style: textStyle ?? _getTextStyle()),
        ],
      );
    }
    
    return Text(text, style: textStyle ?? _getTextStyle());
  }
  
  /// Get button style based on type
  ButtonStyle _getButtonStyle(BuildContext context) {
    final buttonSize = _getButtonSize();
    
    switch (type) {
      case AppButtonType.primary:
        return ElevatedButton.styleFrom(
          backgroundColor: customColor ?? AppColors.buttonPrimary,
          foregroundColor: Colors.white,
          elevation: 2,
          shadowColor: AppColors.shadowMedium,
          shape: RoundedRectangleBorder(
            borderRadius: borderRadius ?? BorderRadius.circular(buttonSize.borderRadius),
          ),
          padding: padding ?? buttonSize.padding,
          textStyle: textStyle ?? _getTextStyle(),
        );
        
      case AppButtonType.secondary:
        return OutlinedButton.styleFrom(
          foregroundColor: customColor ?? AppColors.buttonSecondary,
          side: BorderSide(
            color: customColor ?? AppColors.buttonSecondary,
            width: 2,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: borderRadius ?? BorderRadius.circular(buttonSize.borderRadius),
          ),
          padding: padding ?? buttonSize.padding,
          textStyle: textStyle ?? _getTextStyle(),
        );
        
      case AppButtonType.text:
        return TextButton.styleFrom(
          foregroundColor: customColor ?? AppColors.buttonPrimary,
          shape: RoundedRectangleBorder(
            borderRadius: borderRadius ?? BorderRadius.circular(buttonSize.borderRadius),
          ),
          padding: padding ?? buttonSize.padding,
          textStyle: textStyle ?? _getTextStyle(),
        );
        
      case AppButtonType.icon:
        return ElevatedButton.styleFrom(
          backgroundColor: customColor ?? AppColors.buttonPrimary,
          foregroundColor: Colors.white,
          elevation: 6,
          shadowColor: AppColors.shadowDark,
          shape: RoundedRectangleBorder(
            borderRadius: borderRadius ?? BorderRadius.circular(buttonSize.height / 2),
          ),
          padding: padding ?? buttonSize.padding,
        );
        
      case AppButtonType.emergency:
        return ElevatedButton.styleFrom(
          backgroundColor: AppColors.emergency,
          foregroundColor: Colors.white,
          elevation: 4,
          shadowColor: AppColors.emergency.withOpacity(0.3),
          shape: RoundedRectangleBorder(
            borderRadius: borderRadius ?? BorderRadius.circular(buttonSize.borderRadius),
          ),
          padding: padding ?? buttonSize.padding,
          textStyle: textStyle ?? _getTextStyle(),
        );
        
      case AppButtonType.success:
        return ElevatedButton.styleFrom(
          backgroundColor: AppColors.success,
          foregroundColor: Colors.white,
          elevation: 2,
          shadowColor: AppColors.shadowMedium,
          shape: RoundedRectangleBorder(
            borderRadius: borderRadius ?? BorderRadius.circular(buttonSize.borderRadius),
          ),
          padding: padding ?? buttonSize.padding,
          textStyle: textStyle ?? _getTextStyle(),
        );
        
      case AppButtonType.warning:
        return ElevatedButton.styleFrom(
          backgroundColor: AppColors.warning,
          foregroundColor: Colors.white,
          elevation: 2,
          shadowColor: AppColors.shadowMedium,
          shape: RoundedRectangleBorder(
            borderRadius: borderRadius ?? BorderRadius.circular(buttonSize.borderRadius),
          ),
          padding: padding ?? buttonSize.padding,
          textStyle: textStyle ?? _getTextStyle(),
        );
    }
  }
  
  /// Get button size configuration
  _ButtonSize _getButtonSize() {
    switch (size) {
      case AppButtonSize.small:
        return _ButtonSize(
          height: 36,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          borderRadius: 8,
          iconSize: 16,
        );
        
      case AppButtonSize.medium:
        return _ButtonSize(
          height: 48,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          borderRadius: 12,
          iconSize: 20,
        );
        
      case AppButtonSize.large:
        return _ButtonSize(
          height: 56,
          padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
          borderRadius: 16,
          iconSize: 24,
        );
    }
  }
  
  /// Get text style for button
  TextStyle _getTextStyle() {
    switch (size) {
      case AppButtonSize.small:
        return const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w500,
        );
        
      case AppButtonSize.medium:
        return const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w600,
        );
        
      case AppButtonSize.large:
        return const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w600,
        );
    }
  }
}

/// Button type enum
enum AppButtonType {
  primary,
  secondary,
  text,
  icon,
  emergency,
  success,
  warning,
}

/// Button size enum
enum AppButtonSize {
  small,
  medium,
  large,
}

/// Internal button size configuration class
class _ButtonSize {
  final double height;
  final EdgeInsetsGeometry padding;
  final double borderRadius;
  final double iconSize;

  const _ButtonSize({
    required this.height,
    required this.padding,
    required this.borderRadius,
    required this.iconSize,
  });
}

/// Convenience button constructors
class AppButtonPrimary extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final AppButtonSize size;
  final bool isLoading;
  final bool isDisabled;
  final IconData? icon;
  final double? width;
  final double? height;
  final EdgeInsetsGeometry? padding;
  final BorderRadius? borderRadius;
  final Color? customColor;
  final TextStyle? textStyle;

  const AppButtonPrimary({
    super.key,
    required this.text,
    this.onPressed,
    this.size = AppButtonSize.medium,
    this.isLoading = false,
    this.isDisabled = false,
    this.icon,
    this.width,
    this.height,
    this.padding,
    this.borderRadius,
    this.customColor,
    this.textStyle,
  });

  @override
  Widget build(BuildContext context) {
    return AppButton(
      text: text,
      onPressed: onPressed,
      type: AppButtonType.primary,
      size: size,
      isLoading: isLoading,
      isDisabled: isDisabled,
      icon: icon,
      width: width,
      height: height,
      padding: padding,
      borderRadius: borderRadius,
      customColor: customColor,
      textStyle: textStyle,
    );
  }
}

class AppButtonSecondary extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final AppButtonSize size;
  final bool isLoading;
  final bool isDisabled;
  final IconData? icon;
  final double? width;
  final double? height;
  final EdgeInsetsGeometry? padding;
  final BorderRadius? borderRadius;
  final Color? customColor;
  final TextStyle? textStyle;

  const AppButtonSecondary({
    super.key,
    required this.text,
    this.onPressed,
    this.size = AppButtonSize.medium,
    this.isLoading = false,
    this.isDisabled = false,
    this.icon,
    this.width,
    this.height,
    this.padding,
    this.borderRadius,
    this.customColor,
    this.textStyle,
  });

  @override
  Widget build(BuildContext context) {
    return AppButton(
      text: text,
      onPressed: onPressed,
      type: AppButtonType.secondary,
      size: size,
      isLoading: isLoading,
      isDisabled: isDisabled,
      icon: icon,
      width: width,
      height: height,
      padding: padding,
      borderRadius: borderRadius,
      customColor: customColor,
      textStyle: textStyle,
    );
  }
}

class AppButtonEmergency extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final AppButtonSize size;
  final bool isLoading;
  final bool isDisabled;
  final IconData? icon;
  final double? width;
  final double? height;
  final EdgeInsetsGeometry? padding;
  final BorderRadius? borderRadius;
  final TextStyle? textStyle;

  const AppButtonEmergency({
    super.key,
    required this.text,
    this.onPressed,
    this.size = AppButtonSize.medium,
    this.isLoading = false,
    this.isDisabled = false,
    this.icon,
    this.width,
    this.height,
    this.padding,
    this.borderRadius,
    this.textStyle,
  });

  @override
  Widget build(BuildContext context) {
    return AppButton(
      text: text,
      onPressed: onPressed,
      type: AppButtonType.emergency,
      size: size,
      isLoading: isLoading,
      isDisabled: isDisabled,
      icon: icon,
      width: width,
      height: height,
      padding: padding,
      borderRadius: borderRadius,
      textStyle: textStyle,
    );
  }
}
