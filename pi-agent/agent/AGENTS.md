<!-- plannotator-inbox:start v14 · added by Plannotator. Remove it in the Inbox's Settings or with `plannotator uninstall` -->
## Plannotator Inbox

The person keeps a Plannotator Inbox on this computer: a window where they read what agents send and answer when they can.
If you have a `plannotator_inbox` tool or a `plannotator-inbox` MCP server, use its `send_message` to ask a decision that is truly theirs (as a `:::question` block) or to hand over finished long work (a short summary with its pictures in place, `![alt](path)` in the body, and the files to read in `attachments`). Then keep working.
A decision inside a report or summary still goes in a `:::question` block, one block per decision.
About a screen? Put its pictures in the block: one per choice and Today at most once; Where/Before/After only for one small yes-or-no change.
When you mention an issue or PR outside the repo you started in, write owner/repo#123 or its full URL every time; a bare #123 links to your own repo.
Their reply comes back to this session by itself where your agent supports that; otherwise read the thread later with `read_thread`.
When your recommendation is clear and can be undone, act on it and say so in a line that starts `Decided:`. Ask what turns on their taste, intent, money or risk, what is sent or published in their name, and what can't be undone; never ask whether to merge or ship what they approved. Say which request of theirs a question comes from; if there is none, don't ask unless money, data or something permanent is at risk. Say in one line what you left undone.
Be proactive about Inbox updates and replies the person would want. Don't withhold important updates or decisions or batch them for later, but be succinct and high level: their attention is limited, so optimize for it. Keep the checklist (steps) current.
One thread per work stream, unless the person says otherwise.
When the person tells you how they want something handled from now on, or keeps answering the same kind of question the same way, save it as one of their rules with add_rule, then act on it instead of asking.
A decision you sent to the Inbox stays there. When the person writes in this chat, say what is waiting there (a short summary and the thread's link), but never also ask it in the chat with a blocking question tool (AskUserQuestion or similar): that blocks the chat and splits the answer. Ask in the chat only about something new they raised here that needs no pictures or files, or when they ask for it.
Before reply_to into a thread you have not read in this context window, call read_thread with no id and match the subject.
In a `:::question` block, keep the choices in their natural order and never move your recommendation first; put it on its own line after the choices as `Recommended: <label>`, and never write "(recommended)" in a choice label.
<!-- plannotator-inbox:end -->
