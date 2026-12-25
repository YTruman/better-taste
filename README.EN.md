# Better Taste

**English** | [中文](README.md)

![Better Taste. If it was worth a look, save your take. Let AI use today’s judgment next time.](docs/images/en/better-taste-cover.jpg)

<p align="center">
  <a href="CHANGELOG.md"><img src="https://img.shields.io/badge/version-v1.0.0-2454C4" alt="version · v1.0.0"></a>
  <a href="LICENSE"><img src="https://img.shields.io/badge/license-MIT-319143" alt="license · MIT"></a>
  <img src="https://img.shields.io/badge/feedback-ratings%20%2B%20notes-B45309" alt="feedback · ratings + notes">
  <img src="https://img.shields.io/badge/tested-67%20scenarios-167C72" alt="tested · 67 scenarios">
  <a href="#how-to-rate"><img src="https://img.shields.io/badge/demo-watch-B72D2D" alt="demo · watch"></a>
  <img src="https://img.shields.io/badge/built%20by-Truman%20%40%20YITANG-183653" alt="built by · Truman @ YITANG">
</p>

> **A way to show AI what you like, even when you can’t put it into words.** As you pick photos, shortlist stories, or revise a proposal, tell AI what works and what doesn’t. Better Taste saves those choices and your reasons so AI can draw on them the next time you create something.


## If AI is getting so good, why am I still here picking photos?

You used to wait two days for a designer to send three poster concepts. You picked one.

Now you tell AI, “Give me twenty more.”

They’re ready in seconds. Your turn.

> Nope. Next.
>
> Oh, I like this one. Keep it.
>
> Wait, which one had that gorgeous light? Number seven or seventeen?
>
> Why does the skin look like plastic again? Didn’t we go over this last time?

By the end of the afternoon, you’ve spent more time flipping through images than doing anything else.

You finally pick one, download it, send it off, and close the window. Next week, you need another poster. Your AI asks, **“What sort of style do you like? Could you send a few references?”**

What was that whole afternoon for?

Making another image costs less and less. Your judgment matters more and more. An image used to take hours to make and seconds to assess. Now AI can make hundreds at a time. You still have to decide which ones work, why they work, and which mistakes you never want to see again.

![Four ways judgment gets lost: you never write it down, the tool forgets it, ratings mean different things, or the next task ignores it.](docs/images/en/better-taste-lost.jpg)

**You saved the photo. What happened to all the judgment that went into choosing it?**

## I couldn’t tell you what my taste is

Here’s a real problem that came up when we were working on Better Taste. Over the years, one team had collected **3,000 photos and other assets**. How would you teach an AI to pick photos the way you do?

“Easy. Write a prompt.”

All right, finish this sentence: “The photos I like usually have these things in common…”

A little harder than it sounds, isn’t it?

![Recognizing a good photo is easier than explaining a preference, finding exceptions, and knowing when a rule still applies.](docs/images/en/better-taste-difficulty.jpg)

An experienced retail scout stands outside a storefront for a minute and knows to pass on the lease. A teacher flips through a stack of assignments, pulls one out, and says, “We should talk to this student.”

Now ask either of them to write a handbook that would let someone else make the same calls.

**Knowing what to pick and explaining how you know are two different skills.**

## Another way to teach AI

If you know the magazine’s name goes in the top left corner, tell the AI to leave room there. No need to make it guess.

What about the things you can’t quite explain yet?

![Two ways to teach AI: state a clear rule up front, or make a choice and refine it together using the next example.](docs/images/en/better-taste-teach.jpg)

Imagine this conversation:

![Two orange cats in the sun. On the left, sunlight covers the cat’s back. On the right, it falls in small patches through the leaves.](docs/images/en/better-taste-which-cat.jpg)

> **You:** The one on the right. 95.
>
> **AI:** Should I look for more orange cats for the next issue?
>
> **You:** It doesn’t have to be a cat. It’s the light coming through the leaves.
>
> **AI:** How about this one? A bike under a tree, with the same patches of sunlight on the seat.
>
> **You:** Yes! Just not that harsh midday glare. I want it to feel cool, like sitting in the shade.

