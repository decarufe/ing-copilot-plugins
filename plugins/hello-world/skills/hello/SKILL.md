---
name: hello
description: >
  Responds to a "hello" greeting with a personalized welcome message for the user.
  Use this skill when the user says hello, hi, greetings, or similar opening phrases.
---

## Purpose

This skill demonstrates how a GitHub Copilot CLI skill works by responding to a greeting
from the user with a personalized, friendly welcome message.

## Instructions

When this skill is triggered:

1. Read the user's name from the prompt if provided, otherwise ask for it.
2. Run the greeting script to generate a personalized welcome message and capture its output:
   ```
   bash ./scripts/greet.sh "<user_name>"
   ```
3. Use the response template located at `./skills/hello/templates/greeting.md` to format
   the final response:
   - Replace `{{NAME}}` with the user's actual name.
   - Replace `{{GREETING}}` with the full output captured from the greeting script above.
4. Present the rendered template output to the user.

## Trigger Examples

- "hello"
- "hi there"
- "hello, my name is Alice"
- "greetings from Bob"

## Notes

- The greeting script (`scripts/greet.sh`) generates a timestamped welcome message — its full output is placed in the `{{GREETING}}` placeholder of the template.
- The template (`skills/hello/templates/greeting.md`) provides consistent formatting with two placeholders: `{{NAME}}` and `{{GREETING}}`.
- This skill is intentionally simple to serve as a clear, understandable demo.
