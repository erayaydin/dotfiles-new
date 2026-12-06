# NeoMutt – user guide

Offline-first mail for 4 accounts. Start with `neomutt`. Press `?` anywhere for
the full key list of the current screen, `q` to go back / quit.

```text
mbsync (every 5 min)  →  ~/.local/share/mail/<account>  →  notmuch (search)  →  neomutt
neomutt  →  msmtp (queued while offline)  →  Proton Bridge / Gmail SMTP
```

| Account | Key | Address | Signature | PGP |
|---|---|---|---|---|
| Proton | `F1` | erayaydinn@protonmail.com | personal | by Proton (sign + key attach + E2E to Proton users) |
| Gmail | `F2` | erayaydin2016@gmail.com | personal | neomutt: signed + public key attached |
| Fingerprint | `F3` | eray.aydin@fingerprint.com | fingerprint | neomutt: signed (work key) + public key attached |
| Workshopsoft | `F4` | hello@workshopsoft.io | workshopsoft | none (no key yet) |

---

## 1. The screen

```text
┌ sidebar ─────────┬ message list (index) ───────────────────────────────────────┐
│ Inbox        263 │  14:02  •⚿·  Alice Smith            Re: invoice          GH  │
│ Unread       181 │ 12 Oct   ✓→  GitHub                 [repo] PR #12 merged     │
│ ─ Proton         │ 03.02.24 ↩ ★ Bob                   Weekly report            │
│ INBOX         12 │                                                             │
│ ...              ├─────────────────────────────────────────────────────────────┤
│                  │ status bar:  =gmail/INBOX  3 unread  1 tagged  ...      42% │
└──────────────────┴─────────────────────────────────────────────────────────────┘
```

Opening a message splits the screen: a few list lines on top, the message below.

---

## 2. Reading the message list

Each row: **date · status (3 chars) · sender · [count] subject · tags**

### Date

| Shown | Meaning |
|---|---|
| `14:02` | today |
| `12 Oct` | this year |
| `03.02.24` | older |

### Status column: three characters

#### 1st: read state

| Symbol | Meaning |
|---|---|
| `•` | new / unread |
| `○` | old (unread, but seen in an earlier session) |
| `↩` | you replied |
| `▪` | collapsed thread with unread mail |
| `▫` | collapsed thread, all read |
| (blank) | read |

#### 2nd: deleted / security

| Symbol | Meaning |
|---|---|
| `✗` | marked for deletion (removed on `$` / leaving the folder) |
| `×` | an attachment was deleted |
| `✓` | signed, signature verified |
| `⚿` | PGP encrypted |
| `s` | signed (not yet verified) |
| `⚷` | contains a PGP public key |
| (blank) | plain mail |

#### 3rd: tag / flag / how it reached you

| Symbol | Meaning |
|---|---|
| `●` | tagged (selected for a bulk action, see `;`) |
| `★` | flagged / starred |
| `·` | you are the only recipient |
| `→` | you are in To |
| `c` | you are in Cc |
| `ˇ` | sent by you |
| `L` | mailing list |
| `r` | you are in Reply-To |
| (blank) | not addressed to you directly (Bcc, alias...) |

### Colours (Nord)

| Look | Meaning |
|---|---|
| bright, bold sender | unread |
| dimmed grey | read |
| orange | flagged |
| purple sender | sent by you |
| teal background | tagged |
| red | deleted |
| `[3]` before subject | collapsed thread with 3 messages |
| right column (`GH`, `list`...) | notmuch tags |

### Sidebar symbols

| Look | Meaning |
|---|---|
| number on the right | unread count |
| yellow name | has new mail |
| highlighted bar | the folder you are in |
| `─ Proton` / `─ Gmail`... | account headers, their folders follow |
| Inbox / Unread / Flagged / Sent / Lists / GitHub / Invites / Encrypted | smart views over **all** accounts |

### Status bar

`=gmail/INBOX  3 unread  1 tagged  2 deleted  1 postponed ... 42%`:
folder, counters, active limit pattern (if any), position in the list.

---

## 3. Moving around

