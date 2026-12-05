# Changelog

## 0.40.3 — 2026-12-05

- Fix compact-window restoration from the system tray so the normal hidden window is positioned before it becomes visible. Cover menu, tray click and second-instance activation in the native smoke test.

## 0.40.2 — 2026-11-11

- Fix Persian and English checklist direction, checkbox placement, localized overflow counts and timestamp alignment.
- Improve light/dark theme contrast across window cards, fields, switches, icons and surface layers in all palettes.
- Keep text readable at compact UI scales, and align directional spacing in desktop tools.
- Parse long checklists once per render and guard reminder initialization so a startup error cannot terminate the app.
- Add regression coverage for theme surfaces, RTL checklist rows and localized overflow counters.

## 0.40.1 — 2026-10-29

- Fix Persian word selection, line-end caret placement and typed line breaks in note previews and reading views.
- Match Android's media caption workflow: one caption, a separate editor, stored image/audio analysis, and safe append/replace actions.
- Show last-edit dates on Library lists and cards, with creation and update timestamps available in note details.
- Hide layout controls when the pane is too narrow and make the full title-bar surface draggable.
- Preserve shared note fields and Android backup compatibility.

## 0.40.0 — 2026-10-29

- Quick capture offers Note, Checklist and Link modes in one steady editor, preserving the draft when switching modes.
- Card typography is more consistent across the desktop interface.
- The title bar and sidebar now show the Nex wordmark; the sidebar mark follows the theme and animates periodically.

## 0.39.0 — 2026-10-29

- Release history follows the selected calendar; scheduled notes are now in Library locations.
- The note editor, wide capture, tools, assistant cards and panel layouts have been refined for consistent spacing and contrast.
- The emoji picker opens on the full catalog and adds thousands of categorized Unicode emoji.

## 0.38.0 — 2026-10-28

- The edge panel's editor shows your last notes under it as small tinted cards you can swipe along; one tap opens the note in the panel's Library.
- The editor's actions (Paste text, Add image, Attach files…) are a row of small chips instead of six tiles, so the panel is half as tall.
- Panel headers carry a faint wash of the accent and a smaller title; the card's corners are 18 px, like the window's.
- The window's rounded 34 px buttons and shorter fields now apply in the edge panel too.

## 0.37.0 — 2026-10-28

- Note types in the sidebar, under the tags: Text, Checklist, Link and the rest, each with how many notes it has. Click one to see only those notes in the Library; click again to clear.
- Switches are smaller everywhere, and text fields and dropdowns are shorter, with body-size text.
- The Recurring and Scheduled dialogs no longer repeat their title and are a more sensible size.
- The Nex AI card in a note appears only once a provider is set.

## 0.36.0 — 2026-10-28

- The Library toolbar's four buttons (locations, board, list, tags) are one family: the same size and glyph, with a quiet wash on the view that is on.

## 0.35.0 — 2026-10-28

- Buttons in the window now match its cards: 12 px corners and a 34 px height instead of 44 px capsules, including dialogs and the small icon buttons.
- Dropdowns are smaller, with body-size text.
- Intelligence settings: a smaller introduction and collapsible panels that are all one height.

## 0.34.0 — 2026-10-28

- Cards that sit side by side are now one height: the Tools and shelf tiles, the Intelligence suggestions and Settings groups. Every tile in the Tools page has the same size.
- New note in the editor's footer is smaller and no longer crowds the word count.
- The window can no longer be made narrower than 460 px, where the layouts started to collide.

## 0.33.0 — 2026-10-28

- Dialogs and the window's content card use the same 16 px corners as the cards inside them, so a dialog no longer looks like it belongs to another app.
- The action row in a note (Copy, Pin, Remind, Delete) is a light bordered strip instead of a grey slab.

## 0.32.0 — 2026-10-28

- Tags in the sidebar: each with its colour and how many notes carry it. Click one to see only those notes in the Library; click it again to clear. The Library's Tags filter is still there.
- The sidebar's rows are tighter, and the Library's search field keeps its hint text when the note reader is open.
- Intelligence opens with a smaller introduction, and the Nex AI card in a note takes less room.

## 0.31.0 — 2026-10-27