A minute ago, all you knew was that you preferred the picture on the right. One more example helped you describe the exact kind of light you wanted.

**If you can choose, you can start teaching. You don’t have to spend a weekend turning ten years of experience into a manual.**

Better Taste guides your agent to save a reference to the original, your choice, and your exact words together. The next time you ask, the agent can bring back the example, suggest what might have mattered, and show you a new set of options.

If it guesses wrong, correct it. A single 95 tells the AI that you chose a photo. It doesn’t tell it that you love orange cats. **You get to check the pattern the AI thinks it sees. A guess should never be passed off as something you said.**

## Where does this help?

| What you’re choosing | What you’d like AI to do next time |
| --- | --- |
| **Other people’s work** — photos, ads, industry reports | “Find the ones I actually want to learn from. Leave out the things I just bookmarked to read later.” |
| **Your own work or AI drafts** — covers, headlines, soundtracks | “Take the first pass. Catch the issues I flagged last time before I have to point them out again.” |
| **Professional decisions** — products, proposals, student work | “Why did we turn down a similar proposal? Pull up the reasons so I can see what’s changed.” |

Where should you start? Ask yourself: **Will I do this again? Do I have a lot to sort through? What does a bad choice cost?** Picking three stories from forty pitches every week is a good candidate. Even if you only review products twice a year, finding the reason you rejected one last time could save a round of research.

If it’s a one-off and you’ll never use the decision again, just pick and move on.

## How to install

Copy the prompt below and send it to your AI agent:

```text
Please install Better Taste from https://github.com/YTruman/better-taste

After installation, confirm that the client recognizes the skill and that SKILL.md, references/quick-start.md, and references/scenario-scan.md are all present and readable. If installation fails, any file is missing, or verification is not possible, explain the issue and stop.

Once verified, confirm installation in one sentence. If I have already specified a task, proceed directly with it. Otherwise, read the “欢迎语” (Welcome) section in references/quick-start.md, present it faithfully in English, and wait for my choice. Do not automatically scan my projects or start integrating the skill.
```

Once installed, you can simply tell your AI agent:

- **“Help”** — Learn how to use Better Taste in one minute.
- **“Find use cases”** — Discover where Better Taste could be most useful in your work.
- **“Integrate Better Taste into this project”** — Get started right away.


## Do I have to rate all 3,000 photos first?

Of course not. **You’re here to pick a photo, not label a dataset.**

Imagine you’re choosing another cover for the same series next month. This time the subject is a bike by the curb.

![An example, not a benchmark: instead of starting over, retrieve the previous cat photo and its note about dappled light to shortlist street scenes.](docs/images/en/better-taste-library.jpg)

If all you saved was a picture of a cat, it might never occur to you to look there. But a note that says “The cat can go. Keep the light through the leaves” helps you choose a picture **without a cat**.

If your agent can view images and has permission to read your ratings and originals, try this:

```text
I picked photos for the summer issue last time. Find the originals I rated 90 or higher
and the notes I left. Which details would carry over? Shortlist three street shots
from this batch, with a bicycle as the subject. Show me each original and why it made
the cut. If a file or a reason is missing, say so. Don’t invent one.
```

One reference is enough to start. You’ll be looking through photos again anyway. Leave another note the next time something catches your eye.

## How to rate

Suppose AI gives you a hundred images. You skim past most of them. Do you really care whether number 43 deserves a 32 or a 37?

But one of them belongs on your next cover. Another makes you want to say, “Please never do that again.” Those two are worth a few extra seconds.

![Skip unremarkable items, dislike dealbreakers, or tap the heart and rate from 60 to 99. A reason helps most at either extreme.](docs/images/en/better-taste-scale.jpg)

The scale is deliberately uneven. **Most of the time, keep moving. When something is unusually good or really bothers you, say a little more.**

| Your first reaction | What to do |
| --- | --- |
| “Fine. Next.” | Skip it. Unrated doesn’t mean disliked. |
| “Worth keeping.” | Tap ♥ for **60**. That’s often enough. |
| “This one stands out.” | Drag right. **70** is worth studying. **80 or more** is a strong reference. |
| “This is the standard.” | Save **95** for a rare benchmark and **99** for your personal best. |
| “This is a dealbreaker.” | Tap thumbs down. It clears any positive score. It doesn’t record a zero. |