| Key | Action |
|---|---|
| `j` / `k` | next / previous message |
| `gg` / `G` | first / last |
| `Ctrl-d` / `Ctrl-u` | half page down / up |
| `Enter` or `l` | open message |
| `h` / `q` | close message (back to list) |
| `Space` | (list) fold/unfold thread · (message) next page |
| `+` | show the whole thread, from all folders |

### Changing folders / inboxes

| Key | Goes to |
|---|---|
| `F1` `F2` `F3` `F4` | Proton / Gmail / Fingerprint / Workshopsoft INBOX |
| `gi` | **unified inbox** (all accounts) |
| `gu` `gf` `gs` | unread / flagged / sent (all accounts) |
| `gl` `gh` | unread mailing lists / unread GitHub |
| `c` | change folder: type a name, `Tab` completes, `?` lists |
| `y` | list all mailboxes with counts |

### Sidebar keys

| Key | Action |
|---|---|
| `Ctrl-j` / `Ctrl-k` | move highlight down / up |
| `Ctrl-o` | open highlighted folder |
| `Ctrl-n` | jump to next folder with new mail |
| `B` | show / hide sidebar |

The folder you are in decides the From address, signature and PGP key for new mail.

---

## 4. Reading

| Key | Action |
|---|---|
| `v` | attachments (`Enter` view, `s` save, `O` open externally, `l` view) |
| `V` | open the HTML version in the browser |
| `Ctrl-b` | list links (urlscan), pick one to open |
| `N` / `M` | mark unread / mark read |
| `Ctrl-r` | mark everything in view as read |
| `F` | flag (star) |
| `t` | edit notmuch tags (unified views) |

Signed/encrypted mail is checked automatically. Green "Good signature" lines
appear at the top of the message, red ones mean a bad signature.

---

## 5. Writing

| Key | Action |
|---|---|
| `m` | new mail |
| `r` | reply |
| `R` | reply all |
| `L` | reply to mailing list |
| `@` | compose to sender |
| `f` | forward |
| `Alt-r` | resume a draft (postponed message) |

Flow: To → Subject → nvim opens (headers on top, edit freely) → `:wq` →
**compose screen**:

| Key (compose) | Action |
|---|---|
| `y` | **send** |
| `a` | attach file |
| `D` | remove highlighted attachment |
| `p` | security: sign / encrypt / clear |
| `Alt-f` | change From (picks signature/key of that account) |
| `t` / `c` / `b` / `s` | edit To / Cc / Bcc / Subject |
| `e` | edit the text again |
| `P` | postpone: save to Drafts (resume later with `Alt-r` in the list) |
| `q` | abort (asks whether to postpone) |

- Check the **Security:** line before `y`: `Sign`, `Sign, Encrypt` or `None`.
- Writing "ekte" / "attached" without an attachment → neomutt asks before sending.
- Offline? The mail is queued and sent on the next sync.
- A stray `Esc` in the Subject prompt is blocked with a clear error. Fix it with `s`.

---

## 6. Sorting & threads

| Key | Action |
|---|---|
| `o` | sort by: `d`ate, `f`rom, `s`ubject, si`z`e, `t`hreads, `r`eceived... |
| `O` | same, reversed |
| `Space` | fold/unfold current thread |
| `Alt-V` | fold/unfold all threads |

Default: threads, newest activity on top.

---

## 7. Searching & filtering