- A quieter window: smaller type, a slimmer sidebar with one New note button, and the panel switch, theme, shortcuts and search as a row of small icons.
- Capture is the editor and your notes: no hero line, counters or side card. Pinned and recent notes are small tag-tinted cards in a grid, with the counts beside their headings; actions sit under the editor as small chips.
- Library cards are smaller (four columns on a wide window) and the search field is a soft rounded field.
- Tools, the Private and Everyday shelves and Settings share one compact look: a small coloured chip, a name and one line; the Settings banner and oversized option tiles are gone.
- The assistant brief on Capture appears only when a provider is set.

## 0.30.0 — 2026-10-24

- Unified desktop buttons and field styling, including a framed monitor picker and matching palette, language, shortcut, tool-location, thread and clock selectors.
- Calculator opens Windows Calculator. PDF, Cycle and Writing portrait modules are temporarily paused without deleting saved data.
- Tools offers separate private password, bank-card and saved-message entries with existing Windows protection, plus Chrome CSV password import.
- Scheduled notes, password generation and Recurring have visible Tools entry points. Recurring supports choosing its due date/time and preserves existing metadata when edited.
- Library offers Set aside, Tags, Threads and Trash. Set aside supports manual or timed return, batch actions and Undo while retaining search and reminders.

## 0.28.0 — 2026-10-23

- Cycle period editing, deletion and typical-length settings use the shared Nex dialog shell, including its optional glass appearance.
- Library copy feedback now replaces older notices, expires automatically and offers a Close button for context-menu, keyboard and selection copies.
- Filter Library notes by creation date: Any time, Today, Last 7 days or Last 30 days. Date filters combine with text, type, tag and thread filters and can be cleared separately or together.
- Add existing tags from note details with a searchable picker, tag colors and English/Persian text matching. Tags already on the note are excluded; typing a new tag remains available.
- Attach existing tags by identity so renames remain safe, repeated attachment does not duplicate tags, and deleted tags are not recreated.

## 0.27.0 — 2026-10-22

- Bulk Pin preserves existing pins in mixed selections and pins only the unpinned notes. Selecting only pinned notes changes the action to Unpin and removes their pins together.
- The selection tooltip reflects the action, and English/Persian feedback explains the five-note pin limit when capacity is reached.
- Removed temporary native smoke tracing while retaining clear failure messages for Windows activation checks.

## 0.26.0 — 2026-10-22

- Window × and Alt+F4 hide to the tray even for older profiles; explicit Quit drains and exits. If no tray is available, close exits safely.
- Android shared menu surfaces, readable destructive items and rounded dropdowns now apply across desktop navigation and library actions.
- Cycle adds an inspectable phase ring and quick mood; PDF adds document identity and Ctrl+O/F/G; Vault adds category counts; Portrait adds metric cards and refresh.
- Tool headers explain context and retain the private locking controls. Updated installation probes and grouped physical-device acceptance checklist document remaining Windows/phone checks.

## 0.25.0 — 2026-10-22

- Delivered one-time reminders leave the Today/overdue strip and lose their Overdue badge; snooze and reminder actions keep working.
- Hide the unused gallery/list switches in the edge-panel library; window layouts retain both views.
- Resize only the panel dock and its icons, keeping open cards unchanged. Customize the reveal area's width, height and exact vertical position, with a preview and reset.
- A red dot on Settings and About indicates a newer available update in both window and panel modes.

## 0.24.0 — 2026-10-21

- Optional offline PDF reader with document search, horizontal page navigation and a direct page picker.
- An opt-in private area for passwords, bank cards and messages in Windows secure storage, with one two-minute Windows Hello unlock shared with Cycle.
- Local writing statistics and an optional AI writing portrait requested only after an explicit note-sample disclosure.
- Opt-in Cycle with private daily observations, editable period history and the selected Persian/Gregorian calendar.

## 0.23.0 — 2026-10-21

- Optional first-run setup for language, theme, accent and window restoration,
  with a notification test, backup import and keyboard shortcut tour.
- Focus on writing hides the rail, keeps the current draft and shows word/save
  status; Escape returns to the workspace. Typing no longer rebuilds window chrome.
