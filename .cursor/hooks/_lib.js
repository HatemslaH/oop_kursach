'use strict';

const fs = require('fs');
const path = require('path');
const { spawnSync } = require('child_process');

function readStdinSync() {
  try {
    const raw = fs.readFileSync(0, 'utf8').trim();
    if (!raw) return {};
    return JSON.parse(raw);
  } catch {
    return {};
  }
}

function respond(obj) {
  process.stdout.write(JSON.stringify(obj));
}

function allow() {
  respond({ permission: 'allow' });
}

function deny(userMessage, agentMessage) {
  respond({
    permission: 'deny',
    user_message: userMessage,
    agent_message: agentMessage || userMessage,
  });
}

function ask(userMessage, agentMessage) {
  respond({
    permission: 'ask',
    user_message: userMessage,
    agent_message: agentMessage || userMessage,
  });
}

function normalizePath(p) {
  return String(p || '').replace(/\\/g, '/');
}

function pathFromToolInput(toolInput) {
  if (!toolInput || typeof toolInput !== 'object') return '';
  return String(
    toolInput.path ||
      toolInput.target_notebook ||
      toolInput.file_path ||
      toolInput.uri ||
      '',
  );
}

function isGeneratedPath(filePath) {
  const p = normalizePath(filePath).toLowerCase();
  if (p.endsWith('.g.dart')) return true;
  const fileName = p.split('/').pop() || '';
  if (fileName.startsWith('frb_generated') || fileName.includes('frb_generated.')) {
    return true;
  }
  if (p.includes('/frb_generated')) return true;
  return false;
}

function isDartSourcePath(filePath) {
  const p = normalizePath(filePath).toLowerCase();
  return p.endsWith('.dart') && !isGeneratedPath(p);
}

function isSkipZonePath(filePath) {
  // Нормализуем и к absolute-like виду с ведущим /, чтобы матчить и relative paths.
  const p = `/${normalizePath(filePath)}`.replace(/\/+/g, '/');
  const segments = p.split('/').filter(Boolean);

  if (segments.includes('.dart_tool')) return true;
  if (segments.includes('build')) return true;
  if (p.includes('/failures/') && p.toLowerCase().endsWith('.png')) return true;
  return false;
}

function isArchitectureRelevantPath(filePath) {
  const p = normalizePath(filePath);
  if (!isDartSourcePath(p)) return false;
  return /(^|\/)lib\//.test(p);
}

const DANGEROUS_GIT = [
  /\bgit\b[\s\S]*\bpush\b[\s\S]*(--force\b|-f\b)/i,
  /\bgit\b[\s\S]*\breset\b[\s\S]*--hard\b/i,
  /\bgit\b[\s\S]*\bclean\b[\s\S]*-[a-zA-Z]*f/i,
  /\bgit\b[\s\S]*\bcommit\b[\s\S]*--amend\b/i,
  /\bgit\b[\s\S]*--no-verify\b/i,
  /\bgit\b[\s\S]*--no-gpg-sign\b/i,
];

function isDangerousGitCommand(command) {
  const collapsed = String(command || '').replace(/\s+/g, ' ').trim();
  return DANGEROUS_GIT.some((re) => re.test(collapsed));
}

function isCommitOrPublishCommand(command) {
  const collapsed = String(command || '').replace(/\s+/g, ' ').trim();
  if (/\bgit\b[\s\S]*\bcommit\b/i.test(collapsed)) return true;
  if (/\bgit\b[\s\S]*\bpush\b/i.test(collapsed)) return true;
  if (/\bgh\b[\s\S]*\bpr\b[\s\S]*\bcreate\b/i.test(collapsed)) return true;
  return false;
}

function findDartBinary() {
  const pathEnv = process.env.PATH || '';
  const dirs = pathEnv.split(path.delimiter).filter(Boolean);
  const names =
    process.platform === 'win32'
      ? ['dart.bat', 'dart.exe', 'dart.cmd', 'dart']
      : ['dart'];

  for (const dir of dirs) {
    for (const name of names) {
      const candidate = path.join(dir, name);
      try {
        if (fs.existsSync(candidate) && fs.statSync(candidate).isFile()) {
          return candidate;
        }
      } catch {
        // ignore
      }
    }
  }
  return null;
}

function runDartFormat(filePath) {
  const dart = findDartBinary();
  if (!dart) return;
  spawnSync(dart, ['format', filePath], {
    stdio: 'ignore',
    windowsHide: true,
    shell: process.platform === 'win32',
  });
}

function resolveExistingFile(filePath, workspaceRoots) {
  const candidates = [filePath];
  if (Array.isArray(workspaceRoots)) {
    for (const root of workspaceRoots) {
      if (!root) continue;
      candidates.push(path.join(String(root), filePath));
    }
  }
  for (const candidate of candidates) {
    try {
      if (fs.existsSync(candidate) && fs.statSync(candidate).isFile()) {
        return path.resolve(candidate);
      }
    } catch {
      // ignore
    }
  }
  return path.resolve(filePath);
}

const architectureNudge = [
  'Architecture reminder (oop_kursach):',
  '- Keep UI, domain logic, and data layers separated under lib/ as the project grows.',
  '- Prefer package imports (`package:oop_kursach/...`) over long relative paths.',
  '- Do not hand-edit *.g.dart; regenerate via build_runner when code generation is added.',
].join('\n');

const sessionChecklist = [
  'oop_kursach session checklist:',
  '- Run `flutter pub get` from the repo root.',
  '- Do not hand-edit generated files (*.g.dart).',
  '- Code comments in Russian; do not create commits unless the user explicitly asked.',
  '- Formatter: page width 120, trailing commas automate (see analysis_options.yaml).',
].join('\n');

function safeMain(fn) {
  try {
    fn(readStdinSync());
  } catch (err) {
    try {
      process.stderr.write(`hook error: ${err && err.stack ? err.stack : err}\n`);
    } catch {
      // ignore
    }
    allow();
  }
}

module.exports = {
  respond,
  allow,
  deny,
  ask,
  normalizePath,
  pathFromToolInput,
  isGeneratedPath,
  isDartSourcePath,
  isSkipZonePath,
  isArchitectureRelevantPath,
  isDangerousGitCommand,
  isCommitOrPublishCommand,
  runDartFormat,
  resolveExistingFile,
  architectureNudge,
  sessionChecklist,
  safeMain,
};
