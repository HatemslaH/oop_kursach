'use strict';

const { safeMain, allow, ask, pathFromToolInput, isSkipZonePath } = require('./_lib');

safeMain((input) => {
  const filePath = pathFromToolInput(input.tool_input);

  if (!filePath || !isSkipZonePath(filePath)) {
    allow();
    return;
  }

  ask(
    'Edit targets an AGENTS.md skip zone. Please confirm.',
    `Path \`${filePath}\` is in the skip-by-default list ` +
      '(.dart_tool, build, failures/*.png).\n' +
      'Only continue if the user explicitly asked to work in this area.',
  );
});