- Browse and search provider models, use a custom Gemini API address and test
  image/audio/search/video capabilities with synthetic samples. Paste a YouTube
  video URL in the assistant to analyze it with a capable Gemini model.
- Settings search includes nested display, backup, shortcut and AI options.


- Choose whether closing the window quits Nex or keeps it in the tray; Open
  restores a hidden compact window to the cursor monitor's corner.
- Snooze a reminder for 10 minutes or remove its reminder from the toast. Repeated
  or stale actions are ignored; daily/weekly snooze continues from the new time.
- Recover a missed reminder instead of treating queue acceptance as delivery.
- Mixed-language editing follows the active paragraph without modifying text;
  selection and IME composition keep a stable direction while active.

- Read the complete release history in Persian or English from About Nex and the
  update card, without a network request.
- Use Persian digits for application counters, timers and update progress, and
  honor the selected calendar when choosing reminder dates and reviewing AI actions.

- Keep minimum-size windows usable at large text sizes: scroll compact navigation,
  wrap labels at their requested size, and adapt capture/reader actions to fewer columns.
- Prevent titles and reader type badges from overflowing narrow windows; keep
  library search readable and first-run actions reachable by scrolling.

- Make custom tool tiles, media controls and small actions usable with Enter
  and Space; show clear keyboard focus and announce localized control labels.
- Keep Tab navigation predictable in both languages and remove the extra focus
  stop inside the compact rail's More menu.

- Unify Persian terminology and tone across capture, library, settings and AI;
  localize commitment labels, weekdays and native file-picker filters.
- Keep keyboard shortcut names consistent and readable left-to-right in Persian.
- Check translation keys, placeholders and bilingual maps in CI, including
  multiline UI strings missed by the previous hygiene check.

## 0.22.0 — 2026-10-19

- Shared packages (core, data, ui, ai) brought level with Android 2.1.9:
  automatic AI capability detection and model list, fused search ranking,
  link and recurring-item fixes. The desktop app now requires Flutter 3.44.
- New compact window: Nex opens as a tall portrait card in the bottom-right
  corner of the screen, always at the same size. It can still be resized or
  maximised; turn on Settings > Display > Remember window size and position to
  reopen at the last frame instead. The edge panel is unchanged.
- New window look: a surface tinted by the theme accent, a rounded content
  card, a caption without its own bar, and a slim navigation rail of icons over
  labels (Capture, Library, Intelligence, Tools, Settings) with a More menu for
  the edge panel switch, theme and shortcuts. Wide windows keep the labelled rail.
- Library: one search row with the tag manager beside it, date headers as soft
  capsules, and the filter pills start at the leading edge in wide windows. The
  keyboard shortcut button left the filter row (F1 and More still open it).
- Note cards: a reminder and the "+N" files mark now sit in a footnote row under
  the preview instead of beside it, so a sentence keeps the card's full width.
- Reader: Copy, Pin, Remind and Delete are one tonal dock whose actions share the
  width, so none is cut off in the compact window.
- Capture: in the compact window the page opens on the editor — the hero line
  and counters give way — and the six capture actions are icon-over-label tiles,
  three across, instead of six wide buttons.
- Reminders: a repeating reminder now queues its next seven (daily) or eight
  (weekly) occurrences with Windows, so it keeps ringing for that long even if
  Nex is closed. A missed one-off reminder that Windows already delivered is not
  shown a second time by Nex.
- Settings > Display > Test notifications sends one notification now and one
  queued 15 seconds ahead, and shows Windows' own reason if it refuses. The
  reminder warning on the capture page links to Windows notification settings.

## 0.21.0 — 2026-10-19

- Add automatic update checks and background downloads from the latest stable
  GitHub release. Verify asset origins, sizes, GitHub digests and SHA256SUMS;
  offer Install & restart only after a complete, checked download.
- Save and close Nex before installing. A standalone native helper waits for
  the application to exit, locks and verifies the installer again, preserves
  the installation directory and language, then restarts Nex.
- Rebuild Intelligence around an overview, separate provider configuration,
  capability cards and progressively disclosed privacy and response controls.
- Bring Android's rounded tonal groups, icon badges, settings directory,
  visual appearance choices and colored utility cards to the Windows workspace.
- Move note intelligence below the writing, with compact circular actions and
  translation/rewrite options shown only when needed.

