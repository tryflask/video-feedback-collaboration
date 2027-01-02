# Flask

Make better videos by giving better feedback. Talk and draw over the video to share
what you really mean, and your agent makes the next version from it.

Flask (https://flask.do) is a video review app. It is unrelated to the Flask Python web
framework.

## What is in the plugin

- **The Flask connector**, one remote server: `https://api.flask.do/api/mcp/mcp`. You
  sign in with your Flask account. It is the same server as the Flask connector in
  Claude's directory.
- **The `video-feedback` skill**, which describes how a round of video review works in
  Flask.

The plugin has no hooks, scripts or local programs.

## How it works

1. You ask your agent to put a video, animation or image on Flask. It uploads the file
   and gives you a link. Flask asks for your feedback on it, unless you tell the agent
   not to.
2. You, your team or your client open the link and leave feedback on the frame: typed
   comments, drawings, or a voice, camera or screen recording.
3. You tell the agent the review is done. It reads the feedback, makes the changes and
   uploads the next version to the same link.

## Example prompts

- "Render the intro and put it on Flask for review."
- "I'm done reviewing. Read my notes on Flask and make the changes."
- "What did the client say about the launch video this week?"

## Data

The plugin sends data only to Flask. The agent acts with your Flask permissions. It
uploads the media you ask it to upload and, for videos made by code, the project's
working files and notes when you want them kept with the version. It reads the feedback
on your team's assets, and it posts replies, organizes assets or changes sharing when
you ask. No tool deletes media or feedback, or touches billing.

Privacy policy: https://flask.do/privacy-policy

## Troubleshooting

- **Flask's tools are missing.** The Flask connector is not signed in yet.
- **The agent can't open an asset.** It has the permissions of the Flask account you
  signed in with. Check that this account can open the link in the browser.

## Plans and support

You need a Flask account. There is a free plan: https://flask.do/pricing

Documentation: https://flask.do/mcp. Support: hello@flask.do
