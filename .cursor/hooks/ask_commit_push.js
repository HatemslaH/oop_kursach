'use strict';

const {
  safeMain,
  allow,
  ask,
  isDangerousGitCommand,
  isCommitOrPublishCommand,
} = require('./_lib');

safeMain((input) => {
  const command = String(input.command || '');

  // Опасные команды обрабатывает guard_git_dangerous (deny).
  if (isDangerousGitCommand(command) || !isCommitOrPublishCommand(command)) {
    allow();
    return;
  }

  ask(
    'Confirm publish/git write command before continuing.',
    `Command requires explicit user approval: \`${command}\`.\n` +
      'Do not create commits or PRs unless the user explicitly asked in this conversation.',
  );
});
