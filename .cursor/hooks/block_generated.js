'use strict';

const { safeMain, allow, deny, pathFromToolInput, isGeneratedPath } = require('./_lib');

safeMain((input) => {
  const toolName = String(input.tool_name || '');
  const filePath = pathFromToolInput(input.tool_input);

  if (!filePath || !isGeneratedPath(filePath)) {
    allow();
    return;
  }

  deny(
    `Blocked edit of generated file: ${filePath}`,
    `Do not hand-edit generated file "${filePath}" (tool: ${toolName}). ` +
      'Regenerate instead: for @Entity / *.g.dart use ' +
      '`dart run build_runner build --delete-conflicting-outputs` ' +
      'in the owning package (or `dart run tools/generate_all.dart`). ' +
      'For FRB (`frb_generated.*`) use `flutter_rust_bridge_codegen generate`. ' +
      'Commit objectbox-model.json, never commit objectbox.g.dart.',
  );
});
