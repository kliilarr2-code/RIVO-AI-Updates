RIVO AI — CHAT HISTORY UPDATE

What changed:
- Conversations are saved automatically as you chat.
- Recent conversations appear in the left sidebar.
- Click any saved conversation to reopen it.
- New conversation starts a separate chat without deleting older chats.
- History is stored locally in Electron userData as rivo-chats.json.
- Keeps up to 100 conversations and the latest 500 messages per conversation.

Install:
1. Back up your RIVO project folder.
2. Replace src/App.jsx, src/styles.css, electron/main.cjs, and electron/preload.cjs.
3. Run npm install only if your dependencies are missing.
4. Run npm run dev.

Existing chat history is not deleted by this update.
