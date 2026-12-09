> ## Documentation Index
> Fetch the complete documentation index at: https://claude.com/docs/llms.txt
> Use this file to discover all available pages before exploring further.

# Connectors and skills in Claude Science in Claude

> See what each plugin in Claude Science in Claude covers, and how its skills and connectors work in a chat.

Claude Science in Claude is a set of plugins. A plugin can bring [skills](https://claude.com/docs/skills/overview.md) and [connectors](https://claude.com/docs/connectors/getting-started.md). A skill is a set of instructions that Claude loads when a task calls for them. A connector lets Claude use an outside service.

> [!NOTE]
>
> For the Claude Science desktop app, see its [connectors and skills](https://claude.com/docs/claude-science/connectors-and-skills.md).

## What each plugin covers

The **Claude Science** plugin is in the **Claude Science: Research and analysis** set, and the others are in **Claude Science: Life sciences**.

| Plugin | What it covers |
| - | - |
| Claude Science | Runs code on your data. Finds and checks papers, makes figures, reads long PDFs, and finds US federal funding opportunities on Grants.gov |
| Biomedical literature | PubMed and bioRxiv |
| Gene and protein lookup | Antibody Registry, Ensembl, Ensembl BioMart, Europe PMC, Human Protein Atlas, InterPro, MyGene.info, Ontology Lookup Service, QuickGO, and UniProt |
| Protein structure | AlphaFold DB, EMDB, and RCSB PDB |
| Protein design | Sequence design with ProteinMPNN, SolubleMPNN, and LigandMPNN |
| Small molecules | BindingDB, ChEBI, ChEMBL, PubChem, Rhea, and ZINC22 |
| Human genetics | BioBank Japan, ClinGen, FinnGen, gnomAD, and GWAS Catalog |
| Cancer genomics | cBioPortal, CIViC, ClinicalTrials.gov, and PubMed |
| Gene regulation | JASPAR, Rfam, UCSC Genome Browser, and UniBind |
| Single cell | Combining and annotating cells with scvi-tools, plus CZ CELLxGENE CellGuide and GTEx Portal |
| Pathways | Complex Portal, IntAct, Reactome, and STRING |
| Omics datasets | ArrayExpress, GEO, MetaboLights, MGnify, and PRIDE |
| Drug research | ChEMBL, ClinicalTrials.gov, Drugs\@FDA, Open Targets, openFDA drug labels, and PubMed. Builds a dossier on a disease or condition |

When you [connect your own compute](https://claude.com/docs/claude-science-in-claude/your-own-compute.md) with an NVIDIA GPU, Claude can also run models such as AlphaFold2, Boltz-2, DiffDock-L, ESM-2, Borzoi, and scGPT.

Some plugins look things up on public websites. On a Pro, Max, or Ultra plan, these lookups usually need both **Allow plugin-listed web requests** and **Use the internet while making files** (in some accounts, **Allow network egress**) to be on in **Settings > Capabilities**. On Team and Enterprise plans, an Owner controls these settings.

To see the websites a plugin uses and the terms for its databases and software, open the plugin in **Plugins** or **Customize**, whichever your sidebar shows.

## Use a skill

When your task matches a skill, Claude can load it. You can pick a life sciences plugin's skill yourself: type `/` in the message box and select it. The **Claude Science** plugin's skills aren't listed there, so ask for what you want in your message, such as "Use Claude Science to review the literature on this topic."

## Connectors that come with plugins

Some of these plugins list connectors: PubMed, bioRxiv, Clinical Trials (for ClinicalTrials.gov), and ChEMBL. On a Pro, Max, or Ultra plan, Claude connects them when you add **Claude Science: Life sciences**, if **Create and edit files** and **Use the internet while making files** are on. On Team plans, when an Owner turns on **Claude Science: Life sciences**, it can also connect these.

When you look for papers, Claude may offer you connectors that search papers in your field.

When you remove a plugin, you can also remove its connectors. A connector you keep stays connected until you disconnect it.

[Connectors](https://claude.com/docs/connectors/getting-started.md) explains how connectors work in Claude.
