import type { ExtensionAPI, ExtensionContext } from "@earendil-works/pi-coding-agent";
import { fuzzyFilter, Input, matchesKey, truncateToWidth } from "@earendil-works/pi-tui";

// Search only this branch, without writing a second history file or indexing tool output.
async function searchPromptHistory(ctx: ExtensionContext) {
  if (ctx.mode !== "tui") return;
  const unique = new Set<string>();
  for (const entry of [...ctx.sessionManager.getBranch()].reverse()) {
    if (entry.type !== "message" || entry.message.role !== "user") continue;
    const content = entry.message.content;
    const text = typeof content === "string" ? content : content.flatMap(block =>
      block.type === "text" ? [block.text] : []).join("\n");
    if (text.trim()) unique.add(text);
  }
  if (!unique.size) return ctx.ui.notify("No previous text prompts in this branch.", "info");
  const prompts = Array.from(unique, text => ({
    text, label: text.replace(/[\x00-\x1f\x7f-\x9f\s]+/g, " ").trim(),
  }));
  const selected = await ctx.ui.custom<string | undefined>((tui, theme, _keys, done) => {
    const input = new Input({ prompt: "Find > " });
    let results = prompts;
    let cursor = 0;
    input.onEscape = () => done(undefined);
    input.onSubmit = () => { if (results[cursor]) done(results[cursor].text); };
    return {
      capturesViewportInput: true,
      get focused() { return input.focused; },
      set focused(value: boolean) { input.focused = value; },
      invalidate() { input.invalidate(); },
      handleInput(data: string) {
        if (matchesKey(data, "up")) cursor = Math.max(0, cursor - 1);
        else if (matchesKey(data, "down")) cursor = Math.max(0, Math.min(results.length - 1, cursor + 1));
        else {
          const before = input.getValue();
          input.handleInput(data);
          const query = input.getValue();
          if (before !== query) {
            results = query ? fuzzyFilter(prompts, query, item => item.label) : prompts;
            cursor = 0;
          }
        }
        tui.requestRender();
      },
      render(width: number) {
        const count = Math.max(1, Math.min(8, tui.terminal.rows - 5));
        const start = Math.max(0, cursor - count + 1);
        const rows = results.slice(start, start + count).map((item, index) => {
          const active = start + index === cursor;
          const line = truncateToWidth((active ? "> " : "  ") + item.label, width);
          return active ? theme.fg("accent", line) : line;
        });
        const title = `Prompt history · ${results.length} matches · ↑↓ choose · Enter recall · Esc cancel`;
        return [theme.fg("muted", truncateToWidth(title, width)), ...input.render(width), ...rows];
      },
    };
  }, { overlay: true, overlayOptions: { width: "85%" } });
  if (!selected) return;
  if (ctx.ui.getEditorText()) ctx.ui.pasteToEditor(selected);
  else ctx.ui.setEditorText(selected);
}

/** Recall a previous prompt into the editor without submitting it. */
export default function promptHistory(pi: ExtensionAPI) {
  pi.registerShortcut("alt+r", { description: "Search prompt history", handler: searchPromptHistory });
  pi.registerCommand("prompt-history", { description: "Fuzzy search prompts in this branch", handler: (_args, ctx) => searchPromptHistory(ctx) });
}