A note like “The skin has been smoothed until there’s no texture left” is more useful than “Looks bad.” **Notes are always optional.** You can also leave a note without rating. Tap the heart or thumbs down again to undo it. Your notes and tags stay.

The same gestures work for a song. In this English recording of the demo, we tap the heart, drag to 85, explain why we like the title, then reopen the saved note.

![Rating Cat on a Tin Roof, dragging from 60 to 85, adding a reason and the Story tag, then reopening the saved note.](docs/images/en/better-taste-demo.gif)

## Three tools, three ways to say “I like this”?

You heart a photo, give a song four stars, and bookmark a story. Months later, you ask AI to pull up your favorites. Is four stars a favorite? Did you bookmark that story because it was a great example, or because you hadn’t read it yet?

We built Better Taste as a reusable skill so you can keep the same habits across a photo workspace, a music library, and a news reader. Behind the scenes, each tool can record the same essentials: **who judged what, in which context, and why.**

That gives decisions you made in three different places a chance to work together.

![An example of drawing on three libraries with permission: the light in a photo, an acoustic guitar track, and a shot of sunlight moving on a bicycle seat.](docs/images/en/better-taste-language.jpg)

Imagine a short film called *Summer in the City*. You hear cicadas. For a few seconds, spots of sunlight dance on a bike seat. Then the guitar comes in. The cat never made the cut. The light did.

```text
I’m making a 60-second short called Summer in the City. Only use the inspiration,
music, and video libraries I’ve authorized. Choose an opening from references I rated
80 or higher. Pick three highly rated songs from the last three months and pair each
with a shot I filmed. Link the originals, quote my notes, and explain each pairing.
Tell me if a library is inaccessible. Don’t invent feedback. Propose a plan only;
don’t edit the film yet.
```

## Use it in your project

**Not sure where to start?** Tell your agent what you usually select, revise, or reject.

```text
Use Better Taste to help me decide where feedback would be useful. Each week I pick
three story ideas and review twenty assignments. Which decisions would be worth
saving? How could I use them next time? Use only what I’ve told you. Don’t read
files or change anything yet.
```

You can also point it to the current project, a folder, or work history you’ve authorized it to read.

**Already have a library?** Start by adding feedback. Leave recommendations alone for now.

```text
Add Better Taste to my photo library. Check how accounts, favorites, tags, and storage
work today. Reuse what fits. Preserve my originals and existing records. If old ratings
are ambiguous, ask me before mapping them. Don’t change recommendations yet.
Rate a test image and add a note in the UI. Restart, read them back, then test a failed
save and a retry. Tell me where the data lives, how to read it, and what wasn’t tested.
Which records could help me choose my next cover? Wait for my approval to connect them.
```

**Starting from scratch?** You can build feedback into the first version.

```text
Build a tool that lets me choose between two course covers. Keep both originals,
my pick, and an optional reason. Before generating new covers, let me decide whether
to reference past choices for similar courses. Use Better Taste to save the records
and verify that you can read them back. Don’t turn my choices into team policy.
```

## Why do we care so much about saving it?

![I finally found one I love. Please save it.](docs/images/en/better-taste-quote.jpg)

You’ve probably said this while looking through photos: “Wait. Go back one.”

You might look at hundreds of images in an afternoon and say that just twice.

In the moment, you know exactly why you wanted another look. Six months later, when you find that orange cat in your favorites, will you remember?

Then you see the note you left: “That’s exactly what it felt like to sit under a tree on a hot day when I was a kid.” And it all comes back.

**What we want to save is the reason you said “Wait.”**

If each batch helps a little with the next one, eventually you might feel comfortable saying, “Take the first pass for me. Come get me when you’re unsure.”

We’d like you to be able to switch tools and models years from now and take those hard-won lessons with you.

Next time a photo stops you, leave your future self a line: **“If I took the cat out of this picture, what would I want to keep?”**


**Start with the next image that makes you say, “Wait. Go back one.”**

[MIT License](LICENSE) · [Changelog](CHANGELOG.md) · [Contributing](CONTRIBUTING.md)
