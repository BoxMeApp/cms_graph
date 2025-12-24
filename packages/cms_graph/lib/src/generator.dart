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
    if (element is! ClassElement) {
      throw InvalidGenerationSourceError(
        'Generator can only target classes.',
        element: element,
      );
    }
    final cmsSuper = element.allSupertypes.firstWhere(
      (t) => t.element.name == 'Cms',
      orElse: () => throw InvalidGenerationSourceError(
        '@cmsGraph can only be applied to classes extending Cms.',
        element: element,
      ),
    );

    final stateType = cmsSuper.typeArguments[0];
    final actionType = cmsSuper.typeArguments[1];

    final stateElement = stateType.element;
    final actionElement = actionType.element;

    if (stateElement == null) {
      throw InvalidGenerationSourceError(
        'Could not resolve state type.',
        element: element,
      );
    }

    final state = States.fromElement(stateElement);

    print(state);
    // Ta-da! Right now we just print the class name.
    // We'll generate actual code in a moment.
    return "const hello = 1;";
  }
}

class States {
  final Element element;
  final List<String> values;
  final String name;
  final Map<String, String> aliases;
  States({
    required this.element,
    required this.values,
    required this.name,
    Map<String, String>? aliases,
  }) : aliases = aliases ?? {};

  factory States.fromElement(Element element) {
    if (element is! ClassElement) {
      return .new(
        element: element,
        values: [element.displayName],
        name: element.displayName,
      );
    }
    if (!element.isSealed) {
      return .new(
        element: element,
        values: [element.displayName],
        name: element.displayName,
      );
    }

    final subclasses = element.library.classes.where((c) {
      // print(c.allSupertypes);
      return c.allSupertypes.any((t) => t.element == element);
    }).toList();
    final values = subclasses.map((c) => c.name!).toList();

    final alias = Map.fromEntries(() sync* {
      for (final ctor in element.constructors) {
        final redirected = ctor.redirectedConstructor;
        if (redirected == null) continue;

        final implClass = redirected.enclosingElement;
        if (ctor.name?.isEmpty ?? true) continue;
        yield MapEntry(implClass.name!, ctor.name!);
      }
    }());

    return .new(
      element: element,
      values: values,
      name: element.displayName,
      aliases: alias,
    );
  }

  @override
  String toString() => values.length == 1
      ? name
      : '''
$name = ${values.join(' | ')}
where
${aliases.entries.map((e) => '  ${e.key} = ${e.value}').join('\n')}
''';
}

class Actions {
  final Element element;
  Actions(this.element);
}

class Graph {
  final String? name;
  final ClassElement element;
  Graph({required this.element, String? name}) : name = name ?? element.name;
}
