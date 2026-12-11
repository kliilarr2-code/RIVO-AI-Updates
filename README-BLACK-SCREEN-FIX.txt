RIVO AI - FIX FOR BLACK SCREEN IN INSTALLED EXE

This update fixes the production asset paths used by Vite when Electron opens
the built page with BrowserWindow.loadFile().

IMPORTANT:
1. Extract this ZIP.
2. Copy/replace the files into your existing RIVO-AI project folder.
3. Do not copy node_modules, dist, or release from the old folder; this ZIP
   intentionally excludes generated folders.
4. Open CMD in the RIVO-AI folder.
5. Run:
   npm install
   npm run dist:win
6. Install the newly generated setup from release.

The important change is vite.config.js: base is now "./".
The packaged Electron page is loaded from app.getAppPath()/dist/index.html.

Your user data (settings and chat history) is stored in Electron userData and
is not inside the project folder, so rebuilding does not intentionally delete it.
