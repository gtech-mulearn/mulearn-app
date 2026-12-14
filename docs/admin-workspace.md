# Admin workspace

How the app's admin tools are grouped, and why. Status: **approved, being
built**. Sources: mulearnbackend `dev` (endpoints and permissions) and
mulearn-dashboard `dev` (`src/lib/management-items.ts`,
`management-sections.ts`, `nav-config.ts`). Who sees which row is decided in
`lib/core/session/workspace_access.dart` (`AdminTool`).

## Rules the grouping follows

1. **One screen, one level.** The Admin home is a single list with headings.
   Every row opens its tool directly. Headings sort; they are not screens to
   tap through. The dashboard's hub → section card → page costs two extra taps
   on a phone and is where its duplicates come from.
2. **Grouped by what is being managed.** An admin arrives thinking "a member",
   "a task", "a college", not "a verification" or "a configuration".
3. **Every action has exactly one home.** Approve and reject exist only in
   Approvals. Other screens may show a "Pending" chip that links there, never a
   second set of buttons.
4. **A row shows only if the backend lets the user do it.** The role lists below
   are the backend's own checks on `dev`. A role counts once it is verified,
   as the app already requires for Admins; until then the user sees the
   "pending verification" banner instead. A heading with no visible rows is
   hidden. The backend still decides every request.
5. **On the phone only if it is done away from a desk.** Deciding, looking up,
   small edits, sending, sharing. Spreadsheets, bulk imports and rarely-changed
   configuration stay on the web (list at the end, each with its reason).

## The Admin home

The Platform workspace becomes **Admin**. The separate Team workspace goes; its
contents move under Outreach.

| Heading | Row | Who sees it | Why it is here |
|---|---|---|---|
| *(top, no heading)* | **Approvals** (count badge) | Admin | Deciding is the most common admin job and the one that can't wait for a laptop. All queues have the same shape (a request, approve or reject), so one inbox with filter chips beats five pages. It sits above the headings because it is the only row with a count. |
| Directory | **Members** | Admin | Find anyone; the member page holds their roles (add or remove one at a time), karma history, organisations and IGs. Roles live on the member, not on a separate "Manage roles" page, because a role change is always about one person. |
| Directory | **Organisations** | Admin | Colleges, companies and communities. Affiliation, departments and college level are fields on the organisation page, not separate pages: each is a property of one organisation. |
| Learning | **Interest Groups** | Admin, IG Lead | The tracks members learn in. Edit details, activate or deactivate. |
| Learning | **Tasks** | Admin, Fellow, Associate | What members do for karma. List, search (title, hashtag or IG), filter by source and status, edit, activate or deactivate. Task types are a field here, not their own row: there are a handful and they change rarely. The backend's task lists can't filter by IG or type yet, so search covers them. |
| Rewards | **Karma vouchers** | Admin, Fellow, Associate | Karma given by hand. Issue, edit or delete an unclaimed voucher. Separate from Learning because it is about what a member *gets*, not what is offered, and the permissions differ from Achievements. |
| Rewards | **Achievements** | Admin, or granted Achievement Management | Badges. List, award one to a member, revoke with a reason. |
| Outreach | **Announcements** | Admin, or granted Push Notifications | In-app announcements (moved from Team). Search (title or message) and Live, Expired and source filters, as on the dashboard; the backend filters, so paging and the count follow them. Delete all is offered only when nothing is filtered, because it deletes every announcement. |
| Outreach | **Push campaigns** | Admin, or granted Push Notifications | One list of push campaigns. Today the app has two (Platform → Notifications and Team → Campaigns) calling the same endpoint; they merge here. The composer's "Send test to me" is the app's only test push: it tests the real draft, and everyone who sends campaigns can use it. Delivery stats (reach, phones, and for each kind of push how many were sent, opened or failed over the last 7, 14 or 30 days) are on this screen too, where the people sending can see them. The backend gives totals for a period, not a day-by-day breakdown. Delivery also lists each reminder's copy versions, best open rate first. The audience pickers (roles, interest groups, colleges, people) list `push/admin/audience-options/`, the same lists the dashboard uses. The list refreshes by itself while a campaign is sending or due, as the dashboard's does. A campaign older than the newest 100 opens by id. |
| Outreach | **Short links** | Admin, Fellow, Associate | `mulearn.org/r/…` links: create, edit, copy, share, click stats. Here because short links exist to be posted and sent, and their click counts measure outreach. |
| Outreach | **Sent history** | Admin, or granted Push Notifications | Who sent which announcement or push, to whom (the Team activity log, renamed for what it shows). Filters by who did it (μID) and by days (UTC days, as the backend counts them). Campaigns the scheduler started show as sent on schedule, under the person who scheduled them. |
| System | **Push settings** | Admin | Pause all pushes, daily limits, sending speed, default quiet hours and the reminder window (all editable, within the ranges the backend sends), each reminder and each kind of activity push on or off: the engine's settings only. Each reminder's description is built from its current settings. In System, not Outreach, because it changes how every message is delivered rather than being a message; it is Admin-only like the rest of System. |
| System | **Error log** | Admin, Fellow, Tech Team | Recent backend errors, newest first. Read-only on the phone. |

Who-sees-it for a Fellow, for example: Tasks, Karma vouchers, Short links,
Error log; with the Push Notifications grant, also Announcements, Push
campaigns and Sent history. An IG Lead sees only Interest Groups. A member
with no admin role and no grant sees no Admin workspace at all.

### How it looks

The Admin home is built like the learner's Home, from the same design
system parts, so it does not read as a separate app:

- **Approvals is the screen's one slab** (cobalt `MuSlab`): the count in a
  white pill ("2,030 waiting", "None waiting", or nothing while unknown), what
  the queues hold, and an ink "Review requests" button. One loud thing per
  screen, as on Home; a Fellow without Approvals gets no slab.
- **Headings are section titles** in sentence case (`MuSectionTitle`), as on
  Home ("Up next", "Your workspaces"), not small grey capitals.
- **Each tool is a door** (`MuDoorCard`, the same card as Home's workspace
  doors): a coloured icon well, the tool's name and one line on what it does.
- **Each heading has its own well colour**, so the page reads by colour
  before words: Directory blue, Learning orange, Rewards yellow, Outreach
  pink, System grey. They are the printed IG colours; volt stays for karma.
- Inside the tools, lists and statuses use the same rows, pills and buttons
  as the Campus and Mentor workspaces. An IG's code badge has the IG
  sticker's shape (one sharp corner), as on the learner's IG screens.

## Approvals: the queues

Filter chips, each with its own count. A chip with nothing pending is hidden.

| Chip | Backend | Approve | Reject |
|---|---|---|---|
| Roles (Campus Lead, Enabler, Lead Enabler, Zonal and District Campus Lead) | `user/verification/` | `PATCH {verified:true}` | `DELETE` the request (confirm first: the request is removed) |
| Mentors (new applications and tier changes) | `mentor/list/?status=PENDING`, `mentor/change-requests/` | `mentor/verify/<id>/ {status:APPROVED}` | same, `REJECTED` with a note (required) |
| Tasks (from mentors and companies) | `task/pending/` | `task/<id>/review/ {action:approve}` | `reject` with a reason, or `request_changes` |
| Organisations (added by members) | `organisation/verify/list/` | `POST organisation/verify/<id>/ {verified:true, org_id}`: the request is mapped to the matching organisation in the directory, which the backend requires | `{verified:false}` |
| IG requests (from companies) | `ig/request/?status=requested` | `ig/request/<id>/ {status:active}` | `{status:rejected}` |

Not in Approvals, on purpose: **member → college links** (`user/unverified-org-links/`).
Campus Leads already approve these in the app's Campus workspace, and they are
the people who know their students. A second copy for Admins would be the
duplicate rule 3 forbids.

## What changes in the app today

- Platform workspace → **Admin**, laid out as above.
- **Team workspace removed.** Announcements, Push campaigns and Sent history
  move under Outreach; existing screens are reused, not rewritten.
- **Notifications screen split**: its campaign list and delivery stats are
  merged into Push campaigns, and its engine settings are now Push settings.
  The standalone "Send me a test push" is gone; the composer's "Send test to
  me" stays.
- Home and Profile keep one entry: "Admin workspace".

## Kept on the web, and why

| Dashboard page | Why not on the phone |
|---|---|
| Bulk imports and CSV/Excel exports (users, tasks, vouchers, organisations, roles, achievements) | Need a spreadsheet and a file; nothing to do with one on a phone. |
| Manage Roles (create, rename, delete role types; bulk assign) | Changes the role catalogue for everyone; rare, and a mistake affects thousands. Single role changes are on the member page. |
| Edit user (full form) and delete user | The backend's full edit replaces *all* of a user's roles and marks them verified; delete is a hard delete. Too destructive for a small screen. |
| Suspend user | No backend endpoint exists yet ([mulearnbackend#3513](https://github.com/gtech-mulearn/mulearnbackend/issues/3513)). |
| Mentor roster, assign, revoke, deactivate | Rare and destructive (revoke deletes the role). Approving applications is in Approvals. |
| Session verification, Manage interns | Not asked for in this round. |
| Organisation merge and transfer | Moves every member and deletes the source organisation; cannot be undone. |
| Achievement rules, simulate, debug, bulk issue | Rule authoring and testing; desk work. |
| Dynamic types | Grants admin permissions to people; security configuration. |
| Locations, College levels (catalogue), Channels, Discord moderation, Features, Homepage | Rarely changed site configuration. |
| Task types (create, rename, delete) | Rare; a filter on Tasks covers reading them. |
| Reminder tuning in Push settings: lead times, streak hours and days, cooldown, and writing or removing copy versions | Tuning that is done rarely and judged against the copy-version numbers side by side; a wrong lead time or a broken copy reaches everyone the reminder goes to. The app shows each reminder's settings in its description, turns it on or off, and shows how each copy version did. |

## Backend items found on the way

None of these block the grouping. Each was checked against the `dev` code
before filing.

| Issue | What | Effect on the app |
|---|---|---|
| [mulearnbackend#3513](https://github.com/gtech-mulearn/mulearnbackend/issues/3513) | No endpoint sets `suspended_at` (the backend already honours it) | Suspend stays out until it exists |
| [mulearnbackend#3514](https://github.com/gtech-mulearn/mulearnbackend/issues/3514) | `user/<id>/` PATCH with `roles` replaces every role as verified and skips the self-change guard | The app uses `roles/user-role/`, one role at a time |
| [mulearnbackend#3515](https://github.com/gtech-mulearn/mulearnbackend/issues/3515) | `achievement/issued-log/?search=` uses `user_id__first_name` | Achievements log: no search until fixed |
| [mulearnbackend#3516](https://github.com/gtech-mulearn/mulearnbackend/issues/3516) | `error-log/` returns the whole file | The app shows only the newest entries |
| [mulearnbackend#3517](https://github.com/gtech-mulearn/mulearnbackend/issues/3517) | `url-shortener/edit/` ignores `title` | Title is read-only after creating until fixed |
