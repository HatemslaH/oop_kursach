'use strict';

const { safeMain, allow, deny, isDangerousGitCommand } = require('./_lib');

safeMain((input) => {
  const command = String(input.command || '');

  if (!isDangerousGitCommand(command)) {
    allow();
    return;
  }

  deny(
    'Dangerous git command blocked by project hook.',
    `Blocked shell command: \`${command}\`.\n` +
      'Project policy forbids force push, hard reset, git clean -f, ' +
      'commit --amend, --no-verify, and --no-gpg-sign unless the user ' +
      'explicitly requested that exact operation.\n' +
      'Use a safe alternative, or ask the user to confirm the destructive command.',
  );
});
