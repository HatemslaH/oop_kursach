'use strict';

const {
  safeMain,
  respond,
  pathFromToolInput,
  isArchitectureRelevantPath,
  architectureNudge,
} = require('./_lib');

safeMain((input) => {
  const filePath = pathFromToolInput(input.tool_input);

  if (!filePath || !isArchitectureRelevantPath(filePath)) {
    respond({});
    return;
  }

  respond({
    additional_context: `${architectureNudge}\nEdited path: ${filePath}`,
  });
});