## 0.20.0 — 2026-10-18

- Bring Android 2.1.6 cloud adapters and action protocol to Windows: Anthropic,
  OpenAI, Gemini, OpenRouter and custom OpenAI-compatible endpoints. Keep
  separate model, image, audio and embedding settings for each provider.
- Add an Intelligence workspace with conversations, note context, image
  attachments, voice questions, source links, semantic search and a daily brief.
- Add note summaries, translation, six rewrite styles, tag suggestions, image
  OCR and audio transcription. Preview outputs before saving or replacing text.
- Keep AI off until explicitly enabled with cloud consent. Encrypt API keys in
  Windows secure storage; verify the exact configuration before activating it.
  Separate note-read, write-proposal and private-cycle permissions. Review all
  proposed changes before execution; database batches validate and commit together.
- Introduce a tag-colored card gallery with separate pinned and recent shelves,
  responsive list/reader modes, light/dark colors and large-text support. Color
  selection is stable and secondary text retains accessible contrast.
- Include an honest on-device-model placeholder for future runtime/model work.
  Local inference and live device synchronization are not enabled in this release.
- Expand CI with shared cloud-adapter and desktop AI regression tests. Continue
  automatic publication of the exact tested Windows installer and SHA256SUMS.

## 0.15.0 — 2026-10-18

- Align the portable note/attachment schema with Android 2.1.4, retaining tags,
  reminders, pins, scheduled notes and private module tables in database backups.
- Restore Android full backups even when renamed or carrying a mobile-only AI
  model; export an Android-valid shared-appearance envelope. Device IDs, OS
  permissions, clipboard integration and mobile credentials remain local.
- Match all 14 theme IDs, seeds, surfaces, base colors and motifs. Add shared
  custom accent, system theme/language, text scale and calendar preferences.
- Read and add attachments in the desktop note reader; include their text in
  search and protect their files from orphan cleanup and purge of shared media.
- Show and edit legacy text/checklist captions from Android. Include live extra
  attachments in the workspace file count, respecting removal, Undo and trash.
- Normalize Windows/POSIX paths when importing portable media. Reject newer
  schema versions and malformed shell settings before replacing the live library.
- Add Android-produced archive fixtures and independent Android-reader checks,
  plus a versioned portable contract for future iOS implementations.
- Live multi-device synchronization is not enabled by backup compatibility.
  See `docs/CROSS_PLATFORM_0150.md` for supported and unimplemented boundaries.
- New Windows versions publish their verified installer and checksum to GitHub
  Releases automatically after the complete main-branch CI succeeds.

## 0.14.0 — 2026-10-18

- Rebuilt the notebook workspace with a balanced writing/pinned layout, recently
  updated note grid, useful tool shortcuts and visible local-save feedback.
- Refined navigation, desktop-size capture controls, categorized searchable
  tools, a focused reader surface and one clear active-note outline.
- Preserve unsaved text after a failed flush; drain late input before rotating
  a capture. Restoring a backup resets the active capture only after success.
- Reader edits stay in sync with the active composer; caption updates preserve
  the caret. Quick-pasted links cannot be overwritten by the next thought.
- Fixed first-run navigation, All filter menu choices, hidden-tool visibility,
  editor keyboard ownership, pending calls during store shutdown and worker exits.
- Countdown timers catch up after Windows sleep; shell preferences keep a
  recoverable last-valid snapshot. Failed full-backup unpacking cleans staging.
- Link previews have a total read deadline, canceling continuously streaming
  responses instead of allowing each chunk to restart an idle timeout.
- Added focused data-loss, restore, navigation, filter and timer regressions.
- Release evidence and remaining native checks: `docs/WINDOWS_0140_REVIEW.md`.

## 0.13.0 (2026-10-14)

The Android-parity release: the whole interface was reworked to match the
phone app's design language, and a review pass fixed every defect found
along the way.

### Design
- The dark theme is the Android app's deep-sea navy (page `#0C141F`, cards
  `#182230`, sky-blue accent `#7CB9FF`); the light theme is the matching cool
  off-white. Every contrast floor the token tests hold still holds on the new
  ramp.
