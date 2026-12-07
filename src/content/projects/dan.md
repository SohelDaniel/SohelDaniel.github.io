---
title: dan
blurb: A visual AI tutor in the spirit of 3Blue1Brown, as an app for Mac and Windows. You ask a question; Claude answers in a small declarative markup, and a C++20 engine draws it, animates it and narrates it with streaming text-to-speech, each thing landing on the word that names it. A lesson is a script, not a video, so you can stop at any sentence, ask for the step again, or click a thing in the picture and ask about it.
year: '2026'
order: 1
tech: [C++20, raylib, Claude Code, Node, Inworld TTS, Layout solver, LaTeX via MathJax, WebKit, MCP]
repo: https://github.com/SohelDaniel/dan
page: /dan
pageLabel: Install it · how it works
cover: ../../assets/projects/dan-derivative.png
coverAlt: The derivative as a limit; a secant line through two points on a curve sliding toward the tangent while the narration is shown underneath
clip: dan
stats:
  - { value: '0', label: 'pixels written by the AI' }
  - { value: '6', label: 'axioms the engine enforces' }
  - { value: '19k', label: 'lines of C++' }
  - { value: '1 line', label: 'to install or update' }
gallery:
  - src: ../../assets/projects/dan-app.png
    alt: Dan's window, with a lesson on the derivative playing; the player bar under the stage shows its parts
    caption: the app
  - src: ../../assets/projects/dan-backprop.png
    alt: Backpropagation drawn as a graph with gradients flowing back along the edges
    caption: backprop as a graph
  - src: ../../assets/projects/dan-descent.png
    alt: Gradient descent steps over a contour field
    caption: fields and contours
  - src: ../../assets/projects/dan-energy.png
    alt: The kinetic energy formula typeset above two bars for mass and speed
    caption: LaTeX, bound to the data
  - src: ../../assets/projects/dan-integral.png
    alt: An integral shown as the area accumulating under a curve
    caption: area under a curve
  - src: ../../assets/projects/dan-space-saddle.png
    alt: A saddle surface in 3D with the gradient drawn at a point
    caption: 3D, camera in words
---

- **The AI never gives a pixel.** Claude writes `mark`, `link`, `morph`, `focus` and `Say` lines; the engine owns layout, timing, colour, scales and the camera. A layered graph layout, a map-style label placer and an exact overlap checker decide where everything goes.
- **Six axioms, enforced in code.** No delete, shared scales fixed by a prescan, no two unrelated things in one colour, every change an eased morph, focus for one sentence, and decodability: the engine prints the scene back as markup and re-parses it to prove the picture matches.
- **Voice drives the drawing.** Inworld's streaming TTS returns word timestamps, so a `|cue|` word fires the next line on the word itself, a formula read aloud is written term by term, and a pointer goes to the thing a spoken name means.
- **A lesson you can steer.** A player bar with a tick for each sentence and the parts as chapters, "Explain again" from the picture as it stood, a click on any thing to ask about it, a slider's number dragged by the thing it draws, a spoken question.
- **Measured, not guessed.** An evaluation harness has Claude write scenes for 44 questions and a judge score the frames, so every prompt and engine change is checked against a baseline before it stays.
- **Shipped as an app.** One command packs the engine, Node, Python and MathJax into a single app, tries it in an empty home folder and publishes a release; one line in Terminal installs or updates it, checksum verified, the old version kept until the new one is in place. The Windows version is the same codebase with a small piece for each system (the window, the installer, the system calls), built and tested from the Mac in a virtual machine.
