<div align="center">

# myFlow

**Practise SAP Cloud Integration (CPI) without a BTP trial.**

A Claude skill that builds a full Integration Suite–style practice platform in your own Claude account. It includes lessons, graded labs, an iFlow designer with a simulator, Message Mapping, Claude-assisted Groovy and iFlow building, and iFlow zip export.

![myFlow designer](docs/designer.png)

[Install](#install) · [What's inside](#whats-inside) · [How to use it](#how-to-use-it) · [Make it yours](#make-it-yours) · [Your Claude usage](#your-claude-subscription-and-usage) · [FAQ](#faq)

</div>

---

## Why myFlow

The SAP BTP free trial needs phone verification, and many country codes, including Egypt, are not accepted. Most CPI courses are theory, and the practical part needs a tenant. Without the practical part, the theory doesn't stick.

myFlow gives you the practical part:
- It runs entirely in your browser, inside Claude.
- No SAP tenant, BTP account or credit card is needed.
- A simulator gives every lab and iFlow real feedback: it runs test messages through your work and checks the result.

> myFlow is an independent learning tool. It is not affiliated with, endorsed by or connected to SAP SE. It simulates Cloud Integration behaviour for learning. It does not connect to SAP systems.

---

## Requirements

- A Claude account (claude.ai, on the web or the desktop app) on a plan that supports **Skills**: Free, Pro, Max, Ultra, Team or Enterprise.
- **Code execution and file creation** turned on:
  - On individual plans, in **Settings → Capabilities**.
  - On Team and Enterprise plans, an owner must enable *Code execution and file creation* and *Skills* in the organization settings.
- Artifacts available in your Claude chats. myFlow is created as an artifact.

---

## Install

### 1. Get the skill

Download **[`dist/myflow.zip`](dist/myflow.zip)** from this repository (or from the latest Release). Don't unzip it. Claude needs the zip as it is.

Prefer to build it yourself? Clone the repo and run:

```bash
./scripts/package.sh   # builds dist/myflow.zip from skill/myflow
```

### 2. Add it to Claude

1. Open **claude.ai** and go to **Customize → Skills**.
2. Click **+**, then **Create skill**, then **Upload a skill**.
3. Choose `myflow.zip`.
4. Make sure the **myflow** skill is switched on.

> If your sidebar shows **Plugins** instead of Customize, go to **Plugins → Add → Upload plugin** and upload the same zip. Claude's menus change from time to time, so if these steps don't match what you see, check [Use skills in Claude](https://support.claude.com/en/articles/12512180-use-skills-in-claude).

### 3. Create your platform

Open a **new chat** and type either:

```
/myflow
```

or simply:

```
Install myFlow
```

Claude then sets everything up. You don't need to do anything else. It will:

1. Check that the app file is unchanged, using its SHA-256 fingerprint.
2. Read the app before creating it. Claude never publishes a file it hasn't read.
3. Create **myFlow** as your own private artifact.
4. Turn on the features myFlow needs:
   - Saving progress to your account.
   - Claude assistance.
   - Zip downloads.
   - Desktop install.

When it's done, a myFlow card appears in the chat. Open it, and you can start. The artifact is private to you until you choose to share it.

**Installing again later** updates your existing myFlow and keeps your progress. If you have customized it, Claude first asks whether to update it (which replaces your changes) or to install a separate copy.

---

## What's inside

### 1. Roadmap and labs: 13 modules, 41 graded labs

![Roadmap](docs/roadmap.png)

| Stage | Modules |
|---|---|
| **Foundations**: how a message moves and how you shape it | 1. The message model · 2. Content Modifier and Camel simple · 3. XPath and namespaces |
| **Core patterns**: route, split, convert | 4. Router, Filter and Multicast · 5. Splitter, Gather and Aggregator · 6. Converters and mappings |
| **Builder**: scripts, calls and connectivity | 7. Groovy scripting · 8. Calling other systems · 9. Adapters, connectivity and security |
| **Production**: run it, fix it, ship it | 10. Error handling and reliability · 11. Data Store, variables and number ranges · 12. Monitoring and operations · 13. Packages, configuration and transport |

Every module has a short lesson and hands-on labs. The labs cover:
- Camel simple expressions.
- Content Modifier tables.
- XPath, routers and splitters.
- Groovy.
- Concept questions.

The simulator checks each lab by running your answer against a real test message, not by comparing your answer with a model answer.

### 2. Training Scenarios: 14 graded iFlows

![Designer, dark mode](docs/designer-dark.png)

Each module has at least one practical iFlow to build in the designer:

| Scenario | Module |
|---|---|
| Keep it internal | 1. The message model |
| Your first flow | 2. Content Modifier and Camel simple |
| Read a namespaced order | 3. XPath and namespaces |
| Route by amount | 4. Router, Filter and Multicast |
| Split a batch, route each order · Price every line, then gather | 5. Splitter, Gather and Aggregator |
| JSON in, JSON out · Map orders to invoices | 6. Converters and mappings |
| Write the script *(Groovy practical, on the module page)* | 7. Groovy scripting |
| Keep the order through a call | 8. Calling other systems |
| Configure the adapters | 9. Adapters, connectivity and security |
| Handle a failing receiver | 10. Error handling and reliability |
| Remember the last order | 11. Data Store, variables and number ranges |
| Fix the broken flow | 12. Monitoring and operations |
| Externalize the address | 13. Packages, configuration and transport |

When you press **Simulate**, the scenario's test messages run through your flow, and every receiver is checked for the right body, headers and properties.

### 3. An Integration Suite–style iFlow designer

- **Palette in a top bar**, as in CPI: Participants, Events, Call, Mapping, Transformation, Routing and Persistence.
- **Steps:**
  - Content Modifier.
  - Router.
  - Filter.
  - General and Iterating Splitter, and Gather.
  - XML ↔ JSON converters.
  - Groovy Script.
  - Message Mapping.
  - Request Reply.
  - Exception Subprocess (Error Start / Error End).
  - Write Variables.
  - Data Store Write and Get.
- **Adapters:** set on sender and receiver channels, with mock receivers that you can set to fail.
  - HTTPS, SOAP and HTTP can be exported.
  - OData V2 and V4, IDoc, SFTP, Mail, ProcessDirect and others can be used in simulation only.
- **Externalized parameters** (`{{param}}`) and a Runtime Configuration.
- **What the simulator follows:** CPI's rules, so the habits you build carry over to a real tenant:
  - Headers are case-insensitive and properties are case-sensitive.
  - A Content Modifier applies headers, then properties, then the body.
  - A Router takes the first route whose condition is true, otherwise the default route.

### 4. Monitor

![Monitor](docs/monitor.png)

Every simulated run is logged, like the Message Processing Log. Open a run to see each step with the message after that step: headers, properties and body.

### 5. Build with Claude

These features call Claude from inside the app.

- **Describe an iFlow and Claude builds it** on the canvas. It explains why it chose each step, says what it couldn't model, and checks the result with the simulator.
- **The Groovy writer:**
  - Describe what the script should do.
  - Claude writes CPI-correct Groovy, using only APIs that exist in Cloud Integration.
  - You get a line-by-line explanation, a sample input and the expected output.
- **Message Mapping help:** Claude proposes mapping rules from source and target XSDs.
- **The tutor:** ask about any lesson, or ask why your lab answer failed.
- **The Groovy practical:** Claude reads your script and checks what it would produce for the test message.

### 6. iFlow export and import

- **Export** your iFlow as a `.zip` project that you can upload to a real tenant (open a package in edit mode, then **Add → Integration Flow → Upload**).
  - The export includes the `.iflw`, scripts, `.mmap` mappings, XSDs and parameters.
  - The step and adapter XML is built from the structure of real tenant exports, with every client value removed.
- **The Export tab is honest about what it can do:**
  - Fully checked steps export as they are.
  - Steps that export but haven't been checked against a tenant are flagged.
  - Steps with no verified XML are blocked, so the export never guesses.
- **Import** a single iFlow zip that you downloaded from a tenant, so you can study and simulate it.

> Always import an exported zip once on a real tenant before you rely on it.

### 7. Light and dark themes, and a desktop app

- Horizon-style light and dark themes.
- An **Install** button inside the app installs myFlow as a desktop app on Mac, Windows or Linux.

---

## How to use it

1. **Start at Home.** It shows your progress: labs passed, graded iFlows, your own iFlows and recent runs.
2. **Learn → Roadmap and labs.**
   - Pick a module, read the lesson, then do the labs.
   - Press **Run** or **Check**. The simulator tells you what your answer produced and whether it's correct.
   - Stuck? Press **Ask the tutor**.
3. **Design → Training Scenarios.**
   - Open the scenario for the module you just finished and read the **Task** tab.
   - Build the flow:
     - Pick steps from the palette and click on the canvas to place them.
     - Drag the blue handle to connect steps.
     - Select any step or arrow to edit it in **Properties**.
   - Press **Check** to validate the flow's structure. Press **Simulate** to run the graded test messages.
4. **Monitor.** Open any run to trace the message step by step, the way you would read a Message Processing Log.
5. **Design → My Package.**
   - Your own iFlows live here.
   - Start a blank iFlow, use **Build with Claude** to generate one from a description, or **Import** a tenant zip.
6. **Export.** In any iFlow, open the **Export** tab, read the checks, then download the zip.

**Tips**
- Try the labs yourself before asking Claude. The Groovy writer and the iFlow builder explain every decision, which helps most once you've tried it on your own.
- Break things deliberately. Set a mock receiver to fail and watch the Exception Subprocess take over.
- Your progress is saved to your Claude account automatically.

---

## Make it yours

**Once Claude has built myFlow, it's your artifact, and you can change it however you like.** Open a chat and ask Claude to edit it, for example:

- *"Add a lab to module 3 about XPath predicates with namespaces."*
- *"Add a training scenario where orders are split by country and sent to two receivers."*
- *"Rename the modules to match my team's training plan."*
- *"Translate the lessons into Arabic."*
- *"Change the accent colour to our company green."*
- *"Add a quiz at the end of every module."*

Some useful things to know:
- **Your progress is kept** when the page changes. It is stored with your artifact, not in the page.
- **Sharing is up to you.** The artifact stays private until you share it. If you share a link, people who open it see your version.
- **Export accuracy is only guaranteed for the original.** If your changes touch the designer or the export code, import one zip on a tenant before relying on the exports.
- **Installing the skill again** asks before replacing a customized copy. You can keep your version and install a fresh copy next to it.

---

## Your Claude subscription and usage

myFlow runs **on your own Claude account**. Nothing is billed separately, and there is no myFlow server. Every request to Claude counts against **your plan's usage limits**, exactly like a normal chat:

| Action | Uses your Claude usage? |
|---|---|
| Installing the skill (Claude reads and creates the app, about 250 KB) | **Yes**: a one-time, fairly large amount |
| Asking Claude to customize your myFlow | **Yes**, like any chat |
| **Build with Claude** (iFlow from a description) | **Yes**, each time you press it |
| **Groovy writer** | **Yes**, each time you press it |
| **Message Mapping help** | **Yes**, each time you press it |
| **Ask the tutor** | **Yes**, each question |
| **Check with Claude** (Groovy practical) | **Yes**, each check |
| Lessons, labs, designer, **Simulate**, **Check**, Monitor, export and import | **No**: these run locally in your browser |

On a plan with tight limits, do the labs and scenarios yourself, and save the Claude features for when you're stuck.

---

## Privacy

- **Your copy is private.** Your myFlow artifact is visible only to you until you share it.
- **Where your data is kept:** your progress, your iFlows and the Monitor log stay in your artifact's storage and your browser.
- **When Claude sees your work:** your iFlows and scripts are sent to Claude only when you use one of the Claude features.
- **Nothing from real projects is included.** The app contains no client or project data, and its iFlow templates use only example values.
- **Using it with client work:** if you import real client iFlows, the same rules apply as for any chat. Follow your company's policy.

---

## Using myFlow without artifacts

If you run the skill where Claude can't create artifacts, for example in Claude Code, Claude gives you the app as a `myFlow.html` file instead.

- **What works:** open the file in any browser, and lessons, labs, the designer, the simulator and Monitor all work offline. Progress is saved in that browser.
- **What doesn't:** the Claude features, zip export and desktop install. These need myFlow to run as a Claude artifact on claude.ai.

---

## Repository layout

```
myflow/
├── skill/myflow/            # The skill (what you upload)
│   ├── SKILL.md             # Instructions Claude follows to install the platform
│   └── assets/myflow.html   # The complete app: one self-contained HTML file
├── dist/myflow.zip          # Ready-to-upload package
├── scripts/package.sh       # Rebuilds dist/myflow.zip and checks the app's hash
└── docs/                    # Screenshots and the demo video
```

The skill checks the SHA-256 of `assets/myflow.html` before installing. `.gitattributes` marks the file as binary so that Git never changes its line endings.

**Maintainers:** after changing the app, put its new SHA-256 into `SKILL.md` (step 1), then run `./scripts/package.sh`.

---

## FAQ

**Is this the real SAP Integration Suite?**
No. It's a simulator built for learning, with an Integration Suite–style interface. It doesn't connect to SAP systems, and adapters call mock receivers.

**Will my exported zip import into a real tenant?**
That's the goal, and the XML is built from real tenant exports. Still, import one on a tenant before you rely on it. The Export tab tells you exactly which parts are verified.

**Claude says it can't find the skill.**
Check that the skill is switched on in **Customize → Skills** and that code execution is enabled. Then start a **new** chat.

**The install stopped with a hash error.**
The app file in your zip isn't the original. Download `dist/myflow.zip` again from this repository.

**Can I share myFlow with my team or students?**
Yes, in either of two ways:
- **Share this repository.** Each person installs their own copy, with their own progress, export and Claude features.
- **Share your artifact's link.** People who open it see your copy, but some features, such as zip export, only work for the owner of the artifact.

---

## Demo



https://github.com/user-attachments/assets/0cf4cb1a-8cce-472b-83f5-bbd2677797a7



---

<sub>SAP, SAP BTP and SAP Integration Suite are trademarks or registered trademarks of SAP SE in Germany and other countries. myFlow is not affiliated with or endorsed by SAP SE.</sub>
