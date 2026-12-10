import path from 'node:path';
import { readFileSync } from 'node:fs';
import { JSDOM } from 'jsdom';
import { marked } from 'marked';

// Read documents as data. The checker never evaluates commands from an entry or scripts in a diagram.
function markdown(text) {
  return marked.lexer(text.replace(/<!--[\s\S]*?-->/g, ''));
}

function checkEntry(name, source, project) {
  const blocks = markdown(source);
  const sharedCommand = /^(?:&\s+|pwsh(?:\.exe)?\s+(?:-NoProfile\s+)?-File\s+)?(?<file>'(?:[^']|'')+'|"[^"$]+"|[\w./\\:-]+)\s+-Action\s+Brief\s+-ProjectRoot\s+\(Get-Location\)\.ProviderPath(?:\s+-ExpectedProjectKey\s+'(?<key>[a-z0-9_]+)')?$/i;
  const commands = blocks.filter(b => b.type === 'code' && /^(pwsh|powershell)$/i.test(b.lang));
  const bound = commands.some(b => {
    const args = sharedCommand.exec(b.text.trim())?.groups;
    if (!args) return false;
    const file = args.file.replace(/^['"]|['"]$/g, '').replaceAll("''", "'");
    return path.relative(project.script, path.resolve(project.root, file)) === '' &&
      (!args.key || args.key === project.key);
  });
  if (!bound) throw Error(name + ' needs an executable PowerShell Brief command for the shared script and the current checkout.');

  const prose = blocks.flatMap(b => b.type === 'list' ? b.items.map(item => item.text) :
    b.type === 'paragraph' ? [b.text] : []);
  const sentences = prose.flatMap(p => p.replace(/\s+/g, ' ').split(/(?<=[.!?])\s+/))
    .filter(s => !/\b(?:do not|don't|never|skip|ignore)\s+(?:run|running|giving|give|send|apply|read|use|follow|provide)\b/i.test(s));
  const triggers = sentences.filter(s => /briefing|checkpoint|reread/i.test(s));
  const checks = [
    ['decision or revision trigger', triggers, /\bdecision(?:s)?\b/i, /\brevis|\bnew\b|\bmade\b|\bchange/i],
    ['completed step trigger', triggers, /\bstep/i, /\bcomplet|\bfinish|\bclos/i],
    ['weakened verified claim trigger', triggers, /\bevidence\b/i, /weaken|invalidat|contradict/i, /verified/i],
    ['shared naming instructions', sentences, /docs\/naming\.md/i, /\bread|\bapply|\bfollow|\bconsult|\buse\b/i],
    ['summary and next steps at completion and input', sentences, /\bgive|\bsend|\bprovide|\binclude|\breport/i, /summary|overview/i, /next\s+(?:steps?|actions?)/i, /\bstep/i, /\binput\b/i],
    ['decision brief', sentences, /decision brief/i, /\buse\b|\bgive\b|\bprovide\b|\bsend\b/i],
    ['in-house fresh review', sentences, /fresh review/i, /reviewer|in this tool|in.house|same tool/i],
    ['Git publication rule', sentences, /docs\/commit-and-push\.md/i, /\bapply|\bfollow|\buse\b/i],
    ['pre-edit Readiness', sentences, /\bbefore\b/i, /\b(product|code|coding)\b/i, /-Action\s+Readiness\b/i],
  ];
  for (const [obligation, candidates, ...patterns] of checks) {
    if (!candidates.some(s => patterns.every(p => p.test(s)))) {
      throw Error(name + ' is missing the shared instruction for ' + obligation + '.');
    }
  }
}

function checkRegistration(plan, current) {
  if (current === 'None') return;
  const [id, ...rest] = current.split(' — ');
  const title = rest.join(' — ').replaceAll('&#124;', '|');
  const registrations = [];
  for (const block of markdown(plan)) {
    if (block.type === 'list') {
      for (const item of block.items) {
        const definition = /^\*\*(P\d+-(?:G|S\d+))\*\*\s+—\s+\*\*(.+?)\*\*(?:[.!?](?=\s|$)|$)/.exec(item.text);
        if (definition?.[1] === id) registrations.push(definition[2]);
      }
    } else if (block.type === 'heading' && block.text.startsWith(id + ' — ')) {
      registrations.push(block.text.slice(id.length + 3));
    } else if (block.type === 'table') {
      const work = block.header.findIndex(c => /^(?:work |step )?id$/i.test(c.text));
      const label = block.header.findIndex(c => /^(?:registered )?title$/i.test(c.text));
      if (work < 0 || label < 0) continue;
      for (const row of block.rows) {
        if (row[work].text === id) registrations.push(row[label].text);
      }
    }
  }
  if (registrations.length !== 1 || registrations[0].replaceAll('&#124;', '|') !== title) {
    throw Error('CURRENT_PLAN.md must register ' + current + ' exactly once in its roadmap with that ID and title.');
  }
}

async function checkFlow(project) {
  const blocks = markdown(project.architecture);
  const headings = blocks.filter(b => b.type === 'heading' && b.depth === 2 && b.text === project.heading);
  if (headings.length !== 1) throw Error('SYSTEM_ARCHITECTURE.md needs one Project flow section.');
  const section = [];
  for (const block of blocks.slice(blocks.indexOf(headings[0]) + 1)) {
    if (block.type === 'heading' && block.depth <= 2) break;
    section.push(block);
  }
  const sources = [];
  let linked = false;
  marked.walkTokens(section, token => {
    if (token.type === 'link' && token.href === project.flowPath) linked = true;
    if (token.type === 'code' && token.lang === 'mermaid') {
      const fence = token.raw.trimStart().match(/^(`{3,}|~{3,})/)?.[1];
      if (!fence || !token.raw.trimEnd().split(/\r?\n/).at(-1).trim().startsWith(fence)) {
        throw Error('SYSTEM_ARCHITECTURE.md contains an unclosed Mermaid fence.');
      }
      sources.push({ location: 'SYSTEM_ARCHITECTURE.md', text: token.text });
    }
  });
  const dom = new JSDOM(project.html ?? '');
  try {
    if (linked) {
      if (project.html == null) throw Error('Missing linked diagram ' + project.flowPath + '.');
      const doc = dom.window.document;
      const diagrams = [...doc.querySelectorAll('.mermaid, script[type="text/mermaid"]')];
      for (const el of diagrams) sources.push({ location: project.flowPath, text: el.textContent });
      if (!diagrams.length && !doc.querySelector('svg :is(path,line,polyline,polygon,rect,circle,ellipse,text,use), img[src], object[data], canvas, [role="img"][aria-label]')) {
        throw Error(project.flowPath + ' needs a project visual or a Mermaid source.');
      }
    } else if (!sources.length) {
      throw Error('SYSTEM_ARCHITECTURE.md needs a Mermaid diagram in the Project flow section.');
    }
    if (!sources.length) return;
    globalThis.window = dom.window;
    globalThis.document = dom.window.document;
    const { default: mermaid } = await import('mermaid');
    mermaid.initialize({ startOnLoad: false, securityLevel: 'strict' });
    for (const { location, text } of sources) {
      try {
        await mermaid.parse(text);
      } catch (error) {
        throw Error(location + ' has invalid Mermaid syntax. ' + error.message);
      }
    }
  } finally {
    dom.window.close();
  }
}

try {
  const project = JSON.parse(readFileSync(0, 'utf8').replace(/^\uFEFF/, ''));
  for (const [name, text] of Object.entries(project.entries)) checkEntry(name, text, project);
  checkRegistration(project.plan, project.step);
  await checkFlow(project);
} catch (error) {
  console.error(error.message);
  process.exitCode = 1;
}
