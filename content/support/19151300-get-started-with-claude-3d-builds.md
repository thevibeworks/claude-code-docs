# Get started with Claude 3D Builds

Claude 3D Builds is a type of artifact for designing physical objects with Claude. Describe what you want to make, and Claude creates a 3D model that you can change, test, and export for 3D printing. This article explains how to create a design, edit and test it, and get it ready to print or build.

3D Builds is available in beta on Pro, Max, and Ultra plans. It works best on the web or in Claude Desktop, and also works in Claude for iOS and Android. On iPhone, iPad, and Safari, you need iOS or Safari 26.2 or later.

Claude needs **Cloud code execution and file creation** (called **Create and edit files** in the updated Settings layout) to make a design. Turn it on in **[Settings > Capabilities](https://claude.ai/settings/capabilities)**.

## Create a design

### From a chat

Ask Claude to use 3D Builds, and describe what you want to make. For example:

- "Use 3D Builds to design a headphone hook that clips onto a 25 mm desk. I'll print it in PLA."

- "Use 3D Builds to design a low bookshelf that fits under my window, 48 inches wide and 28 inches tall. I have a saw and a drill. Include a shopping list and assembly steps."

### From the sidebar

On the web or in Claude Desktop, hover over **Your library** or **Artifacts**, click "+," and choose "3D Builds." It may be under "More."

Then describe what you want to make.

### What to include in your request

Tell Claude what the object is for, any sizes it has to fit, and how you plan to make it. You can also attach a photo or sketch. Claude may ask a few questions, such as which printer or tools you have.

A first design usually takes several minutes. Complex designs take longer.

## Change a design

Ask for a change in the chat, or use the tools in the artifact:

| **To do this**                | **Use this**                                                                                              |
| ----------------------------- | --------------------------------------------------------------------------------------------------------- |
| Show Claude what to change    | Click "Change," click or circle the spot, and describe the change.                                        |
| Set an exact size             | Open **Parts**, choose a part, and type a new value.                                                      |
| Draw a shape yourself         | Click "Edit by hand."                                                                                     |
| Check a distance              | Click "Measure."                                                                                          |
| See inside the design         | Click "Section" or "Explode."                                                                             |
| Go back to an earlier version | Click the version number at the top (such as **v3**), choose a version, and click "Restore this version." |

## Test a design

You can check how a design might behave before you make it:

- **Try it** is a view where you can interact with the design in a scene with simulated physics. New designs include it.

- **Stress tests** estimate whether a part might bend or break under a load. To add one, ask in the chat.

**Important:** Simulations and stress tests are estimates, and a design that passes can still fail. Stress tests check one part at a time, and don't account for joints, tipping, or sudden impacts. They also may not fully account for a print's infill (how solid the inside of the print is). Have a qualified person review anything that could hurt someone if it fails.

## Make a design

Every design has a **Build it** view, which shows the parts you need and can include files for making them. If you don't see assembly steps, ask for them in the chat.

If you edit a design by hand, the steps in **Build it** may go out of date. Click "Update" to have Claude update them.

### 3D print a design

1. Open **Build it**. If you don't see the print bed, click "Parts," then "View bed."

2. Choose your printer.

3. Click "Download 3MF."

4. Open the file in your printer's slicer, the software that prepares a model for printing.

5. Check the settings, and turn on supports if the design needs them.

### Make a design without a 3D printer

Not 3D printing? Claude can also help you build with other materials including printable templates.

### Export a design

To export a design, click "Share," then "Export," and choose a format:

| **Format** | **Use it for**                                                   |
| ---------- | ---------------------------------------------------------------- |
| STL        | Most 3D programs (shape only)                                    |
| 3MF        | 3D printing with colors and print settings                       |
| STEP       | Opening the design in other computer-aided design (CAD) programs |

STEP files include a design's shapes, but not its feature history. Meshes, such as scans and sculpted figures, can't be exported as STEP.

## Import a file

To work on an existing design, drag a STEP, STL, 3MF, or OBJ file onto an open design. You can also attach one of these files, or a DXF or SVG file, in a chat and say, "Open this in a 3D Builds artifact."

STEP files can be up to 400 MB, though large files are slow. 3D Builds can't open other CAD formats, so export a STEP file from your CAD program first.

## Share a design

Click "Share" to share a design the way you share any artifact. Learn more about **[sharing artifacts](https://support.claude.com/en/articles/9547008)**.

People with view-only access or a public link can't export your design directly, but if they have 3D Builds, they may be able to duplicate it, then change or export their copy.

## Usage

3D Builds counts toward your plan's usage limits, and a design uses more than a typical chat. Learn more about **[how usage and length limits work](https://support.claude.com/en/articles/11647753-how-do-usage-and-length-limits-work)**.

## Current limitations

- **Weapons:** Claude is designed to decline requests for weapons or weapon parts, including replicas, props, and scale models.

- **Copyrighted characters:** Claude is designed to decline requests to recreate them, and may suggest an original idea instead.

- **Deleted parts:** A STEP export can keep a little data from a part you deleted. If that part is confidential, share an STL or 3MF file instead.

- **Large designs:** Large designs can be slow or fail to open, especially on phones.

- **Language:** Buttons and menus are in English, but you can chat with Claude in other languages.