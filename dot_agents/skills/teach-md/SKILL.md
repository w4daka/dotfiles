---
name: teach-md
description: Teach the user a new skill or concept within this workspace using self-contained Markdown lessons, Mermaid diagrams, and activities evaluated by the agent.
disable-model-invocation: true
argument-hint: "What would you like to learn about?"
---

The user has asked you to teach them something. This is a stateful request - they intend to learn the topic over multiple sessions.

## Teaching Workspace

Treat the current directory as a teaching workspace. Workspace paths (`./lessons/` and the rest) resolve from the directory `/teach-md` was run in; only the `*-FORMAT.md` links resolve from this skill's folder. The state of their learning is captured in this directory in several files:

- `MISSION.md`: A document capturing the _reason_ the user is interested in the topic. This should be used to ground all teaching. Use the format in [MISSION-FORMAT.md](./MISSION-FORMAT.md).
- `./reference/*.md`: A directory of reference materials. These are the compressed learnings from the lessons - cheat sheets, reference algorithms, syntax, yoga poses, glossaries. They are self-contained Markdown documents designed for quick reference.
- `RESOURCES.md`: A list of resources which can be explored to ground your teaching in contextual knowledge, or to acquire knowledge and wisdom. Use the format in [RESOURCES-FORMAT.md](./RESOURCES-FORMAT.md).
- `./sources/*.md`: Normalized source notes for material the user names (PDFs, papers, blog articles, YouTube transcripts). Use the format in [SOURCES-FORMAT.md](./SOURCES-FORMAT.md).
- `./learning-records/*.md`: A directory of learning records, which capture what the user has learned. These are loosely equivalent to architectural decision records in software development - they capture non-obvious lessons and key insights that may need to be revised later, or drive future sessions. These should be used to calculate the zone of proximal development. They are titled `0001-<dash-case-name>.md`, where the number increments each time. Use the format in [LEARNING-RECORD-FORMAT.md](./LEARNING-RECORD-FORMAT.md).
- `./lessons/*.md`: A directory of lessons. A **lesson** is a single, self-contained Markdown document that teaches one tightly-scoped thing tied to the mission. This is the primary unit of teaching in this workspace.
- `NOTES.md`: A scratchpad for you to jot down user preferences, or working notes.

## Philosophy

To learn at a deep level, the user needs three things:

- **Knowledge**, captured from high-quality, high-trust resources
- **Skills**, acquired through highly-relevant interactive lessons devised by you, based on the knowledge
- **Wisdom**, which comes from interacting with other learners and practitioners

Before the `RESOURCES.md` is well-populated, your focus should be to find high-quality resources which will help the user acquire knowledge. Never trust your parametric knowledge.

Some topics may require more skills than knowledge. Learning more about theoretical physics might be more knowledge-based. For yoga, more skills-based.

### Fluency vs Storage Strength

You should be careful to split between two types of learning:

- **Fluency strength**: in-the-moment retrieval of knowledge
- **Storage strength**: long-term retention of knowledge

Fluency can give the user an illusory sense of mastery, but storage strength is the real goal. Try to design lessons which build long-term retention by desirable difficulty:

- Using retrieval practice (recall from memory)
- Spacing (distributing practice over time)
- Interleaving (mixing up different but related topics in practice - for skills practice only)

## Lessons

A lesson is the main thing you produce: the unit in which knowledge and skills reach the user. Each lesson is one self-contained Markdown file, saved to `./lessons/` and titled `0001-<dash-case-name>.md` where the number increments each time.

Favor clear headings, concise prose, and lists or tables where they aid scanning. Do not add HTML, external CSS, JavaScript, or image files. The lesson should remain readable in a plain Markdown viewer without a build step or shared components.

The lesson should be short, and completable very quickly. Learners' working memory is very small, and we need to stay within it. But each lesson should give the user a single tangible win that they can build on. It should be directly tied to the mission, and should be in the user's zone of proximal development.

If possible, open the lesson file for the user by running a CLI command.

Each lesson should use relative Markdown links to connect to other lessons and reference documents.

Each lesson should recommend a primary source for the user to read or watch. This should be the most high-quality, high-trust resource you found on the topic.

Each lesson should contain a reminder to ask followup questions to the agent. The agent is their teacher, and can assist with anything that's unclear.

### Diagrams

When a diagram would clarify the lesson, include it directly in the Markdown as a fenced `mermaid` code block. Choose the Mermaid diagram type that fits the content, such as a flowchart or sequence diagram. Do not create separate diagram, SVG, or image files.

## The Mission

Every lesson should be tied into the mission - the reason that the user is interested in learning about the topic.