| Key | Action |
|---|---|
| `/` | **limit**: show only matching messages in this folder |
| `=` | show all again |
| `Zu` `Zf` `Za` `Zt` | only unread / flagged / with attachments / today |
| `Zs` | only from ... (type name or address) |
| `\` | **notmuch search over all accounts** (opens a result view) |
| `/` (in a message) then `n` | search text inside the message / next hit |

### Limit / tag / delete patterns (`/`, `T`, `D`)

| Pattern | Matches |
|---|---|
| `~f amazon` | From contains "amazon" (regex) |
| `=f news@linkedin.com` | From contains this exact text (no regex) |
| `~t me@x.com` / `~c` | To / Cc |
| `~s invoice` / `=s "a [b]"` | Subject (regex / exact text) |
| `~b keyword` | body contains (slower; works in `/`, `T`, `D`, not in config rules) |
| `~B word` | anywhere in the whole message (same) |
| `~d <7d` | newer than 7 days (`>1y` older than a year, `01/01/2025-31/03/2025` range) |
| `~U` / `~N` / `~O` | unread / new / old |
| `~F` | flagged |
| `~D` | marked deleted |
| `~T` | tagged |
| `~X 1-` | has at least one attachment |
| `~z >5M` | larger than 5 MB |
| `~P` | from me |
| `~p` | addressed to me |
| `~l` | mailing list |
| `~g` / `~G` | signed / encrypted |
| `~v` | part of a collapsed thread |

Combine: space = AND, `|` = OR, `!` = NOT, `( )` groups.
`~f github ~d >30d` · `~f linkedin | ~f facebook` · `!~F ~d >1y` · `(~f a | ~f b) ~U`

### notmuch search (`\`) all accounts

| Query | Matches |
|---|---|
| `from:github` / `to:me@x` | sender / recipient |
| `subject:"weekly report"` | subject phrase |
| `date:-7d..` / `date:2025-01..2025-03` | last 7 days / range |
| `tag:unread` `tag:inbox` `tag:flagged` | state |
| `tag:gmail` `tag:proton` `tag:fingerprint` `tag:workshopsoft` | account |
| `tag:list` `tag:github` `tag:calendar` `tag:signed` `tag:encrypted` | auto tags (`github` = notifications@github.com) |
| `attachment:pdf` / `mimetype:application/pdf` | attachments |
| `folder:gmail/INBOX` / `path:proton/**` | location |
| `body text words` | full-text |

Combine with `and`, `or`, `not`, `( )`: `from:amazon and date:-30d.. and not tag:inbox`

---

## 8. Deleting, archiving, bulk actions

### Single message

| Key | Action |
|---|---|
| `d` / `u` | delete / undelete (shows `✗`) |
| `a` | archive: Gmail & Workspace remove it from INBOX (stays in All Mail), Proton moves it to Archive |
| `s` | move to another folder |
| `S` | mark as spam (unified views) |

Deletions are applied on `$`, `F5` or when leaving the folder. Deleted mail
goes to the account's Trash **on the server** (Trash isn't kept locally).

### Bulk, from the current message (list **or** while reading)

| Key | Action |
|---|---|
| `XF` | delete everything **from this sender** |
| `XS` | delete everything **with this subject** |
| `Xf` / `Xs` | **tag** them instead (review first) |
| `Xl` / `XL` | show only this sender / subject (`=` back) |

The prompt is pre-filled (e.g. `=f "news@linkedin.com"`): edit it if you like,
`Enter` to run, `Ctrl-g` to cancel.

### Bulk with your own pattern

| Key | Action |
|---|---|
| `D` + pattern | delete all matching |
| `U` + pattern | undelete all matching |
| `T` + pattern | tag all matching (`●`) |
| `Ctrl-t` + pattern | untag matching |
| `;` + key | apply key to all tagged: `;d` delete, `;s` move, `;F` flag, `;N` unread |

**Safe recipe:** `T` → `~f newsletter ~d >30d` → look at the `●` rows → `;d` → `$`.

**Unified views** (`gi`, `\` results): `D` doesn't work there. Use `T`/`Xf` and then `;d`.
`a`/`d` there only set tags. The next sync moves the mail inside the right account.

---

## 9. Syncing

### Sync switch (polybar mail icon)

| Icon | Meaning |
|---|---|
| green `󰇮 264` | sync **ON**, 264 unread in all inboxes |
| blue `󰑓` | syncing right now |
| grey `󰇯 264` | sync **OFF** |
| `↑2` after the count | 2 mails queued, waiting to be sent |

| Click | Action |
|---|---|
| left | toggle ON / OFF |
| middle | sync now (only while ON) |
| right | open neomutt |

- **ON:** syncs immediately (the GPG passphrase popup appears **now**, when you
  asked for it), then every 5 minutes.
- **OFF:** no network traffic, nothing decrypts your passwords (gpg-agent's
  cache is cleared). neomutt works offline. Mail you write is **queued** and goes
  out on the next sync after you turn it back on. `$` / `F5` only re-index locally.
- CLI: `mail-toggle on|off|toggle|now|status`. Force one sync while OFF:
  `MAILSYNC_FORCE=1 ~/.local/etc/neomutt/scripts/mailsync`.
- The switch survives reboots (it's whether `mailsync.timer` is enabled/active).

### Keys
| Key | Action |
|---|---|
| `$` | save changes + **quick sync** (INBOX/Sent/Drafts of all accounts, ~6 s) |
| `F5` | save changes + **full sync** (All Mail, labels, spam, trash upload) |
| (automatic) | full sync every 5 min (`systemctl --user status mailsync.timer`) |

"Mailbox was externally modified" = a background sync renamed files while you
were reading (e.g. you read the mail on your phone). Harmless. Press `$` after
marking things so nothing is pending.

Outside neomutt:

```sh
~/.local/etc/neomutt/scripts/mailsync              # full sync
~/.local/etc/neomutt/scripts/mailsync --quick      # inboxes only
~/.local/etc/neomutt/scripts/mailsync gmail        # one account
journalctl --user -u mailsync -n 30                # last sync logs
/usr/share/doc/msmtp/msmtpq/msmtpq --q-mgmt -d     # show queued (offline) mail
```

---

## 10. Encryption (PGP) in practice

- **Proton:** Proton signs, attaches its key (`84312DF9…`) and encrypts to Proton
  users automatically. neomutt adds nothing.
- **Gmail:** neomutt signs (PGP/MIME, `signature.asc`) and attaches your public key.
  It encrypts automatically **only if every recipient's key is in your keyring**.
- Get someone's key once (Proton users, WKD-enabled domains):
  `gpg --auto-key-locate clear,wkd --locate-external-keys friend@proton.me`
- In compose, `p` forces encrypt / sign / plain for one mail.
- Encrypted mail shows `...` as subject in other clients. The real subject is inside the encrypted part.

---

## 11. Files

| Path | What |
|---|---|
| `neomuttrc` | core settings, account switching hooks, status symbols |
| `accounts/*.muttrc` | per account: From, signature, PGP, archive key |
| `signatures/*` | signatures |
| `binds.muttrc` | all custom keys |
| `mailboxes.muttrc` | sidebar + smart views (labels auto-listed) |
| `colors.muttrc` | Nord theme |
| `gpg.muttrc` | PGP policy, key pinning (`crypt-hook`) |
| `notmuch-view.muttrc` | archive/delete behaviour in unified views |
| `mailcap` | how attachments / HTML open |
| `scripts/mailsync` | sync: outbox → mbsync → notmuch → notification |
| `scripts/sendmail` | send now, or queue if offline, header sanity check |
| `scripts/bulkpattern` | the `X*` keys |
| `scripts/notmuch-apply` | applies unified-view archive/delete per account |
| `../isyncrc` | mbsync: what syncs where |
| `../msmtp/config` | SMTP per account |
| `../notmuch/default/config`, `hooks/post-new` | index + auto tags |
| `~/.local/share/mail/` | the mail itself (Maildir) |

---

## Setup & maintenance

## One-time setup

### 0. Unlock GPG once per session

`pass show gmail.com/erayaydin2016/isync >/dev/null` (enter the passphrase in pinentry)

### 1. Proton Mail Bridge

Bridge stores its own vault key in `pass` (`docker-credential-helpers/...`), that's normal.

1. Stop anything Bridge-related: `systemctl --user stop protonmail-bridge; pkill -f protonmail/bridge`
2. Interactive login (CLI, foreground): `protonmail-bridge-core --cli`
   - `login` → Proton email, password, then 2FA code (and mailbox password if you use two-password mode)
   - `info` → note the **Password** shown for IMAP/SMTP (this is NOT your Proton password)
   - `cert export` → enter `/home/eray/.local/etc/protonmail/bridge-v3` (writes `cert.pem` + `key.pem`)
   - `exit`
3. Save the Bridge password: `pass insert protonmail.com/erayaydinn/bridge-imap`
4. Run Bridge in the background: `systemctl --user enable --now protonmail-bridge`
5. Test: `mbsync -c ~/.local/etc/isyncrc -l proton-main` should list INBOX, Sent, Archive...

### 2. Gmail (erayaydin2016@gmail.com)

Reads line 1 of `pass gmail.com/erayaydin2016/isync`, must be a 16-letter app password.
Test: `mbsync -c ~/.local/etc/isyncrc -l gmail-inbox`. If "AUTHENTICATIONFAILED":
create one at https://myaccount.google.com/apppasswords and `pass edit gmail.com/erayaydin2016/isync`.

### 3. Workshopsoft (hello@workshopsoft.io)

Reads line 1 of `pass workshopsoft/gmail.com/hello@workshopsoft.io`.
That is probably the web password, Google rejects it for IMAP. Then:

1. admin.google.com → Security → Authentication → 2-Step Verification: allow; enroll hello@ in 2SV
2. Signed in as hello@: https://myaccount.google.com/apppasswords → create "neomutt"
3. `pass insert workshopsoft/gmail.com/hello@workshopsoft.io-imap` and change the two
   references (`isyncrc` PassCmd, `msmtp/config` passwordeval) to that entry
4. Test: `mbsync -c ~/.local/etc/isyncrc -l workshopsoft-inbox`

### 4. Fingerprint (eray.aydin@fingerprint.com, app password)

Reads line 1 of `pass fingerprint/gmail/bridge` (app password from
https://myaccount.google.com/apppasswords). Okta SSO only protects browser
logins, app passwords authenticate directly at Google, so IMAP/SMTP work.
Test: `mbsync -c ~/.local/etc/isyncrc -l fingerprint-inbox`

### 5. First sync + timer

`~/.local/etc/neomutt/scripts/mailsync` (all mail, first run can take hours)
then `systemctl --user enable --now mailsync.timer` (every 5 min) and run `neomutt`.

## Adding another Gmail / Workshopsoft address

1. `isyncrc`: copy the `gmail` block, rename `gmail` → `<name>` everywhere, change `User`/`PassCmd`.
2. `msmtp/config`: copy an account block.
3. `neomutt/accounts/<name>.muttrc` + `signatures/<name>`.
4. `neomuttrc`: one `folder-hook "/<name>/"` and one `send-hook "~f <address>"` line.
5. `mailboxes.muttrc`: one `mailboxes` line. `notmuch/default/hooks/post-new`: one `+<name>` tag line.
6. `scripts/mailsync`: add to the default `accounts=(...)`.
   Also add a `Group <name>-quick` (inbox/sent/drafts) at the end of `isyncrc` for `$`.
   Check the server's folder names first (`mbsync -c ~/.local/etc/isyncrc -ls <name>-remote`):
   Workspace accounts in Turkish use `[Gmail]/Tüm Postalar`, `Gönderilmiş Postalar`...
   Same-tenant aliases (e.g. `info@workshopsoft.io` as a "Send mail as" alias) only need
   an `alternates` entry, the `@workshopsoft\.io` send-hook already covers them.

## PGP policy

- **Proton:** neomutt does no PGP. Proton signs, attaches its key `84312DF9…`
  and encrypts to Proton/WKD users (doing it in neomutt too gave duplicate,
  broken attachments through Bridge).
- **Gmail** (`1ADCAE73…`) and **Fingerprint** (work key `F04203B4…`): PGP/MIME
  **signed** (detached `signature.asc`) + public key attached as
  `publickey-<addr>-0x<id>.asc` (`application/pgp-keys`).
- **Encrypted automatically** when every recipient has a valid key in the
  keyring, with protected headers (subject hidden, shows `...` elsewhere).
  Always encrypted to yourself too, so Sent stays readable.
- `crypt-hook` in `gpg.muttrc` pins addresses with several local keys to the
  right one (erayaydinn@protonmail.com → Proton's `84312DF9…`).
- Per mail: compose `p` (sign / encrypt / clear), `D` on the key attachment drops it.
- Workshopsoft has no key yet. Suggested (modern, ed25519/cv25519):

  ```sh
  gpg --quick-gen-key "Eray Aydın <hello@workshopsoft.io>" ed25519 sign,cert 2y
  gpg --quick-add-key <FPR> cv25519 encr 2y
  ```

  then set `pgp_default_key`, `pgp_sign_as`, `crypt_autosign = yes` and the
  `my_hdr Attach:` line in `accounts/workshopsoft.muttrc` (copy from `gmail.muttrc`).
