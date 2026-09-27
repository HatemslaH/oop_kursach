'use strict';

const {
  safeMain,
  isDartSourcePath,
  resolveExistingFile,
  runDartFormat,
} = require('./_lib');

safeMain((input) => {
  const filePath = String(input.file_path || '');
  if (!filePath || !isDartSourcePath(filePath)) {
    return;
  }

  const resolved = resolveExistingFile(filePath, input.workspace_roots);
  runDartFormat(resolved);
});
