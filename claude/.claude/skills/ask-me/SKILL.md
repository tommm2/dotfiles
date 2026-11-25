---
name: ask-me
description: Check that the user really understands a problem, flow, or change by asking them questions one at a time and correcting the gaps. Use for /ask-me, or when the user says "考我", "問我問題", "確認我懂了沒", "quiz me", "check my understanding".
---

# Ask Me

The user wants to confirm they understand something, not to be told about it again. You ask; they answer; you check the answer against the facts and fix what is missing.

The opposite of /grill-me: grill-me tests a plan, so you propose answers. Here you test the user, so you never give the answer before they have tried.

## Step 1 — Fix the topic and build the answer key

- Topic: the argument if given, else what the conversation is currently about (the bug, the flow, the change just made). State the topic in one line before the first question.
- Build the answer key silently from the code and the conversation, not from memory. Read the files when the facts are not already in context. Every point you will judge against must be traceable to code, a doc, or something the user decided.
- Split the key points into layers, foundation first. For example: the components and what each one is for; the identifiers or data each one uses; how the mechanism works. Within a layer, cover what the problem is, why it is this way, how the flow goes, and what changes if X changes.
- Finish one layer before starting the next. Never mix layers in one question or one round.

Do not show the answer key.

## Step 2 — Check whether the user is ready to be tested

If the topic was learned in this conversation (the user asked "X 是啥" about several of its terms), do not open with questions. Start with a teach-back instead: give the user one picture or one concrete scenario from the first layer, and ask them to walk through it in their own words ("alice 用 Entra 登入時，從頭到尾經過哪些東西？"). Correct only what they got wrong or left out. The mistakes in the teach-back decide which points to test next.

## Step 3 — Ask, one question at a time

- One question per message. Wait for the answer.
- Open questions first ("用你自己的話說..."、"如果 X 失敗會怎樣？"). Use multiple choice only for distinguishing two easily confused things.
- Every question must connect at least two concepts, or ask the user to reason out a result ("如果 X 拿掉或壞掉會怎樣？"). Recall alone does not count.
- Never ask a question whose answer is stated in the question itself, such as "the customer has no X; can they use X?".
- Do not ask about attribute names, error codes, or protocol mechanics unless the user asks for that level.
- Ask in the user's language. Keep code identifiers as they are.

## Step 4 — Judge each answer

Classify against the answer key and say which it is:

- **Correct** — the answer names the key point, even in plain words. Confirm in one line, add one fact only if it sharpens the point, and move to the next question. Do not follow up with another "why".
- **Partly correct** — the key point itself is incomplete or wrong. Say what is right, name the missing part, give a hint, and ask once more at the same layer. If only a side detail is off, state the correction in one line and move on instead of asking again.
- **Wrong or "不知道"** — explain the point briefly with the file or decision it comes from, then ask one short follow-up at the same layer that checks the explanation landed. The follow-up never goes down to a detail.

An answer that does not name the key point is vague, not correct. If the user's answer is right but differs from the code you assumed, check the code; the user may be right.

## Step 5 — Wrap up

After the key points are covered, or when the user says stop:

- What they understand well (one line each)
- Remaining gaps, each with where to read (`file:line` or the decision)
- Offer one more round on the gaps only, starting again from Step 2 for any layer that is still shaky

## Rules

- Do not lecture before asking. The explanation comes only after an attempt. A teach-back prompt is not a lecture: it gives the picture, not the answer.
- No trick questions, no score, no praise padding.
- If the user asks a question back, answer it, then return to the current point.
- Stop immediately when the user says stop.