- The window paints the Android app's quiet wave motif behind its content,
  skipped in high-contrast mode.
- The capture page lost its kitchen sink: the status row, its dividers and
  the leading "New note" button are gone. One clean card, the composer, a
  compact footer, and 36px action buttons instead of 52.
- The home header is one line — title and three small counters — and the
  quick-tool buttons moved out (they all live in Tools).
- Tools tiles carry the Android grid's per-tool coloured icon chips (sky,
  amber, violet, teal, rose…), a capsule search field and tighter spacing.
- Library search is a capsule; the selection banner uses compact 34px
  actions and a flexible count so it never overflows a narrow pane.
- Everything is smaller and closer together: 36px title bar, 204/64px
  navigation rail, 40px rail rows, 76px note cards (was 80 + wider gutters),
  36px outlined buttons and lighter inputs — with every keyboard focus ring
  and contrast floor kept.

### Fixed
- A tool removed or renamed across versions crashed the whole Tools section
  at startup; stale persisted ids now resolve to removable ghost entries.
- Two identical checklist lines (same words, same state) could not be ticked
  separately — the second checkbox always toggled the first item.
- Ctrl+P could call `setState` after the library closed; the reminder picker
  could use a deactivated element after the view unmounted.
- The home's stats row and the composer footer overflowed at window widths
  below ~420px.
- Note thumbnails on the home shelf decoded full-resolution camera photos;
  they decode at thumbnail size now.
- The library pane width preference was written on every drag frame; it is
  written once, when the drag ends.
- The selected card's outline no longer cuts across the card's own corners.

### Verified
- On Windows: 178 desktop tests (including visual baselines), 192 shared-UI
  tests, 198 core tests and 199 data tests pass; 14 data tests are skipped.
  Analysis and the UI hygiene gate pass on Flutter 3.44.8.
- New regression tests cover the stale-tool fallback, the duplicate-checklist
  toggle, the wave backdrop and the narrow-window overflow fixes.
- Reviewed Windows visual baselines are committed; CI compares against them
  without regenerating expected results. Tag-management tests wait for
  asynchronous database/UI completion rather than relying on a fixed delay.

## 0.12.1 (2026-10-14)

- Reliable outside-click panel dismissal and hover between readers and tools.
- Windows display labels use the actual display device number.
- Create, rename, search and delete tags from the library.
- Deleted notes offer only restore; Undo notices expire.
- Interactive checklist previews and refreshed reader state.
- Categorized compact settings with tool search and placement controls.
- Custom desktop title bar and a minimal dark installer.

## 0.12.0 (2026-10-04)

### Upstream truth and CI
- Vendored packages replaced with DbsNex at `b00fcddf50ddee90231f6753b4fed7d8b3a9e250` (Android 1.93.3); the two shared patches were regenerated against that SHA and apply cleanly.
- Copy from the reader keeps line breaks (`NexSelectableLines`), and new tags pick the least-used of twelve accent colours, matching Android 1.93.2.
- CI no longer downloads packages from a mirror; Flutter is pinned to the same stable DbsNex uses, and new steps fail on version drift, `Color(0x…)` literals and hard-coded UI strings.
- Documentation reconciled: one upstream base recorded everywhere, a claims audit in the hand-off, and every check labelled with the toolchain it was observed on.

### Interface quality (the visible round)
- Settings no longer shows its title twice; long pages scroll with a visible fade and affordance instead of cutting off.
- The panel card no longer leaps between views: one fixed anchor with a smooth height spring for every view.
- The reader was rebuilt: metadata with a visible separator that reads correctly in Persian, one uniform action toolbar instead of unequal wrapped buttons, and a real empty state instead of blank space.
- Capture action tiles use the same theme-aware component in light and dark with WCAG-AA contrast; the local-save indicator uses the theme instead of a hard-coded green.
- Emoji panel: aligned search controls, larger category targets with hover/focus states, and an edge fade instead of a half-cut last row.
- The dock keeps one shape language and one accent rule in both themes; window-mode rail items show visible focus rings.
- Every icon-only control has a tooltip, and every colour and string now comes from nex_ui tokens and the ARB files.

