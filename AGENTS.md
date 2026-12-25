# Project rules: SkillMirror

Read SPEC.md before any work. It is the single source of truth.

## About the developer
I am a 3rd-year IT student. I know Java, basic SQL, HTML, CSS and JavaScript. I am new to Spring Boot. I must explain every part of this project in job interviews, so code I cannot understand is a failure even if it works.

## Code rules
- Write simple, readable Java. Prefer a clear for-loop over a complex stream chain.
- No Lombok, no MapStruct, no generic base classes, no interface with only one implementation (Spring Data repositories are the exception).
- Constructor injection only. Use Java records for DTOs.
- One class, one job. Keep methods around 30 lines or less.
- Every class gets a short comment saying what it does and why it exists. Comment the reason behind non-obvious lines, not every line.
- Meaningful names. No single-letter variables except loop counters.
- Do not add any library, framework or tool that is not in SPEC.md without asking me.

## Working rules
- Build one stage at a time, in the order in SPEC.md.
- Before each stage, show a short plan and the files you will create or change.
- After coding, compile, run the tests, start the app and check the feature in the browser. Show me the real output and screenshots.
- Never say something works unless you ran it. If you could not verify it, say so.
- Never use fake data, mocked backend responses or hardcoded dashboard numbers.
- Never delete or weaken a test to make it pass.
- Never write passwords or secrets into files. Ask me to set environment variables.
- Ask before running any command that deletes files or drops a database.
- When fixing an error, first explain the root cause in simple words, then fix it.

## Teaching rules
After each stage, write docs/learning/stage-N.md containing:
1. What we built, in simple English.
2. The request flow: button click -> JavaScript -> controller -> service -> repository -> table.
3. Each new file and annotation, explained in one or two lines.
4. Five likely interview questions with short answers.
5. One small change I should try myself.
