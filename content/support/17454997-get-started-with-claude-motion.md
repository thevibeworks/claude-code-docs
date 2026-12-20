# Get started with Claude Motion

Claude Motion turns your content into short animations, like an explainer for an all-hands, an animated chart for a board deck, or a product walkthrough for customer onboarding. This guide covers creating an animation, editing it, and exporting or sharing it.

Claude Motion is available on Team and Enterprise plans. It's on by default on Team plans. On Enterprise plans, it turns on by default on January 6, 2027, including for users in custom roles with the **Artifacts** capability. It isn't on by default for organizations with a HIPAA-ready configuration, organization-wide zero data retention (ZDR), or customer-managed encryption keys (CMEK). If an owner turned it on or off in **[Organization settings > Artifacts](https://claude.ai/admin-settings/artifacts)** before January 6, 2027, or selected "Keep disabled" in the notice about this change, that setting stays.

## How Claude Motion works

An animation is an artifact made from the Motion template. Claude builds it from your prompt as code that animates the text, charts, shapes, and images in it, and it plays like a short video.

Claude Motion doesn't use a video generation model, so it doesn't create realistic footage or people. Because each animation is code, you can change one detail, like a word, a number, or the timing, and the rest stays as it was.

Every animation you create is saved in the **Artifacts** tab. Learn more about **[artifacts and how to use them](https://support.claude.com/en/articles/17153992)**.

## Create an animation

### From a chat

Ask Claude for an animation in any chat. For example:

- "Turn this quarterly report into a 30-second explainer for our all-hands."

- "Animate how our pricing plans compare, for the sales kickoff."

- "Make a short walkthrough of the setup steps for new customers."

You can also select "Output" in the message box and choose "Motion."

### From the Artifacts tab

1. Go to the **Artifacts** tab.

2. Select a Motion template.

3. Describe the animation you want.

### Tips for better results

Say who will watch it, where it will play, and roughly how long it should be. Attach the report, data, or images you want Claude to use, so the animation is built from your own content.

## Edit your animation

- **Ask Claude:** Ask for changes in the chat, like "Slow down the second scene" or "Change the Q3 number to 18%."

- **Edit directly:** Adjust the animation yourself in the editor.

## Music and sound

Claude can add background music and sound effects to an animation. They're synthesized from code, without samples, loops, or third-party recordings. Claude Motion doesn't provide licensed audio tracks, and you can't upload audio files.

If you add or record a video that has sound, the animation keeps that sound. Only add videos you have the rights to use. If an added video has music, the editor flags it so you can mute it.

Claude can also narrate an animation. The voiceover is AI-generated. Exported videos include the voiceover, except in the EU and EEA. In South Korea, exported videos also show an "AI-generated voice" label. Videos you share with "Send to" don't include the voiceover. If the voiceover will be left out, Motion tells you before you export or send.

To leave out the music and sound effects, ask Claude or export the animation as a GIF. You can add your own track in a video editor after you export.

## Add your own video or photo

You need edit access to the animation. You can add videos on the web, in Claude Desktop, and in Claude for iOS.

1. Click "Add video or photo" in the toolbar under the animation, then click "Video." You can also drag files onto the animation.

2. Pick the part you want.

3. Click "Add."

The video becomes a scene and keeps its sound. You can trim or split it on the timeline. Trimming it there hides the rest but doesn't delete it. To add a photo, click "Image" instead. JPEG, PNG, and other common formats work.

To add captions, type the words under "What's said," or use an SRT or VTT file. To add them later, select the **Captions** row on the timeline, then click "Type captions" or "Caption with Claude." Claude transcribes what's said, so check the words. "Caption with Claude" works on your organization's animations that you can edit and that aren't public. It isn't available to organizations with a HIPAA-ready configuration, customer-managed encryption keys (CMEK), zero data retention (ZDR), or K-12 terms.

You can use MP4, MOV, and WebM files, depending on your browser. You can add up to 60 seconds from each video and up to 12 videos to an animation, and the animation can be up to five minutes long. Only the part you pick is uploaded, as a smaller copy. Anyone who can open the animation can see the video, so only add videos you have the rights to. To remove a video from the animation, select its scene and click "Remove video."

Claude can trim, caption, and arrange your videos. It's designed not to change how a real person looks or sounds, apart from removing background noise.

## Record your screen, camera, and microphone

You need edit access to the animation.

1. Click "Add video or photo," then choose "Record video."

2. Choose your screen, your camera, or both, with or without your microphone. To blur what's behind you, turn on **Background blur** under **Camera** before you record.

3. Click "Record."

4. When you stop, watch the recording and click "Add to artifact."

The recording becomes a scene. With both screen and camera on, your face shows in a circle or square that you can move, resize, or hide. A recording can fill the time left in the animation, up to five minutes.

To narrate an animation yourself, click the microphone ("Record voiceover") next to the play button. The animation plays while you talk. Click "Stop recording" when you're done. To read from a script, click "Write script" in the toolbar's **More** menu or ask Claude to write one, then click "Record yourself." Your voice is included in exports.

**Important:** Anyone who can open the animation can see the recording, so get permission from anyone you record. Hiding your face doesn't remove it from the saved video. To remove a recording from the animation, select its scene and click "Remove recording."

You can record in Chrome, Edge, Firefox, and Safari. In Claude Desktop, you can record your camera and microphone, but not your screen. Recording isn't available in Claude Mobile. It also isn't available to organizations with a HIPAA-ready configuration, CMEK, ZDR, or K-12 terms, or on Claude for Government.

Captions are added automatically. To skip them, turn off "Add captions" before you add the recording.

## Export and share

To download an animation, click "Share," go to "Export," and choose MP4 or GIF. You can export the whole animation or one scene. For an animation with a clear background, you can also choose MOV. Animations start private to you. To share one, open it and click "Share." Learn more about **[sharing artifacts](https://support.claude.com/en/articles/9547008)**.

## Usage

Claude Motion counts toward your plan's usage limits, like the rest of your work with Claude. Longer or more complex animations use more of your limit than a typical message. Learn more about **[how usage and length limits work](https://support.claude.com/en/articles/11647753)**.

## Turn on Claude Motion for your organization

This section is for Owners and Primary Owners on Team and Enterprise plans.

Owners turn Claude Motion on or off in **[Organization settings > Artifacts](https://claude.ai/admin-settings/artifacts)**. It's on by default on Team plans, and for most Enterprise organizations from January 6, 2027, including for users in custom roles with the **Artifacts** capability. On Enterprise plans, owners can also limit it to specific groups with custom roles. Learn more in the **[Artifacts admin guide for Team and Enterprise plans](https://support.claude.com/en/articles/16994751)**.