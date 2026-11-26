# Studio Journal

[Launch Studio Journal](https://gwb2025.github.io/studio-journal/)

Studio Journal is a personal journal for recording plans, decisions and next steps. It runs in your browser and needs no account.

- Write a morning plan and an evening reflection.
- Pick up a carry-forward note from the previous 14 days.
- Revisit entries in the calendar and generate date-range reports.
- Set your own recurring questions and export reports as Markdown.

Entries are stored in the browser on the device you use. Back up the journal in **Settings → Download JSON backup**. To move to another browser or from a local copy to the hosted app, restore that backup in Settings. Keep backups in a backed-up personal folder such as `Documents/Studio Journal`.

## Settings and optional AI

Set your core context, recurring questions and default report range in **Settings**. The app works with AI off. To use your ChatGPT subscription, select **ChatGPT (copy and paste, no API key)** and save. In a check-in or report, prepare and review the prompt, paste it into ChatGPT, then bring the reply back with **Use reply**. To enable Claude, enter an Anthropic API key and model IDs. For an OpenAI-compatible service, enter the full chat completions URL, model IDs and a bearer key if required. The endpoint must allow requests from https://gwb2025.github.io. Keys last until the tab reloads and are excluded from exports.

Direct API providers run when you choose **Generate AI question** or **Generate AI summary**. The selected provider receives your core context and the entries relevant to that request. A provider may charge for API calls.

Use **Backups and deletion** to export entries, export prompt settings, restore a full backup or delete this browser’s journal.

## Hosting

GitHub Pages serves `index.html` from the root of the `main` branch. In **Settings → Pages**, select **Deploy from a branch**, then **main** and **/(root)**. The app has no build dependencies.
