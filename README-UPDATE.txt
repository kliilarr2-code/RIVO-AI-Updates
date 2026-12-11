RIVO AI — COMPLETE REDESIGN

Files replaced:
- src/App.jsx
- src/styles.css
- electron/main.cjs

Existing project files retained:
- electron/preload.cjs
- src/main.jsx
- index.html
- vite.config.js
- package.json

INSTALL / RUN (Windows):
1. Back up your current RIVO project folder.
2. Replace the matching files with the files in this update.
3. Open a terminal in the project folder.
4. Run: npm install
5. Run: npm run dev

AGENT FIX:
- Smaller project snapshot to fit local model context.
- Ollama JSON output mode for agent plans.
- Stronger instructions requiring useful file actions for normal build tasks.
- Automatic repair retry for malformed or empty plans.
- Existing approval-before-write flow and workspace path protections remain.

DESIGN:
- Fully redesigned dark premium workspace.
- New chat home, quick prompts, message layout and composer.
- New Desktop Agent command center, workspace picker, plan preview and apply flow.
- Redesigned provider settings and connection status.

IMPORTANT:
The Desktop Agent currently creates folders and writes project files only inside the selected workspace. It does not control other desktop applications or run arbitrary system commands.