### Code health
- Files over 500 lines split into cohesive units; the "under 500 lines" claim is now true and tested.
- Version `0.12.0+8` lives in one place and a test fails when any file drifts.
- Window-mode goldens (1200 px, en/fa, light/dark) added; goldens render with real shadows.

## 0.11.0 (2026-10-04)

### Upstream Alignment & Architecture (WP1, WP2)
- Vendored upstream `DbsNex` 1.93.0 packages at recorded SHA (`packages/core`, `packages/data`, `packages/ui`, `packages/ai`).
- Validated shared patches 01 and 02 with clean `git apply --check`.
- Renamed desktop package from `right_panel` to `nex_desktop`.
- Modularized native runner into focused translation units (`native_common`, `native_startup`, `native_hotkeys`, `native_tray`, `native_window`, `native_clipboard`, `native_pickers`, `native_notifications`).
- Modularized Flutter state and views under 500 lines per file (`features_state`, `capture_view`, `library_view`, `note_detail_view`, `panel_settings`, `panel_geometry`, etc.).
- Tagged golden tests and created GitHub Actions CI workflow with AI-removal verification.

### Desktop Parity Gaps (WP3)
- **Durable Reminders & Notifications:** Integrated WinRT `ScheduleToastNotification` / `CancelScheduledToastNotification` with AppUserModelID `Nex.Desktop.App`. Implemented pure Dart reconciliation engine. Reminders fire even when the app is closed.
- **Backup Restore Flow:** Full support for restoring `.nexbak` and encrypted `.nexfull` backups with recovery key, atomic SQLite staging, and safe settings reload.
- **Link Notes:** Added streaming link reader with 256 KB memory cap, 8-second timeout, Open Graph `<meta>` title/description priority over HTML title, and safe entity unescaping.
- **Commitments:** Added recurring obligations viewer and dialog with Persian Saturday-first weekday calendar.
- **Android Parity:** Enforced safe link scheme whitelist (`http`, `https`, `mailto`, `tel`) and Android copy precedence rule (caption > transcript/OCR > text content up to 50k chars > display text).

### Window Mode Desktop Experience (WP4)
- **Responsive 2-Pane Layout:** Automatically shows dual pane (timeline list + detail editor) on displays >= 900px with draggable divider and persisted width.
- **Keyboard Shortcuts:** Global and focused shortcuts: `Ctrl+N` (New note), `Ctrl+Shift+N` (New checklist), `Ctrl+F` (Search), `Ctrl+L` (Library), `Ctrl+,` (Settings), `↑`/`↓` (List navigation), `Enter` (Open note), `Esc` (Close reader/clear search), `Delete` (Delete with Undo), `Ctrl+Z` (Undo deletion), `Ctrl+P` (Pin/unpin), `Ctrl+C` (Copy).
- **Shortcuts Dialog:** Built localized shortcuts reference dialog (`F1` or `Ctrl+?`).
- **Context Menu & Multi-Select:** Right-click context menu on note cards (read, pin, copy, remind, delete) and multi-select with bulk action bar.
- **Reminder UI:** Quick reminder picker (later today, tomorrow morning, custom date/time, repeat options) and reminder badges on note cards.

### Premium Desktop UI/UX Redesign
- **Window Shell & Navigation Rail:** Elevated branding with glowing gradient logo pill, Windows 11 Fluent 2 / Linear style navigation pills with keyboard shortcut badges (`Ctrl+N`, `Ctrl+L`, `Ctrl+,`), live theme switcher, F1 shortcut launcher, and panel mode quick-switch.
- **Unified Command Bar & Filter Bar:** Integrated search pill with shortcut badge and horizontal filter capsules (All Notes, Type dropdown with icons, Tag pills with color indicators, Thread selector, Trash toggle with danger styling, and filter reset).
- **Desktop Hero Capture Card:** Elevated desktop card with emerald local persistence indicator, keyboard shortcut badges, checklist switcher, and clean outlined action triggers.
- **Document Detail & Reader:** Fluent document header with back navigation, type badge, pin toggle, and modern outlined action buttons (Copy, Open, Remind, Pin, Delete).
- **Design System Polish:** Refined keycap shortcut badges, rounded dialogs (`16px`), smooth splitter hover micro-interactions, floating bulk action toolbar, and full RTL/LTR Persian & English parity.
