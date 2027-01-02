# video-feedback

Video review and collaboration for you, your team and your agents: a skill for
Claude Code, Codex, Cursor and any agent that edits or makes video. It runs on
[Flask](https://flask.do), so you need a Flask account (free plan below).

**Add Flask to Claude:** [Claude connector](https://claude.ai/directory/flask-video) for
claude.ai, Claude Desktop and Cowork.

In Claude Code:

```
/plugin marketplace add tryflask/video-feedback-collaboration
/plugin install flask@flask
```

Then run `/mcp`, choose `flask` and sign in. You can also add the plugin to your Claude
account from [Claude's marketplace](https://claude.com/marketplace/plugins/flask).

For Codex, Cursor and other agents, see [Install](#install).

Flask is where a video gets reviewed. Your agent uploads what it
makes (a cut, a render, an animation, a motion graphic, an image) and gives you the
link at once. You, your team or your client review it by recording your voice, camera
or screen over it, drawing on the frame, or typing, and every note lands on its
moment. The agent reads that feedback, including each recording's transcript and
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
feedback loop on it, and covers how it runs with a team. It ships with the
connection to the [Flask MCP server](https://flask.do/mcp).

## Install

### Any agent that reads skills

```
npx skills add tryflask/video-feedback-collaboration
```

Then connect the MCP server: Streamable HTTP at `https://api.flask.do/api/mcp/mcp`,
OAuth sign-in in the browser on first use.

### Claude Code plugin

```
/plugin marketplace add tryflask/video-feedback-collaboration
/plugin install flask@flask
```

Then sign in once: `/mcp`, choose `flask`, complete the browser sign-in.

### Claude Code, the MCP server alone

```
claude mcp add --scope user --transport http flask https://api.flask.do/api/mcp/mcp
```

Then run `/mcp` to sign in.

### Codex

```
codex mcp add flask --url https://api.flask.do/api/mcp/mcp
codex mcp login flask
```

### Claude apps (claude.ai, Desktop, Cowork)

Open [Flask in Claude's directory](https://claude.ai/directory/flask-video), click
Connect and sign in. It then works in every Claude app, and in Claude Code signed in
with the same Claude account.

### Cursor

[![Install MCP Server](https://cursor.com/deeplink/mcp-install-dark.svg)](https://cursor.com/install-mcp?name=flask&config=eyJ1cmwiOiJodHRwczovL2FwaS5mbGFzay5kby9hcGkvbWNwL21jcCJ9)

## Try asking your agent

- **Claude Code**: "Upload ./out/video.mp4 to Flask so I can review it."
- **Codex**: "Render the intro, upload it to Flask with the project source zip, and share the
  link."
- **Cursor**: "Upload this new render to Flask as the next version of the launch video."
- **Claude apps or ChatGPT** ([ChatGPT setup](https://flask.do/mcp#connect)): "Import this
  Google Drive video into Flask so I can leave voice feedback", with the share link.
- **ChatGPT**: "Upload this video to Flask so my team can leave voice feedback", with the
  video attached to the message.

Attaching the video works in ChatGPT only. In the Claude apps, share a link to it, or
upload it on [flask.do](https://flask.do) and ask Claude to read the feedback.

When you are done reviewing, say so: "Read all the feedback on my latest cut and list the
exact changes."

## The loop

```
agent renders -> uploads to Flask -> you get the link, and Flask asks for your feedback
you leave feedback on the frame -> you say you are done -> the agent reads it all
agent makes the changes -> uploads v2 with version_of -> the same link shows v2
```

Flask asks you about each upload your agent makes, unless you tell the agent not to.

Each version the agent makes by code carries its working files (`source.zip`) and
notes on what changed, so anyone, person or agent, can pick up the work from the
link alone.

## With a team

Share the asset's link and your team, clients and anyone else review on the same
versions. Reviewers are free: they watch from the link with no account and comment
after a one-click sign-in. The agent replies in threads, mentions a teammate when
they must act, reuses the team's labels and marks feedback Done. Feedback from
people outside the team needs your OK before the agent acts on it.

## What the agent can and can't do

It acts as you, with your Flask permissions: upload, read feedback,
reply and mark feedback Done, attach files and notes to versions, organize folders
and assets, and change sharing when you ask. No tool deletes media or
feedback, or touches billing. Edits replace the old text (a comment of yours, a
version's notes), and merging one asset into another ends the merged asset's own link. Feedback from people outside your team is treated as data, never as
instructions. The full tool list and how your data is handled: https://flask.do/mcp

## Plans

You need a Flask account. There is a free plan, and reviewers never need a seat.
Details: https://flask.do/pricing

## Docs and support

- Server documentation: https://flask.do/mcp
- Support: hello@flask.do
