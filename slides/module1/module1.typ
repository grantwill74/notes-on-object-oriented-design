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

Let's look at the syllabus together.

So I don't forget, let's make sure to talk about the following:
- Office hours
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

== Learning outcomes (2)

Again: your score for a learning outcome comes from the *maximum* score you achieve on all the tests for that outcome.

Therefore, if you get a 100 on the quiz for outcome 1, you can skip the outcome 1 question on Exam 1 and the final exam. 

If you get a 0 on the quiz for outcome 1, and then you make a 100 on the outcome 1 question for Exam 1, your grade will be 100 for that outcome.

The outcomes are each worth 10% of your final grade.

== Learning outcomes (3)

Here are the outcomes and where they get tested:
+ Basic Typescript: Quiz 1, Exam 1 question 1, Final question 1
+ Basic source control: Quiz 2, Exam 1 question 2, Final question 2
+ Basic OOP: Quiz 3, Exam 1 question 3, Final question 3
+ Inheritance and Sub-type polymorphism: Quiz 4, Exam 2 question 1, Final question 4
+ Errors, exceptions: Quiz 5, Exam 2 question 2, Final question 5
+ Parametric polymorphism: Quiz 6, Exam 2 Q 3, Final question 6

== AI and groupwork Policy

== The roomba gets stuck under a chair

== Code reviews

We will have at least one (but probably 2) code reviews.

These are where we will sit down and look over your code together.

I will have questions such as:
- What does this code do (very specifically--like what does this symbol mean, or what will happen to the objects after it's finished)?
- Why did you do it this way?
- Do you need it?

I'm mainly looking to establish that you understand every line of code that you have submitted. 

== Why not put everything in a big bucket 


The main problem with putting everything in a giant bucket is that there's no way to control when, how, and why it changes.
