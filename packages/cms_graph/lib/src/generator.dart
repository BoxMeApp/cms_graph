import 'package:source_gen/source_gen.dart';
import 'package:analyzer/dart/element/element.dart';
import 'package:build/build.dart';

import 'package:cms_annotation/cms_annotation.dart';

class CmsGraphGenerator extends GeneratorForAnnotation<CmsGraph> {
  @override
  Object generateForAnnotatedElement(
    Element element,
    ConstantReader annotation,
    BuildStep buildStep,
  ) {
    final className = element.displayName;
    print(className);
    // Ta-da! Right now we just print the class name.
    // We'll generate actual code in a moment.
    return "const hello = '$className';";
  }
}
