import 'package:diverse_dream/presentation/theme/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class StrokeTextPostfixWidget extends StatefulWidget {
  const StrokeTextPostfixWidget({
    super.key,
    Color? textColor,
    Color? strokeColor,
    required this.text,
    double? textSize,
  }) : textColor = textColor ?? Colors.white,
       strokeColor = strokeColor ?? const Color(0xFFFF9C00),
       textSize = textSize ?? 31.0;

  final Color textColor;
  final Color strokeColor;
  final String? text;
  final double textSize;

  @override
  State<StrokeTextPostfixWidget> createState() =>
      _StrokeTextPostfixWidgetState();
}

class _StrokeTextPostfixWidgetState extends State<StrokeTextPostfixWidget> {
  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
  }

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: AlignmentDirectional(0.0, 0.0),
      children: [
        Align(
          alignment: AlignmentDirectional(0.0, 0.0),
          child: Text(
            '${widget.text}',
            textAlign: TextAlign.center,
            maxLines: 1,
            style: FlutterFlowTheme.of(context).displayLarge.override(
              font: GoogleFonts.rubik(
                fontWeight:
                    FlutterFlowTheme.of(context).displayLarge.fontWeight,
                fontStyle: FlutterFlowTheme.of(context).displayLarge.fontStyle,
              ),
              color: widget.strokeColor,
              fontSize: widget.textSize,
              letterSpacing: 0.0,
              fontWeight: FlutterFlowTheme.of(context).displayLarge.fontWeight,
              fontStyle: FlutterFlowTheme.of(context).displayLarge.fontStyle,
              shadows: [
                Shadow(
                  color: widget.strokeColor,
                  offset: Offset(0.0, 1.0),
                  blurRadius: 0.0,
                ),
                Shadow(
                  color: widget.strokeColor,
                  offset: Offset(1.0, 1.0),
                  blurRadius: 0.0,
                ),
                Shadow(
                  color: widget.strokeColor,
                  offset: Offset(1.0, 0.0),
                  blurRadius: 0.0,
                ),
                Shadow(
                  color: widget.strokeColor,
                  offset: Offset(1.0, -1.0),
                  blurRadius: 0.0,
                ),
                Shadow(
                  color: widget.strokeColor,
                  offset: Offset(0.0, -1.0),
                  blurRadius: 0.0,
                ),
                Shadow(
                  color: widget.strokeColor,
                  offset: Offset(-1.0, -1.0),
                  blurRadius: 0.0,
                ),
                Shadow(
                  color: widget.strokeColor,
                  offset: Offset(-1.0, 0.0),
                  blurRadius: 0.0,
                ),
                Shadow(
                  color: widget.strokeColor,
                  offset: Offset(-1.0, 1.0),
                  blurRadius: 0.0,
                ),
                Shadow(
                  color: widget.strokeColor,
                  offset: Offset(1.0, 2.0),
                  blurRadius: 0.0,
                ),
                Shadow(
                  color: widget.strokeColor,
                  offset: Offset(0.0, 2.0),
                  blurRadius: 0.0,
                ),
                Shadow(
                  color: widget.strokeColor,
                  offset: Offset(-1.0, 2.0),
                  blurRadius: 0.0,
                ),
              ],
            ),
          ),
        ),
        Align(
          alignment: AlignmentDirectional(0.0, 0.0),
          child: Text(
            '${widget.text}',
            textAlign: TextAlign.center,
            maxLines: 1,
            style: FlutterFlowTheme.of(context).displayLarge.override(
              font: GoogleFonts.rubik(
                fontWeight:
                    FlutterFlowTheme.of(context).displayLarge.fontWeight,
                fontStyle: FlutterFlowTheme.of(context).displayLarge.fontStyle,
              ),
              color: widget.textColor,
              fontSize: widget.textSize,
              letterSpacing: 0.0,
              fontWeight: FlutterFlowTheme.of(context).displayLarge.fontWeight,
              fontStyle: FlutterFlowTheme.of(context).displayLarge.fontStyle,
            ),
          ),
        ),
      ],
    );
  }
}
