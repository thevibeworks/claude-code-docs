---
agent:
  instructions: Use this search API to find relevant content across this site with keywords or natural-language queries, instead of crawling individual pages. Results are returned in Markdown.
  endpoint: https://claude.com/docs/.well-known/search?q={query}
  method: GET
  documentation: https://developers.cloudflare.com/ai-search/how-to/search-for-agents/
---

> ## Documentation Index
> Fetch the complete documentation index at: https://claude.com/docs/llms.txt
> Use this file to discover all available pages before exploring further.

# Interactive viewers in Claude Science in Claude

> Explore single-cell maps, gene expression, proteins, molecules, genome tracks, and animations in Claude, and ask about what you see.

Interactive viewers let you explore scientific results beside your chat. After you [add Claude Science](https://claude.com/docs/claude-science-in-claude/get-started.md), open a chat on a computer and select a result in Claude's answer.

> [!NOTE]
>
> To comment on figures, tables, and notebooks, or to edit a LaTeX document, see [Artifacts](https://claude.com/docs/claude-science-in-claude/artifacts.md).

## Explore cell types in single-cell data

Attach your data, such as an `.h5ad` file, and ask Claude which cell types it holds. Claude sends a map of your cells with its answer.

![Single-cell map in which each dot is a cell, colored and labeled by cell type. Tabs above the map change the coloring to response, gene, or sample.](https://mintcdn.com/claude-ai/XBkNKFMlzTI2U3jx/images/claude-science-in-claude/cell-map.png?fit=max\&auto=format\&n=XBkNKFMlzTI2U3jx\&q=85\&s=12b8af76bb5f3be1e1aaec14f8331220)

* **Learn about a cell type**: select its name to see how many cells it has and which genes mark it.
* **See where a gene is active**: select **Gene** and search for it. If the gene isn't in the map, ask Claude to add it.
* **Ask about a group of cells**: click **Select**, draw around the cells, then click **Ask Claude**.

## Compare gene expression between groups

Attach your counts or test results, and ask Claude which genes or pathways differ between your groups. You can compare proteins the same way.

![Volcano plot of genes that differ between untreated and dexamethasone-treated samples, with the genes that pass both cutoffs in color and the top ones named.](https://mintcdn.com/claude-ai/XBkNKFMlzTI2U3jx/images/claude-science-in-claude/gene-expression.png?fit=max\&auto=format\&n=XBkNKFMlzTI2U3jx\&q=85\&s=b9551eba23f85bd4b8b5e7fd41bea917)

Switch between these views of the same results:

* **Heatmap**: see the top genes' levels in each sample. This view needs your counts.
* **Volcano**: see how much each gene changes and how strong the evidence is. Drag the cutoffs to change which genes pass.
* **Genes**: look up a gene's fold change and adjusted p-value.
* **Pathways**: see which sets of related genes change together.

To follow one gene from view to view, search for it.

## Explore proteins, molecules, and sequences

Ask Claude for a structure, molecule, alignment, or genome file. For example: "Get the structure of human hemoglobin as a PDB file."

![Four viewers: a protein structure with its sequence below, a grid of molecule drawings, a colored sequence alignment, and variants along a chromosome.](https://mintcdn.com/claude-ai/XBkNKFMlzTI2U3jx/images/claude-science-in-claude/proteins-molecules-sequences.png?fit=max\&auto=format\&n=XBkNKFMlzTI2U3jx\&q=85\&s=b0a8ff4da2e0fcd89678b9be5eed8d6e)

| Result | What you can do | Files |
| - | - | - |
| Proteins and other 3D structures | Turn the structure, change its style, and find residues in its sequence | `.pdb`, `.cif`, `.mol2`, `.xyz` |
| Small molecules | Compare drawings, formulas, and weights | `.mol`, `.sdf` |
| Sequence alignments | Search the sequences and change how they're colored | `.aln`, `.sto`, `.afa` |
| Genome tracks | Jump to a position and zoom in on variants, genes, or regions | `.vcf`, `.bed`, `.gff3`, `.gtf` |

## Edit a molecule

On a computer, ask Claude for a molecule file, open it, and select **Edit** to draw. Select **Done**, then **Save** to have Claude save your edit.

In a shared chat, select **Done** to add your drawing to your message, then ask Claude to save it.

## Save or share a cell map or gene expression view

To save the view as a PNG, select the download icon inside the viewer. The download icon at the top of the panel saves the data file.

These files include your sample names and gene levels. Check them before you [share the chat](https://claude.com/docs/claude-science-in-claude/work-with-your-team.md#share-an-analysis) or [share a single result](https://claude.com/docs/claude-science-in-claude/work-with-your-team.md#share-a-single-result).

## Animate your data

Attach data that changes over time, or ask Claude to run a simulation, then ask for an animation. For example: "Animate how these cells close the wound." You can also ask for an interactive chart, network, 3D view, or map.

* **Watch it change**: play or pause the animation, or drag the slider to a point in time.
* **Look closer**: zoom in, or point to the data to read its values.
* **Focus on one part**: select a name in the legend to hide or show it.

These files include the data they show, so check them before you share them. Animations don't play in shared chats, so ask Claude for a figure or a GIF before you share.

Animations aren't available in the [new version of projects (beta)](https://support.claude.com/en/articles/9517075-what-are-projects#h_e9fb2a161e). To get one, start a chat outside the project.

## When a result opens as text

* **On a phone or tablet**: you see a picture of the result or its text. To explore it, open the chat on a computer.
* **If it's an animation**: in your own chat, reload the page. In a chat shared with you, ask the sender for a figure or a GIF.
* **If the file is over 10 MB**: ask Claude for a smaller one, such as one region of the genome.
* **On a Team or Enterprise plan**: ask an Owner to check that **Artifacts** is on in [**Organization settings > Artifacts**](https://claude.ai/admin-settings/artifacts).
