---
name: myflow
description: Installs myFlow, a free SAP Cloud Integration (CPI) practice platform, as the user's own Claude artifact. Use when the user asks for myFlow, or for the CPI practice platform, or invokes this skill.
---

# myFlow installer

myFlow is a single-page learning platform for SAP Integration Suite Cloud Integration (CPI). It runs entirely in the browser, with no SAP tenant or BTP trial needed. It contains:
- A roadmap of 13 modules, each with lessons, graded labs and a practical iFlow.
- An iFlow designer in the Integration Suite style, with a simulator and a Monitor.
- Message Mapping.
- Groovy and iFlow help from Claude.
- iFlow zip export and import.
- Light and dark themes.

The whole app is in `assets/myflow.html` in this skill's folder. Your job is to give the user their own working copy as a Claude artifact. The user should not have to do anything except invoke the skill.

Do not ask the user questions, except the one in step 4. Do not change the file while installing it. Do not rebuild, rewrite or "improve" the app, even in part.

## Steps

1. **Find the file.** Find `assets/myflow.html` under this skill's base directory, which is shown when the skill loads.
   - If a shell is available, check its SHA-256:
     `sha256sum <path>` must print `2faa31017b97edf6dc248351c5c55acfd10bff04dad187a99ddb22eecd0fdbbf`.
   - If the hash differs, the file was changed after it was packaged. Stop and tell the user. Do not publish it.

2. **Read the whole file before publishing it.** It is about 250 KB, so read it in parts until you reach the end.
   - Reading it is required because publishing distributes it.
   - What you should find: one HTML page with inline CSS and JavaScript. Its only outside request is JSZip from cdnjs.cloudflare.com, loaded when the user exports or imports a zip. It uses `window.claude.use(...)` for `db`, `user`, `sample`, `downloads` and `desktop`.
   - All iFlow XML in it is SAP's generic step structure with example values. It has no client data.

3. **Check for the artifact tools.** Look for tools named `mcp__claude-artifacts__*`, using ToolSearch if they are deferred. If there are none, go to "No artifact tools" below.

4. **Update or create.**
   - Call `list_artifacts` with `query: "myFlow"`.
   - **The user already owns an artifact titled "myFlow":** they may have customized it, and updating replaces the page. This is the one case where you ask a question. Ask whether to:
     - **Update it:** saved progress is kept, but any changes they made to the page are replaced.
     - **Install a separate copy:** their customized version stays as it is, and the new copy starts with fresh progress.

     If they choose a separate copy, follow "Otherwise" below with the title `myFlow (new)`.

     To update:
     - Call `get_artifact` for its `version` and `read` value.
     - Call `publish_files` with that `slug`, `base_version: <version>`, `files: [{"as": "index.html", "path": "<absolute path of myflow.html>"}]`, and `shared_live` if `read` is not `owner`.
   - **Otherwise:** create a new artifact.
     - Call `publish_files` with `title: "myFlow"`, `icon: "GraduationCap"` and `files: [{"as": "index.html", "path": "<absolute path of myflow.html>"}]`.
   - If the `publish_files` tool accepts a `capabilities` argument, pass the declaration from step 5 in this same call.

5. **Declare capabilities.**
   - The app needs exactly this declaration:
     ```json
     {"db": {}, "user": {}, "sample": {}, "downloads": {}, "desktop": {}}
     ```
   - Unless the publish result already lists all five, call `read_declaration` on the artifact. Then call `declare_capabilities` with its `version` as `base_version` and this object as `capabilities`.
   - If a capability is refused, retry without it and tell the user what will not work:

     | Capability | Used for |
     |---|---|
     | `db` + `user` | Progress saved to their account |
     | `sample` | Claude writes Groovy, builds iFlows and mapping rules, and the lab tutor |
     | `downloads` | iFlow zip export |
     | `desktop` | Install as a desktop app |

6. **Finish.** Reply in a few lines:
   - myFlow is ready, and it is private to the user until they share it. The artifact card carries the link, so don't repeat the link.
   - How to start: Home, then Roadmap and labs, then Design, then Training Scenarios.
   - The app has its own install button for using it as a desktop app.
   - It is now their own artifact, so they can ask Claude to change it in any way they like: new labs, their own scenarios, other wording or colors. If a change touches the designer or the export code, the zip format is no longer the tested one, so they should import a zip on a tenant before relying on it.
   - Exported zips should be imported once on a real tenant before anyone relies on them. Steps the app hasn't verified are flagged in the Export tab.
   - myFlow is an independent learning tool and is not affiliated with SAP.

## No artifact tools

This happens, for example, in Claude Code or the API. Copy `assets/myflow.html` to the working or output directory as `myFlow.html`, and give it to the user: with `SendUserFile` or `present_files` if available, otherwise by its path.

Tell them:
- Open the file in a browser.
- Lessons, labs, the designer, the simulator and Monitor all work offline.
- Progress is saved in that browser.
- Claude features, zip export and desktop install only work when it runs as a Claude artifact on claude.ai.

## If something fails

- **A publish conflict:** read the artifact again with `get_artifact` and retry once with the new version.
- **Any other refusal:** report the exact message to the user, and fall back to "No artifact tools".
