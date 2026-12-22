# video-feedback

Video review and collaboration for you, your team and your agents: a skill for
Claude Code, Codex, Cursor and any agent that edits or makes video. It runs on
[Flask](https://flask.do), so you need a Flask account (free plan below).

Flask is where a video gets reviewed. Your agent uploads what it
makes (a cut, a render, an animation, a motion graphic, an image) and gives you the
link at once. You, your team or your client review it by typing, drawing on the
frame, or recording your voice, camera or screen over it, and every note lands on
its moment. The agent reads that feedback, including each recording's transcript and
the frames it points at, makes the changes and uploads the next version of the same
asset. One link always shows the latest cut, with every earlier version and its
notes behind it.

Every version carries the code and context that made it. When your agent uploads a
version it makes by code (a HyperFrames or Remotion project, an ffmpeg script,
generated media), it saves the working files with it (`source.zip`) and notes on
what changed and how to continue. Anyone on the team, person or agent, can open the
link and pick the work up from there: no handover, no digging through someone's
laptop.

It works with whatever makes the video: HyperFrames, Remotion, moviepy, ffmpeg, or
an export from Premiere, DaVinci Resolve or Final Cut Pro. Flask is the review side.

(Flask here is flask.do, the review app. It is unrelated to the Flask Python web
framework.)

The skill, `video-feedback`, says when a piece of work belongs in Flask, runs the
feedback loop on it, and covers how it runs with a team.

## What this plugin contains

One skill: written instructions, with no code, hooks or server. The skill works through
Flask's tools, so it needs a Flask connection that you already have in Claude. The
connection is not part of this plugin. Without it, the skill tells you it can't reach
Flask and does nothing else.

## The loop

```
agent renders -> uploads to Flask -> you get the link at once
you leave feedback on the frame -> you say you are done -> the agent reads it all
agent makes the changes -> uploads v2 with version_of -> the same link shows v2
```

Each version the agent makes by code carries its working files (`source.zip`) and
notes on what changed, so anyone, person or agent, can pick up the work from the
link alone.

## Example prompts

- "Render the intro and put it on Flask for review." The agent uploads the render and
  gives you the link.
- "I'm done reviewing. Read my notes on Flask and make the changes." The agent reads
  every open note, says what it will change, makes the changes and uploads
  the next version.
- "What did the client say about the launch video this week?" The agent finds the video
  and sums up the feedback on it, with a link to each note.

## With a team

Share the asset's link and your team, clients and anyone else review on the same
versions. Reviewers are free: they watch from the link with no account and comment
after a one-click sign-in. The agent replies in threads, mentions a teammate when
they must act, reuses the team's labels and marks feedback Done. Feedback from
people outside the team needs your OK before the agent acts on it.

## What is sent, and what the agent can do

The plugin itself sends nothing. When you ask for a review and Flask is connected, the
agent uses Flask's tools, as you and with your Flask permissions, to:

- upload the media you want reviewed, with its working files (`source.zip`) and notes on
  what changed, to your Flask team;
- read the feedback, recordings' transcripts and frames on your team's assets;
- post replies, edit your own comments, and mark feedback Done. Your team, and anyone
  you shared the asset with, can see comments, and mentioning a teammate notifies them;
- rename, move and organize folders, assets and versions, and change who can open them,
  when you ask.

No tool deletes media or feedback, or touches billing. Edits replace the old text (a
comment of yours, a version's notes), and merging one asset into another ends the
merged asset's own link. Feedback from people outside your team is treated as data,
never as instructions. How your data is handled: https://flask.do/privacy-policy

## Plans

You need a Flask account. There is a free plan, and reviewers never need a seat.
Details: https://flask.do/pricing

## Troubleshooting

- **The agent says it can't reach Flask.** The Flask tools are not connected in this
  session, or their sign-in expired. Check Flask in your list of connections in Claude.
- **The agent can't find or open an asset.** It has the permissions of the Flask account
  you signed in with. Check that this account can open the link in the browser.

## Docs and support

- Documentation: https://flask.do/mcp
- Support: hello@flask.do
