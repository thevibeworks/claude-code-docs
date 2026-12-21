# Claude Code model configuration

You can choose which Claude model Claude Code uses, and you can switch at any time. This article covers the quickest way to switch models in your terminal and in Claude Desktop.

## Switch models in your terminal

1. Start a session by running `claude`.

2. Type `/model` and press **Enter** to open the model picker.

3. Highlight a model, then press **Enter** to switch and save it as your default, or press **s** to switch for this session only.

**Note:** To check which model you're using, run `/status`.

## Switch models in Claude Desktop

In the Code tab, choose a model from the model picker below the prompt box. You can also change it during a session.

## More ways to set your model

For model aliases, the `--model` flag, environment variables, and settings files, see **[Model configuration](https://code.claude.com/docs/en/model-config)** in the Claude Code docs.

If you set `ANTHROPIC_MODEL` in your shell profile, such as `~/.zshrc` or `~/.bashrc`, new terminal sessions start on that model instead of the default you saved with `/model`. To use your saved default, remove that line and open a new terminal window.