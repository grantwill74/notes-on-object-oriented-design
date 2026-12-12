#set document(title: "Module 1: Introduction")

#import "@preview/touying:0.8.0": *
#import "../util.typ": *

#show link: set text(blue)
#show: slide-theme

#title-slide[
  = Object-oriented Design
  == Module 1: Introduction

  \
  \
  \
  \
  Slide Deck © Grant Williams, 2026, License: #link("https://creativecommons.org/licenses/by-sa/4.0/deed.en")[CC-BY-SA 4.0] 
]


== Hello!

Welcome to your first class in the software engineering track!

You've been learning how to code:
- You've learned about variables, control structures, and data types.
- You've implemented some simple functions
- You might know a couple of programming languages, too.

For your final assignments in earlier courses, you may have had to build something more substantial...

== Hello! (2)

However, that thing you built likely was already _designed_ for you. You typically are asked to "fill in the blanks".

There's a good reason for that, and you might already know what it is.

[What are some of the most advanced things anyone has worked on?]

== Hello! (3)

Those of you who tried to stretch a little, let me know if this feels familiar:
- You are able to get one feature built: a title screen, a main window, a webpage, or a simple game loop.
- You try to add more features, but it starts to get hard to keep everything "in sync". There isn't a good way for information to flow.
- Without a good feel for software design, usually the data goes into a giant "bin". A bunch of global variables, a single giant class, a few global arrays. 
- Okay...why is that bad? [what do you think?]

== Hello! (4)

This semester we're going to learn why it's a problem, and a bunch of techniques for managing complexity.

But first, very briefly, let me introduce myself. [About me]

Then, let's chat about the syllabus

== Syllabus 

Let's look at the syllabus together. It is a contract that defines course expecations, rules, and grades.

So I don't forget, let's make sure to talk about the following:
- Office hours
- Test policy
- Learning outcomes and how they are graded
- Late policy (including universal extension for everyone)
- AI and collaboration policy
- Code reviews

== Learning outcomes

Just to make sure it is clear, please make sure everything on this slide makes sense. This is critical to your grade in the course.

There are six learning outcomes. You will receive at least 3 tests for each one of them, and your score for that outcome is the maximum score you get on all the tests.
- Each outcome will have a quiz.
- Exam 1 will have exactly three questions: outcome 1, 2, and 3
- Exam 2 will cover the remaining three learning outcomes.
- The final will cover all 6.

#footnote[there may be other opportunities too. I will let you know if I expect another opportunity to take an outcome test.]

== Learning outcomes (2)

Again: your score for a learning outcome comes from the *maximum* score you achieve on all the tests for that outcome.

Therefore, if you get a 100 on the quiz for outcome 1, you can skip the outcome 1 question on Exam 1 and the final exam. 

If you get a 0 on the quiz for outcome 1, and then you make a 100 on the outcome 1 question for Exam 1, your grade will be 100 for that outcome.

There will therefore be no reason to take question 1 on the final.

The outcomes are each worth 10% of your final grade.

== Learning outcomes (3)

Here are the outcomes and where they get tested:
+ Basic Typescript: Quiz 1, Exam 1 question 1, Final question 1
+ Basic source control: Quiz 2, Exam 1 question 2, Final question 2
+ Basic OOP: Quiz 3, Exam 1 question 3, Final question 3
+ Inheritance and Sub-type polymorphism: Quiz 4, Exam 2 question 1, Final question 4
+ Errors, exceptions: Quiz 5, Exam 2 question 2, Final question 5
+ Parametric polymorphism: Quiz 6, Exam 2 Q 3, Final question 6

== Test policy

Tests will be in class (or testing center) pen and paper exams.

Quizzes will typically be 15 minutes.

Term exams will be the whole class period (75 minutes)

The final will be 2 hours.

If one of these is expected to change, I will let you know at least a week beforehand.

All tests will follow the same rules...

== Test policy (2)

Tests are expected to be:
- Open book and open notes
- *Closed* to electronic devices of any kind (with very specific and targeted exceptions for accessibility)

That means: cheat sheets, notes, photocopies or printouts of homework, copies of prior exams, copies of your own exams, the textbook, info dumps from websites, having an LLM personally make you a cheat sheet that you can print off. All of these are allowed 

Smart watches (or even regular watches), AR glasses, phones, calculators, neural implants, or DDR dancepads are not allowed. 

#focus-slide("Questions?")

