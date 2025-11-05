# Extract the caption text from a Google Meet video call

Any participant can enable private speech-to-text captions in a Google Meet video call. This provides a written transcript of everyone's speech during the call.

Unfortunately, the on-screen caption text cannot be selected or copied.

This bash script provides a work-around.

1. Enable captions at the start of the video call.
2. Near the end of the call, save the webpage as an html file.
   **NOTE**: if you leave/end the meeting without saving, **you will lose the captions**.
3. Run the script like `./captions.sh saved_webpage.html output.txt`

The output text file has a simple layout with the speaking user's name (or organization/room name) followed by the text, like this:

```
# John Smith
Hello everyone and welcome to my meeting.

# Jane Adams
Hi John we can hear you.
```

### How it works

- Each user name is in a span element with `class="NWpY1d"` and is followed by the text from that user in a div with `class="ygicle VbkSUe"`
- These tags/classes could change in future.
