import 'dart:io';
import 'dart:ui' as ui;
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_test/flutter_test.dart';

void main(){
 test('Render the project mascot at each launcher size',() async {
 final picture=await vg.loadPicture(SvgStringLoader(File('assets/bunny.svg').readAsStringSync()),null);
 for(final size in [32,180,192,512]){
 final recorder=ui.PictureRecorder();
 final canvas=ui.Canvas(recorder);
 canvas.drawColor(const ui.Color(0xffdef6eb),ui.BlendMode.src);
 canvas.scale(size/210);
 canvas.drawPicture(picture.picture);
 final frame=recorder.endRecording();
 final img=await frame.toImage(size,size);
 final data=await img.toByteData(format:ui.ImageByteFormat.png);
 File(size==32?'web/favicon.png':'web/icons/Icon-$size.png').writeAsBytesSync(data!.buffer.asUint8List());
 img.dispose();frame.dispose();
 }
 picture.picture.dispose();
 });
}