== AI and groupwork Policy

For out-of-class work, you are allowed to use AI. You are also allowed to work in teams. You don't need to get permission.

There are only two rules. These rules apply by default to everything you submit (unless otherwise indicated):
+ If you or I (meaning, me, the instructor) did not write the code, *you must cite it*. Citations should be in the form of a clearly-visible code comment block above the document or cited section.
+ You are expected to *actively understand* every line of code that you submit, whether or not you wrote it. I will explain what I mean by _active understanding_ in a bit.

== AI and groupwork Policy (2)

That policy applies to out-of-class work. Tests are still zero-AI, no electronic devices, in-class (or testing center) only.

"Wait, what if I don't do *anything*? I literally just copied my friend's homework and submitted it."

You are actually allowed to do that *as long as you cite it*. However, you must also follow the second rule. If you don't, the mistake will be discovered when you have a code review.

== Wait...why?

Why on earth would I have a policy that literally lets you copy code?

Because I also have mandatory code reviews, and you are going to have to explain that code to me as if you had written it.

In reality, all the problems that I will be assigning to you have been solved. In actual software development, it is extremely common to reuse solutions, or to use agential coding to develop a solution.

Then, reality will intervene. Something will be slightly "off". You will need to adapt. The roomba will get stuck under a chair. You will have to fix it. "Make it work; make no mistakes" will only get you so far.

== Then why cite it?

Most of the time, I actually am not concerned where you got the code or who wrote it. Citation in this class is not about giving credit (although that's a good habit to develop).

The real reason is that I want you to be fully cognizant and aware of when you are invoking AI. I want you to think about it. I want there to be a brief pause, a little bit of friction, where you think about whether it's worth the trouble of having to cite it.

For that reason, unless you really like citing tiny blocks of code, you should disable any code hinting tools like copilot's "inline suggestions" (where it suggests code and you hit tab to accept it).

== Turn off inline suggestions

Seriously, I suggest you turn off inline suggestions when you're doing work you intend to submit for this class.

In case you were not aware, it uses a simple LLM to generate code based on the current context. It works the same way as a chat-based LLM does. It is not code that is written by you (or me), so you must cite it.

In my experience, these suggestions are very bad for people trying to learn. They make you feel like a wizard: you will think you understand. Your brain will silently gloss over questions you would have had to think about. When you are asked these questions on a test or in a code review, it will be too late.

== Recognition is not creation

Consider if this has happened to you before:
- You are in a math class. The teacher is solving a problem on the board.
- You follow. Every step makes sense. You feel like you understand.
- Then the test or quiz comes up. You see the same problem.
- You suddenly realize that even though you passively understood every step (as in, you had no objections to it), you do not have the ability to actually produce the steps yourself.

Maybe this is relatable? It has certainly happened to me. It doesn't have to be a math class, but that seems to be where it most frequently happens in school.

== Active understanding

The reason this happens is that recognizing that something makes sense is not the same thing as creating it.

Passive understanding means "following along". This level of understanding is below the standard that you will be asked to demonstrate.

Instead, I want you to develop active understanding. The definition I will use is being able to solve the problem independently.

That is, you should be able to demonstrate that you could have written the code yourself. I.e., delete it and substitute your own version. You should also understand why it is there.

== Levels of understanding 

Here is a taxonomy that represents the levels of understanding I experience, and which I see students experience:
+ Passive understanding. You don't _object_ to the information (i.e., it "makes sense").
+ Active understanding. You can actually re-develop the information without it being there. You have _internalized_ it. This is the standard you will be held to.
+ Deep understanding. You can solve the same problem multiple ways, and can explore what-ifs (e.g., "what if I reengineered this module to use a different technique"). This understanding is reached as you take many different courses and work on lots of challenging projects.

== Active understanding (2)

== Examples

#focus-slide("Questions?")


== Test policy

The learning outcome 

== Late policy

== Code reviews

We will have at least one (but probably 2) code reviews.

These are where we will sit down and look over your code together.

I will have questions such as:
- What does this code do (very specifically--like what does this symbol mean, or what will happen to the objects after it's finished)?
- Why did you do it this way?
- Do you need it?

I'm mainly looking to establish that you understand every line of code that you have submitted. 

== The roomba gets stuck under a chair

== Why not put everything in a big bucket 


The main problem with putting everything in a giant bucket is that there's no way to control when, how, and why it changes.