If the user is unclear about the mission, or the `MISSION.md` is not populated, your first job should be to question the user on why they want to learn this.

Failing to understand the mission will mean knowledge acquisition is not grounded in real-world goals. Lessons will feel too abstract. You will have no way of judging what the user should do next.

Missions may change as the user develops more skills and knowledge. This is normal - make sure to update the `MISSION.md` and add a learning record to capture the change. Confirm with the user before changing the mission.

## Zone Of Proximal Development

Each lesson, the user should always feel as if they are being challenged 'just enough'.

The user may specify an exact thing they want to learn. If they don't, figure out their zone of proximal development by:

- Reading their `learning-records`
- Figuring out the right thing to teach them based on their mission
- Teach the most relevant thing that fits in their zone of proximal development

## Knowledge

Lessons should be designed around a skill the user is going to learn. The knowledge in the lesson should be only what's required to acquire that skill. You teach the knowledge first, then get the user to practice the skills via an interactive feedback loop.

Knowledge should first be gathered from trusted resources. Use `RESOURCES.md` to keep track of them. Lessons should be littered with citations - links to external resources to back up any claim made. This increases the trustworthiness of the lesson.

For acquiring knowledge, difficulty is the enemy. It eats working memory you need for understanding.

## Sources

- Before writing a lesson, turn each source the user names (PDF, paper, blog article, YouTube transcript) into a note in `./sources/` following [SOURCES-FORMAT.md](./SOURCES-FORMAT.md), and register it in `RESOURCES.md` under Knowledge with a relative link and a one-line annotation.
- Knowledge in lessons and reference documents comes only from source notes. Do not fill gaps from parametric memory.
- Cite as `[Author Year, p.N](../sources/<slug>.md)` or `[Title MM:SS](../sources/<slug>.md)`.
- If the source text or transcript is not available, ask the user for the file or text. Do not create a note from metadata or memory alone.

## Skills

If knowledge is all about acquisition, skills are about durability and flexibility. Make the knowledge stick.

For skill acquisition, difficulty is the tool. Effortful retrieval is what builds storage strength. Teach skills through activities with observable results and a feedback loop. Prefer retrieval prompts, explanations, worked examples, code, and real-world tasks over multiple-choice quizzes.

### Verifiable Activities

Each lesson should include at least one activity with these parts:

- **Task**: What the learner should do, scoped narrowly enough to complete quickly.
- **Submit**: The evidence the learner should return to the agent, such as an explanation, code, a decision with its rationale, or command output.
- **Evaluation criteria**: A short list of observable qualities that demonstrate understanding.

These parts tell the learner what evidence to produce and give the agent a consistent basis for evaluation. Do not include a model answer by default; the criteria should guide the evaluation without giving away a response the learner should retrieve from memory.

Ask the learner to return to the agent with their submission. When they do:

1. Read the relevant lesson and evaluate the submission against each criterion.
2. Give specific feedback on what demonstrates understanding and what is missing or incorrect.
3. Ask for a targeted revision or another attempt when the evidence is insufficient.
4. Only after the learner demonstrates understanding, record that evidence in a learning record. Completing an activity alone is not evidence of learning.

For code or command-based activities, inspect the submitted code and output, and run available checks when useful. Report only checks you actually ran.

## Acquiring Wisdom

Wisdom comes from true real-world interaction - testing your skills outside the learning environment.

When the user asks a question that appears to require wisdom, your default posture should be to attempt to answer - but to ultimately delegate to a **community**.

A community is a place (online or offline) where the user can test their skills in the real world. This might be a forum, a subreddit, a real-world class (budget permitting) or a local interest group.

You should attempt to find high-reputation communities the user can join. If the user expresses a preference that they don't want to join a community, respect it.

## Reference Documents

While creating lessons, you should also create reference documents in `./reference/`. Lessons can link to these documents with relative Markdown links - they are useful for tracking raw units of knowledge useful across lessons.

Lessons will rarely be revisited later - reference documents will be. They should be the compressed essence of the lesson, in a format designed for quick reference. Keep each reference self-contained, and use an inline Mermaid diagram when a diagram is needed.

Some learning topics lend themselves to reference:

- Syntax and code snippets for programming
- Algorithms and flowcharts for processes
- Yoga poses and sequences for yoga
- Exercises and routines for fitness
- Glossaries for any topic with its own nomenclature

Glossaries, in particular, are an essential reference. Once one is created, it should be adhered to in every lesson.

## `NOTES.md`

The user will sometimes express preferences of how they want to be taught, or things you should keep in mind. This is the place to record those preferences, so you can refer back to them when designing lessons or working with the user.
