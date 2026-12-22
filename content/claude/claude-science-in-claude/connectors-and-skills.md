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

# Connectors and skills in Claude Science in Claude

> See what each plugin in Claude Science in Claude covers, and how its skills and connectors work in a chat.

Claude Science in Claude is a set of plugins. A plugin can bring [skills](https://claude.com/docs/skills/overview.md) and [connectors](https://claude.com/docs/connectors/getting-started.md). A skill is a set of instructions that Claude loads when a task calls for them. A connector lets Claude use an outside service.

> [!NOTE]
>
> These cases are covered on other pages:
>
> * **You use the Claude Science desktop app**: see its [connectors and skills](https://claude.com/docs/claude-science/connectors-and-skills.md)
> * **You're moving from the Claude Science desktop app**: see the [Claude Science migration FAQ](https://claude.com/docs/claude-science/migration-faq.md) for dates and how to add your app work to Claude

## What each plugin covers

The **Claude Science** plugin is in the **Claude Science: Research and analysis** set, and the others are in **Claude Science: Life sciences**.

| Plugin | What it covers |
| - | - |
| Claude Science | Runs code on your data. Finds and checks papers, makes figures, reads long PDFs, downloads public datasets from Zenodo, and finds US federal funding opportunities on Grants.gov |
| Biomedical literature | PubMed and bioRxiv |
| Gene and protein lookup | Alliance of Genome Resources, Antibody Registry, Ensembl, Ensembl BioMart, Europe PMC, Human Protein Atlas, InterPro, MyGene.info, Ontology Lookup Service, QuickGO, and UniProt |
| Protein structure | AlphaFold DB, EMDB, and RCSB PDB |
| Protein design | Sequence design with ProteinMPNN, SolubleMPNN, and LigandMPNN |
| Small molecules | BindingDB, ChEBI, ChEMBL, PubChem, Rhea, and ZINC22 |
| Human genetics | BioBank Japan, ClinGen, FinnGen, gnomAD, and GWAS Catalog |
| Cancer genomics | cBioPortal, CIViC, ClinicalTrials.gov, and PubMed |
| Gene regulation | JASPAR, Rfam, UCSC Genome Browser, and UniBind |
| Single cell | Combining and annotating cells with scvi-tools, plus CZ CELLxGENE CellGuide and GTEx Portal |
| Pathways | Complex Portal, IntAct, Reactome, and STRING |
| Omics datasets | ArrayExpress, GEO, MetaboLights, MGnify, and PRIDE |
| Drug research | ChEMBL, ClinicalTrials.gov, Drugs\@FDA, Open Targets, openFDA (drug labels, adverse event reports, recalls, shortages, and the National Drug Code Directory), and PubMed. Builds a dossier on a disease or condition |

When you [connect your own compute](https://claude.com/docs/claude-science-in-claude/your-own-compute.md) with an NVIDIA GPU, Claude can run AlphaFold2, Boltz-2, DiffDock-L, ESM-2, Borzoi, scGPT, and other models. Claude can also run those six through a cloud GPU service's connector, and the service bills you for that use.

Some plugins look things up on public websites. To reach them on a Pro, Max, or Ultra plan, Claude usually needs both **Allow plugin-listed web requests** and **Use the internet while making files** (in some accounts, **Allow network egress**) to be on in **Settings > Capabilities**. On Team and Enterprise plans, an Owner controls these settings.

To see the websites a plugin uses and the terms for its databases and software, open the plugin in **Plugins** or **Customize**, whichever your sidebar shows.

### Use plugins with a domain allowlist

On Team and Enterprise plans, an Owner sets **Domain allowlist** in [**Organization settings > Capabilities**](https://claude.ai/admin-settings/capabilities). When the **Allow network egress** and **Allow plugin-listed web requests** toggles are both on there, code in the cloud can make the requests that a member's plugins list, even if **Domain allowlist** is **None**.

* **To use R or install packages in the cloud**: turn on **Allow network egress**. If **Domain allowlist** is **None**, change it to **Package managers only**.
* **To block package installs in the cloud**: set **Domain allowlist** to **None**, and leave package sites out of **Additional allowed domains**.

**Domain allowlist** and **Additional allowed domains** also apply to Cowork tasks and to the virtual machine on members' computers. If members use a package mirror there, keep its host in **Additional allowed domains**.

### Allow a new site from a plugin update

When a plugin update adds a site, the plugin updates, but the new site waits until it's allowed. Until then, anything that uses that site may not work.

* **Pro, Max, and Ultra plans**: on claude.ai or in the Claude desktop app, go to [**Settings > Capabilities**](https://claude.ai/settings/capabilities). Select **Review…** on the notice about the new site, then select **Allow**.
* **Team and Enterprise plans**: an Owner goes to [**Organization settings > Capabilities**](https://claude.ai/admin-settings/capabilities), selects **Review…** on the notice about the new site, then selects **Allow**.

The wait applies to code that runs in the cloud. Code on [a server, lab machine, or cluster that you connect](https://claude.com/docs/claude-science-in-claude/your-own-compute.md#on-a-server-lab-machine-or-cluster) may reach a new site before it's allowed, for example [over SSH](https://claude.com/docs/claude-science-in-claude/your-own-compute.md#connect-over-ssh) or with [the sandbox off](https://claude.com/docs/claude-science-in-claude/your-own-compute.md#turn-off-the-sandbox). Code in the cloud may too, if your network settings already name that site.

## Use a skill

Claude can load a skill when your task calls for it. To choose a skill yourself, type `/` in the message box and select it. To use one of the **Claude Science** plugin's skills, ask for what you want: "Use Claude Science to review the literature on this topic."

## Save an API key for a site

You can save your own API key for a site that a plugin uses. On Team and Enterprise plans, an Owner first turns on the **API keys for plugins** toggle in [**Organization settings > Capabilities**](https://claude.ai/admin-settings/capabilities), and [allows the site](#allow-a-new-site-from-a-plugin-update) there if it's waiting.

When Claude needs a key that you haven't saved, a card under its reply lets you add one. To add a key ahead of time:

1. Go to [**Settings > Capabilities**](https://claude.ai/settings/capabilities), and select **Manage** next to **Credentials**.
2. Select **Add key** next to the site, paste your key, and select **Save key**. If the site isn't listed, see [When a service needs an API key](https://claude.com/docs/claude-science-in-claude/troubleshooting.md#when-a-service-needs-an-api-key).

Anthropic stores the key securely and adds it only to the requests your plugins are allowed to make to that site.

Claude uses a saved key for code that runs in the cloud, in your own chats that aren't shared. Code on [your own compute](https://claude.com/docs/claude-science-in-claude/your-own-compute.md) or in the new version of projects (beta) doesn't get the key. If the site is in your allowed websites in **Settings > Capabilities**, remove it there so that Claude can use the key. On Team and Enterprise plans, ask an Owner to remove it. Code outside your plugins may then lose access to the site.

To replace or remove a key, go to **Settings > Capabilities > Credentials**. A removed key stays valid at the site until you revoke it there.

## Connectors that come with plugins

Some of these plugins list connectors: PubMed, bioRxiv, Clinical Trials (for ClinicalTrials.gov), and ChEMBL. On a Pro, Max, or Ultra plan, Claude connects them when you add **Claude Science: Life sciences**, if **Create and edit files** and **Use the internet while making files** are on. On Team and Enterprise plans, Claude can connect them for members when an Owner turns on **Claude Science: Life sciences**.

When you look for papers, Claude may offer you connectors that search papers in your field.

When you remove a plugin, choose which of its connectors to remove too. Claude can still use the ones you keep.

[Connectors](https://claude.com/docs/connectors/getting-started.md) explains how connectors work in Claude.
