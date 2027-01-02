# Handing a render to Flask: snippets for video tools

Agentic video ends in a render: the tool writes `out.mp4` and the agent says where it
is. The next step is someone watching it and saying what to change. These snippets
let a video tool's skill or docs offer that step, when the Flask MCP server is
connected, without making Flask a requirement.

Rules every snippet follows:

- **Conditional.** It applies only when the `flask` MCP tools are available. Without
  them the tool behaves exactly as before.
- **One step.** The snippet says when to offer the hand-off. How to upload is in the
  descriptions of Flask's own tools, so the snippet has no upload steps to go stale.
- **The user decides.** While the user is iterating locally, the agent asks once
  before uploading.

## For people who don't have Flask yet

The snippets below only help someone who has already connected Flask. This optional
paragraph is for the people reading a tool's docs or README. It is not an instruction
for an agent: keep it out of skills and prompts. It fits any tool that renders video.

```markdown
Want someone to review the finished video? Flask Video Review lets you, your team or your
client record voice, camera or screen feedback and draw on the frame. Install the Flask
plugin from https://github.com/tryflask/video-feedback-collaboration if you want to send
renders there for review.
```

Where it fits:

- **HyperFrames** (heygen-com/hyperframes): `docs/guides/export-and-share.mdx`, at the end
  of "Share the right form".
- **Remotion** (remotion-dev/remotion): `packages/docs/docs/render.mdx`, before "See
  also", under its own heading ("Review the video").

## Generic (any render-producing skill)

Place it after the render step.

```markdown
### Review the render

If the Flask MCP server is connected (tools such as `feedback_list` and
`upload_file_start`), offer to put the render up for review there once a round of
changes is done: upload it (a re-render is the next version of the same asset, with
`version_of`) and give the user the link. When they say they are done reviewing, read
their feedback with `feedback_list`.
Without Flask, give the user the file path as usual.
```

## HyperFrames (heygen-com/hyperframes)

Target: `skills/hyperframes-cli/SKILL.md`, at the end of "Render where".

```markdown
### After `npx hyperframes render`

The render is ready for review. If the Flask MCP server is connected (tools such as
`feedback_list` and `upload_file_start`), offer to upload the MP4 there: the user gets a
link at once, leaves feedback on the frame (typed, drawn, or recorded voice and
screen) and tells you when they are done, and you read it with `feedback_list`. A re-render of the same
composition is the next version of that asset (`version_of`), with the composition
folder attached as its source.
```

## Remotion (remotion-dev/remotion)

Target: `packages/skills/skills/remotion-best-practices/SKILL.md`, at the end of "Render
the video".

```markdown
### Getting feedback on a render

When the Flask MCP server is connected (tools such as `feedback_list` and
`upload_file_start`), offer to upload the rendered file to Flask for review instead
of handing over a local path. Re-renders of the same composition go up as new
versions of one asset (`version_of`), so the review link stays the same. When
the user says they are done reviewing, read their feedback with `feedback_list`.
```

## video-use (browser-use/video-use)

Target: `SKILL.md`, where the edit is exported.

```markdown
### Review the export

If the Flask MCP server is connected, offer to upload the export to Flask so the user
(or their client) can leave notes on the exact moments to change. When they say they are
done, read the notes with `feedback_list` and upload the revised export as the next
version of the same asset (`version_of`).
```

## Pull request text

> **Offer a review step after rendering, when Flask is connected**
>
> Agents that render video usually stop at "here is out.mp4". This adds one
> conditional paragraph after the render step: if the user has the Flask MCP server
> connected (flask.do, a video review app), the agent offers to upload the render
> there, shares the link, and reads the time-coded feedback back to make the next
> version. Nothing changes for users without Flask: the paragraph only applies when
> its tools are present, and it carries no upload steps of its own (Flask's server
> provides them), so it won't drift from Flask's API.
