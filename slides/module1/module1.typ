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

Specifically, we're going to learn about _software design_. Not visual design _per se_, but the way code is grouped together and information is shared.

But first, very briefly, let me introduce myself. [About me]

Then, let's chat about the syllabus

== Syllabus 

Let's look at the syllabus together. It is a contract that defines course expectations, rules, and grades.

So I don't forget, let's make sure to talk about the following:
- Office hours
- Test policy
- Learning outcomes and how they are graded
- Late policy (including universal extension for everyone)
- AI and collaboration policy
- Code reviews

== Universal Late Policy

This is the fastest item to talk about: everyone gets a 2-day extension upon request for any out-of-class assignment.

It does not require a reason. Just request it by leaving a comment on your Canvas submission page. "I am requesting a 48-hour extension".

This extension does not stack with other extensions. I created it because almost everyone with an access center accommodation gets 2 days, so this would reduce the amount of paperwork students need to get, and it would be a form of universal accomodation.

The standard late penalty is 1% of assignment max credit per hour. The universal extension subtracts 48 hours from the hours late amount.

== Learning outcomes

Just to make sure it is clear, please make learning outcomes make sense. This is critical to your grade in the course.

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
- *Closed* to electronic devices of any kind (unless taking at the testing center: then devices needed for accomodation are permitted)

That means: cheat sheets, notes, photocopies or printouts of homework, copies of prior exams, copies of your own exams, the textbook, info dumps from websites, having an LLM personally make you a cheat sheet that you can print off. All of these are allowed 

Smart watches (or even regular watches), AR glasses, phones, calculators, neural implants, or DDR dancepads are not allowed. 

== Test policy (3)

Tests/quizzes are submitted a little strangely.

You will come to the front of class, take a picture of your test page(s), and submit them on Canvas. Then you will give me a copy of your test.

This makes grading much faster. The TA can start grading quizzes right away, and I can automatically build an index of everyone's test (which I need for ABET accreditation) without needing to photocopy them.

You get a copy of your test on canvas to look at in the meantime.

Once you've submitted, you may not have writing implements out. When the phone comes out, the test is over.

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

In reality, all the problems that I will be assigning to you have been solved. In actual software development, it is extremely common to reuse solutions, or to use agentic coding to develop a solution.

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

== Active understanding and AI

AI seems to be good at helping you develop passive understanding. It seems to be bad at developing active understanding (unless you deliberately prompt it for that).

This class is designed so that you do not need to use AI at all. 

The easiest way to ensure you do well on the code reviews and tests is to not use AI and not rely on friends' work. You will automatically have developed active understanding by doing everything yourself.

If you do use AI or with teams, it is your responsibility to determine whether you really understand the code you're submitting. Delete it and see if you can recreate something equivalent to make sure. 

== My intention

I actually would rather you not use AI for coding at all. You will learn more, retain more, and get more out of this class if you limit AI use to quizzing yourself, asking questions, and basic tech support tasks.

The reason it is permitted is mainly because I can't actually stop you from using it, and there's enough gray area in the acceptable way of using it that preventing it would incriminate too many students.

Therefore, I allow it, but require code reviews.

These code reviews will be practically free if you wrote the code yourself.

#focus-slide("Questions?")

== Code reviews

We will have at least one code review.

We will sit down and look over your code together.

I will have questions such as:
- What does this code do (very specifically--like what does this symbol mean, or what will happen to the objects after it's finished)?
- Why did you do it this way?
- Do you need it?

The purpose of these questions is to determine if you have active understanding like we talked about before.

== You can request code reviews

If you're worried about code reviews, feel free to request one that won't affect your grade.

That is, I can test if you have active understanding, and you can use the outcome of the test to shore up any gaps _before_ being code reviewed for a grade. We can do this in office hours. If you can't make office hours, we can schedule time.

There may also be time in class for mock code reviews. Sometimes I reward people for doing a review publicly by letting them retake it if they don't like their grade (i.e., an extra chance).


== The roomba gets stuck under a chair

Why are we doing all this? Because AI still cannot do software engineering past a certain point. It gets 80% of the way there.

If you've ever tried to "vibe code" a project, you probably reached a point where every time the AI fixed something, it broke something else.

Alternatively, you may have known exactly what you wanted, but no amount of prompting would get it to come out.

There is no substitute for understanding. Understanding is developed deliberately and with practice.

#focus-slide("Questions?")

== Why not put everything in a giant bin 

Earlier I pointed out how, when we're not familiar with software design, we often put everything in a giant bin of global variables.

Global variables are not inherently bad, but there are some design-related problems that occur when we over-rely on them.

And just so it's clear, putting all your data in a single object or class is not particularly different than having it all be global. (this is called a #link("https://en.wikipedia.org/wiki/God_object", [_god object_])\; it's considered bad)

Has anyone had a chance to think a little more about why we don't want to cram all the data our app needs in globals/god objects? [class?]

== Why not put everything in a giant bin (2)

The main problem with putting everything in a giant bin is that there's no way to control when, how, and why it changes.

A lot of the difficulty in software development comes about because something _changed_. By which I mean, the value in the variable is *mutated*. (fancy computer science word for "modified").

Let's look at a simple situation in which mutation makes things complicated, and requires some better software design to fix.

== Hitpoints

There is a genre of game (video and tabletop) called an RPG.

RPGs are very character driven. Players control one or more characters in a virtual world. The characters have statistics (stats) which describe their condition and how good they are at different things.

One very common stat is called _hitpoints_ (HP), which represents how much damage (i.e., "hits") a character can take before something bad happens.

Okay, where am I going with this?

== Statuses

There are also these things called _statuses_, which describe the state a character is in.

Usually, if a character loses all their HP, they wind up with a bad status. For example, being knocked out.

So, we want a simple game rule: if a character's HP are reduced to 0 or below, the character's status should be set to "knocked out".

That's an easy rule to understand. But here's where it gets complicated: there are a ton of places that can happen.

== Simple KOing

Let's start with something simple. The player is fighting a bandit or something. Here's what that code might look like:

```ts
while (combatOngoing) {
  if (hit(enemy, player)) {
    let damage = randomDamage(...);
    player.hp -= damage
    if (player.hp <= 0) player.status = 'knocked out';
  }
  ...
}
```

There is a design problem with this code! [Any ideas?]

== Many ways to be KOed

Combat-based RPGs are horribly dangerous. You can:
- Get injured fighting a monster
- Get injured by a trap
- Get injured by falling.
- Get injured by poison.
- ...

Each one of these injuries will subtract hit points from the player.

Any ideas where this becomes a problem?

== KO code

It becomes a problem in that we need to perform the same check in lots of different places.

If we forget a single one, we now have a bug. The player will be invincible to certain types of damage, and depending on our testing coverage, we might not notice.

Imagine the following code, but scattered across dozens of different files...

== KO code (2)
#text(24pt)[
```ts
if (hitByMonster) {
  player.hp -= damage;
  if (player.hp <= 0) player.status = 'knocked out';
}
if (hitByTrap) {
  player.hp -= damage;
  if (player.hp <= 0) player.status = 'knocked out';
}
if (fallingDamage) {
  player.hp -= damage;
  if (player.hp <= 0) player.status = 'knocked out';
}
if (walkedIntoClosedDoorReallyHard) { ... 
```
]

== KO code (3)

Not only is this repetitive, it invites bugs. There are lots of places we can forget to check if the player is KOed.

Any ideas on how to fix this [class?]

== KO code (4)

One option is to only permit changes to hitpoints through a function:

```ts
function changeHitpoints(player, amount) {
  player.hp += amount
  if (player.hp <= 0) player.status = 'knocked out';
}
```

This is a huge improvement. 

Not only is it going to be less code, if people use the function, it guarantees that the rule is followed.

But...what if people don't use the function? Then bugs can creep in!

== Making people use the function

Object-oriented programming introduced a property called *encapsulation*. This is the idea that important, changeable data (like hitpoints) is prevented from being changed except through key functions.

I.e., it's "in a capsule" (encapsulated).

In object-oriented programming, we can actually _force_ people to use the function. We can prevent them from changing hitpoints outside of it, and guarantee the rule is followed (or else it won't compile).

Even though this concept was popularized in OO, it's available in lots of languages, even non OO ones. It's worth knowing about!

== Requirements change

Those game rules like "if someone's HP hits zero they are knocked out" are an example of requirements.

Requirements are just what they sound like: behavior, attributes, or abilities that software is _required_ to have.

In reality, requirements change. 

For example: suppose we want to give characters a new _endurance_ stat. Now, instead of needing to drop to 0, hitpoints have to go to negative the endurance stat. So a character with 10 endurance would need to hit -10 before being knocked out.

== Managing change
If we've been using good software design, this change is pretty easy:

#text(24pt)[
```ts
function changeHitpoints(player, amount) {
  player.hp += amount
  if (player.hp <= -player.endurance)
    player.status = 'knocked out';
}
```
]

Of course, it would still necessitate detailed play-testing to make sure the game wasn't too easy. 

== Managing change (2)

Imagine what a nightmare it would be to change this rule if we _didn't_ have this function! We'd have to find every single place in the code where hitpoints changed!

It's much easier to change now, because the changes are limited. Just update the function with the new behavior.

However, for this to happen, we had to be disciplined. If we had sometimes used the function and sometimes set hitpoints directly, we'd still have a lot of the problem of having to look everywhere to make a change in rules.

== Managing change (3)

If you think back to your earlier experiences designing software, a lot of what made it challenging was likely managing change.

As you added new features, they started to require making changes in too many different places.

Without good encapsulation (and other software design techniques we'll be learning), you'll feel it become gradually harder and harder to change the software.

It gets harder anyway, but good design can mitigate the difficulty increase.

== What even is design?

That brings me to the end of the first class's lecture. That change we made, putting hitpoint modification in a function, was an example of software design. That's what this course is about.

Software design is when we determine attributes of software that aren't strictly its implementation code. For example:
- Where the code is located
- How to name things
- Where a variable is accessible

That kind of thing. It's about making it easier to add features, fix bugs, or figure out whether a requirement is implemented (called _tracing_ it).

#focus-slide("Questions?")

== Getting set up

Now, let's describe the basic software tools we're going to use in class.

Since software tools typically depend on one another, we often describe them as being a *stack*.

First is the language. For this class, we will be using *Typescript*.

Typescript is a popular language. It is a *compiled* language, and the language it compiles to is called *Javascript*.  

Remind me, [what is a compiled language?]

== Compiling to Javascript

A compiled language is in contrast to an interpreted language.

Interpretation means taking the language code and executing it. The program that executes it is called an interpreter.

Javascript is typically either interpreted or just-in-time (JIT) compiled, meaning that it typically runs in an interpreter, and that interpreter can compile chunks of code to faster machine code as needed.

There are two places where Javascript is typically run...

== Running Javascript

The most common place that Javascript is run is in your web browser. Chrome, Firefox, Safari, Edge, etc., all can run Javascript.

When you load a webpage, you can optionally include Javascript code inside of it. The browser can execute that code in its own interpreter or JIT

Until the late 2000s, this was the only way to run Javascript.

However, Javascript was so popular that its supporters developed a way to run it on your desktop outside of a browser, so that you can write other kinds of software in Javascript rather than just webpages. This was the start of the *full-stack* concept.

== Full-stack development

Back to the idea of a software stack, a typical software project is split between two chunks of software:
+ *Frontend*. This is the part of the software that faces the user. If it is a web app, it includes the webpage, along with styling, and the Javascript that runs in the webpage.
+ *Backend*. This is the part of the software that the user does not interact with. It includes the database, servers, and APIs (application programming interfaces).

There may also be additional chunks, such as libraries that don't fit in either place.

== A typical stack

Imagine you want to make a social media app. Here is what a generic tech stack might look like, from high (user facing) to low (infrastructural)
- A set of visual styles (like Tailwind)
- A frontend framework (like React)
- Typescript, or another compilation tool like Babel
- A runtime (like Node or Bun)
- A package manager (like NPM, Yarn, or also Bun)
- A database system (like MySQL or MongoDB)
- A version control system (like Git)
- An operating system (infrastructure)

== A typical stack (2)

The specific placement of these elements could be controversial. For example, all parts of the stack depend on a version control system, but the version control system runs on an OS.

Also, a more scalable app would probably have virtualization/containerization somewhere on the stack, but I was out of room.

However, what matters is that in this course, our stack will be this:
Whatever frontend you want (I'll have suggestions), Typescript, Node, NPM, no database, Git, whatever OS you want

== Why Typescript

Typescript is a weird choice for an object-oriented design course, so I feel like I should justify it.

It was the only language that met a bunch of weird criteria:
- It needed to support OO programming, especially the fundamentals (polymorphism, encapsulation, classes)
- It needed static typing [remind me what this means?]
- This class was meant to be a software engineering class, so it needed to be a practical language you could do full-stack development in.

== Why Typescript (2)

Normally, at many institutions, this class would be taught in either Java or C++.

C++ is useful, and we emphasize C a lot. However, this class has a frontend emphasis, and developing frontends in C++ requires too much expertise.

Java is interesting. It is definitely OO. However, our curriculum has de-emphasized it, so you wouldn't get many chances to use it. Also, I personally don't like it very much.

Typescript ended up fitting the bill perfectly. Easy to learn, useful, supports OO but doesn't overrely on it, so we can compare paradigms.

== How Typescript

To use Typescript, we write Typescript code in a text editor, then compile it with the Typescript compiler.

It will output Javascript code.

Then, we run that Javascript code in an interpreter or browser.

We will start by using an interpreter. Specifically, we will use *node*.

Think of node as a "javascript runner". In the same way that you can run Python with `python filename.py`, you can run Javascript with `node filename.js`.

== The command shell

And we will run it using a command shell. This class is intended to serve the role of a programming tools class as well, so we want to get some experience with command shells.

For our purposes, think of "command shell" as meaning the same thing as "command line" or "terminal" depending on whether you're on a Windows or Unix-flavored operating system.

Command shells provide a way to type commands into your operating system. They used to be the main way people used computers before graphical interfaces became popular.

== The command shell (2)

To use the command shell, you type a command. Commands are (almost) always a word with no spaces, followed by arguments, just like a function call.

The only difference is that command shells usually do not use parentheses for arguments. They use spaces instead.

For example, in Python, if you want to create a directory, you would write: `os.mkdir('my_directory')`

But in a command shell, you would write `mkdir my_directory`

We'll talk more about directories soon!

== The command shell (3)

In Linux, there are lots of shells to choose from. Bash is the most popular. Zsh is also popular.

In MacOS, the command shell is called "terminal". I think it's based on Zsh in current versions of MacOS.


In windows, there are two terminals that are surprisingly different. `cmd` is the legacy terminal, and PowerShell is the newer one.

Most of the commands we use will work on all of these. If there is a discrepancy, I will point it out (remind me if I don't or if your shell doesn't work!)

#focus-slide("Questions?")

== How to use Typescript

Let's get up and running as quickly as possible so you can get your tooling set up.

For editors, if you don't have a preference, I recommend #link("https://code.visualstudio.com/download", [Visual Studio Code]). It is easy to use, fast, and has good plugin support.

Some of you already have setups you like, such as NVim or Emacs. Please feel free to continue using what you're comfortable with.

== AI Suggestions

I strongly recommend turning off "inline suggestions" in the copilot settings, unless you like citing lines as coming from the Copilot LLM constantly.

That code is AI written. If you rely on it it *will* reduce your ability to write code unassisted.

It might seem like a small thing, but "recognizing" code is not the same skill as "writing" code. If you're relying on inline AI suggestions, you're missing an opportunity to develop an important skill.

You might not believe me, so, turn it off now and see what happens. If you're really struggling, that's what's going on.

== AI Suggestions (2)

This is a challenging subject because it is tied up with peoples' sense of belonging and self-worth.

There is nothing to be ashamed of if you are struggling to write code unassisted. If you see someone in your classes who seems really good at it, they have already had several years of experience. It is not a skill anyone is born with.

It's literally a numbers game. The more hours you spend doing it, the better you get. It is like any other skill.

== AI suggestions (3)

Do everything you can to confront the uncomfortable feelings instead of burying them.

The best way to confront the feeling is to try something, anything, and see what it does and why it doesn't work.

AI can serve a constructive purpose here by explaining why your code doesn't do what you expect. Tell it what you think should happen and it will correct the flaw in the reasoning.

If you use AI this way you don't have to cite anything, as long as the code you submit is yours.

== AI suggestions (4)

Okay, any quick questions about AI before we return to setting up your development environment?

Use whichever editor you like, just please, please turn off the automated suggestions for this class. Trust me.

Okay, thank you for indulging me and listening to my TED talk.

Back to setup...

== Back to setup

Once we have an editor (like VS code) installed, we want to install Node, which will run our code.

To install Node, go to its website #link("https://nodejs.org/en/download", "here") and follow the instructions for your operating system. There will be commands for you to copy and run in your own command shell. On Windows, use Powershell for this (but use `cmd` for the other things we will do: Powershell has very different syntax)

Installing Node this way will not only install the `node` program, it will also install a package manager called *npm*.

== Package managers

Package managers are important for modern software development. Most of you have probably used a simple one:
- The AppStore on iOs
- The PlayStore on Android
- The Windows Store on Windows
- Many different ones on Linux: `apt`, `pacman`, `nix`, `yum`

However, programming package managers are a bit different from the simple app-store front ends on the popular OSes.

They are designed to handle some very challenging problems...

== Package managers (2)

Normally, software comes with dependencies.

In theory, you could write a piece of software, like a video game or application, directly for the underlying hardware/firmware without needing any external software libraries. #link("https://www.youtube.com/watch?v=ZFHnbozz7b4", "This youtuber") did it.

However, in practice, that would result in a ridiculous amount of duplicated effort and would prevent programs from communicating with each other in anything other than ad-hoc ways (e.g., without the clipboard, files, etc.).

That means, we almost always write software that uses lower-level libraries...

== Package managers (3)

However, we don't stop there. The lower-level libraries often depend on other, even lower-level-libraries.

For example, you might make a graphical application based on a front-end framework. The front-end framework will then be based on a simpler framework that manages the state of the webpage (called a _virtual DOM_), as well as other modules.

We want a system that makes it easy for us to not only install software libraries, but also all the libraries those libraries depend on.

That's what a development package manager does.

== Npm

The package manager we will be using is called *npm*. You would think that it stands for "node package manager", but it turns out to be #link("https://web.archive.org/web/20240514212833/https://www.npmjs.com/package/npm", [an abbreviation for "npm is not an acronym"]). Who knew?

However, it is effectively the node package manager in all but name. It comes with node, and any time people want to create a package for other people who use node, they create an npm package.

Since it comes with node, if you installed node, you now have npm.

Why are we talking about npm, though?

== Npm (2)

Our programs for class will be npm packages.

This is important for several reasons:
+ In order to depend on an npm package, you need to be making an npm package. Npm will keep track of the packages you depend on and make sure they are compatible.
+ When you make an npm package, the npm system will keep your dependencies up to date for you (which is important).
+ When you make an npm package, you make it easy for other people to install or depend on _your_ package. You don't have to give complicated installation instructions. They just install the package and npm takes care of it.

== Making a package

Therefore, we should make a simple package. Let's make one for our homework!

Let's do it with the command shell in order to gain a little experience with it. I will write instructions for Windows and Unixy systems (including Mac).

First, open your favorite command shell. In windows, you can use command prompt or powershell. In Mac you can use `terminal`. If you're using a Linux or BSD, it definitely has a shell like Bash, Zsh, Fish, etc.#footnote[If you're using something super obscure, it probably won't support node.]

== Quick note about "Unixy"

Unix was a tremendously influential operating system. So influential that every popular operating system is compatible with it in some way.

Linux-kernel based systems have a very high level of Unix influence and compatibility. This includes all your favorite distros.

Mac OS (> version 9) is based indirectly on an operating system called BSD. BSD is similar to Linux. So similar that a lot of software is source-compatible between them.

== Quick note about "Unixy" (2)

Windows is not. It comes from a completely different tradition.

Specifically, it originally was a graphical shell running on top of DOS, which was an early command-line OS targetting consumer grade hardware (as opposed to big mainframes like Unix).

Windows is the only system from this tradition that is still widely used (the only other one I can think of at all is #link("https://freedos.org/", [FreeDOS])).

Therefore, I will use the term "unixy" to refer to the myriad systems that all derive from Unix and support a common set of commands, and "windows" for...well...Windows.

== Directories

An npm package lives in a *directory*, also called a *folder*.

A *directory* is a collection of files, and acts as a way to group related files together. For example, your favorite video game probably has all the files (textures, sounds, music, program data, etc.) together in a directory.

Directories and files can be nested inside of other directories. The directory that contains the file/directory is called the *parent*.

If you keep following the parent of a file, and the parent of the parent, and so on, you will either reach the *root directory* (unixy) or a *drive letter* (windows).

== Directories (2)

By default, most command shells will open to your _home_ directory. That's a directory associated with the current user.

On my Windows computer, this directory is named `C:\users\grant`. `C` is the drive letter, which is the base directory for anything in the main storage drive of my computer (which is named `C` by default on Windows systems).  On Linux, this directory is often `/home/grant`. Mac: `/Users/grant`. The home directory for the current user in Unix is abbreviated `~`

In Windows `\` separates parent from child in directories. In Unixy systems it's `/` with  `/` by itself being the root directory (the ancestor directory of all the other ones on Unix systems).

#focus-slide([Questions?\ (esp. about directories)])

== Making a package

Back to making an npm package, they live in a directory. We can make one inside your home directory like this:

```Bash
mkdir oodesign
```

This works in both Windows (powershell or not) and Unixy systems.

`mkdir` stands for make directory. It should only fail if there is already a directory named `oodesign` or if you're trying to create a directory somewhere you don't have permissions to (somewhere other than your home directory).

== Making a package (2)

Once you've created the directory, we want to *change directory*.

In any modern command shell, there is a "current directory", which is usually called the *working directory*.

If you refer to a file name, like if you want to home "my_notes.txt", by default, the shell will look in the working directory.

To avoid having to write a bunch of directory separators every time we want to refer to a file, we can change the working directory with this command:

```Bash
cd oodesign
```

== Making a package (3)

You should see something like `C:\Users\you\oodesign\` on windows or `~/oodesign/` otherwise at the beginning of the line in your shell.

Now you are _in_ the `oodesign` directory. Let's make another:

```Bash
mkdir projects
```

To see what files or directories are in the current directory, you can write `ls` on Unixy systems or Powershell, or `dir` in Powershell or cmd.

You should see one: the new projects directory you just created.

As before, let's go _into_ that directory: `cd projects`.

== Making a package (4)

By the way, if you want to go _out_ of a directory, you can write `cd ..`

The `..` just means "the parent of this directory". 

You can go up two levels with `cd ../..` \ (i.e., "the parent of the parent")

But right now, we want to be in `oodesign/projects` directory. Let's create a new npm package...

== Making a package (5)

In your shell:

```Bash
npm init
```

Here, `npm` is the program we want to run, and `init` is the argument we are passing to the program. In this case it stands for "initialize".

If this didn't work, you either accidentally skipped the step where we installed node, or you didn't complete the installation (you may need to close the command window and re-open it).

If you're inside of a VS code shell, you need to close all instances of VS code and re-open them before it picks up newly installed apps

== Making a package (6)

When you write `npm init`, it will ask you a bunch of questions. For the most part, the default is fine for now. We can change them all later. However, there are a couple we do not want to accept the default for:

#text(20pt)[
```
package name: (projects)     (hit enter, the default is fine)
version: (1.0.0)             (same here)
description:                 (ditto)
entry point: (index.js)      (ditto)
test command:                (ditto)
git repository:              (ditto)
keywords:                    (ditto)
author:                      (ditto)
license: (ISC) UNLICENSED    (I changed this one, we'll learn why in CS320)
type: (commonjs) module      (I changed this one too, we'll learn why later)
```
]


== Making a node program

You now have an npm package! It doesn't do anything yet. Let's make a program. Javascript programs are simple text files that end in a `.js` extension, just like how Python files in in `.py` and C files `.c`.

On Unixy systems, you can make an empty file with the `touch` command. On windows, we write `echo "" > file`. #footnote[the actual purpose of `touch` is to change the timestamp of a file, to the present date/time by default. By default, it creates a file if it doesn't exist, making it a handy way to do that.] We typically name the "main" file in Javascript `index.js` for historical reasons, so:

```sh
touch index.js         (<- this one on unixy systems)
echo "" > index.js     (<- this one on Windows)
```

== Making a node program (2)

List the current directory with `ls` or `dir` as appropriate to your system.

You should see the file `index.js` in your directory.

Open that file in your text editor. If you're using VS code, you can write `code index.js` to open the one file, or `code .` to open the current directory if there are many files you want to edit (the `.` means "the current directory").

Then, write this code in the file and save it:
```js
console.log("Hello, World!");
```

== Running the node program

That was the classic "hello world" program in Javascript.

Remember that it was designed for web browsers. Web browsers have a little console you can access for debugging. The creators of `node` decided to have logging to that console be how you write to standard output.

To run it, do this:
```sh
node index.js
```

You should see "Hello, World!" printed to your console, exactly like what happened in Python or C when you write this program. If something else happened, let me know so we can figure it out!

== Adding a Typescript dependency

But wait, we plan to write our code in Typescript, not Javascript! When do we install Typescript?

Right now:

```Bash
npm install --save-dev typescript
```

`npm install X` will install X as a development dependency of your current package. Therefore, anyone installing your program's package will also install Typescript.#footnote[(if you write `npm install -g typescript`, it will install typescript globally for the whole system: this is convenient for quickly testing things out, but it means people who install your package will then need to separately install typescript.]

== Making our program be in Typescript

Now, let's use Typescript. We'll talk soon about why Typescript is useful, and why we won't be using raw Javascript.

To use Typescript, we need to create a file called `tsconfig.json`.#footnote[(JSON stands for "Javascript Object Notation". It's a way of writing objects in Javascript, and it is widely used as a configuration file language. You will learn it naturally throughout this class.)] This file will tell the Typescript compiler certain settings about how to compile the code we write.

Run this command:
```sh
npx tsc --init
```

== Making our program be in Typescript (2)

That `npx` command means executes programs installed for an `npm` package. 

If you installed `tsc` globally, you could just write `tsc --init`. But please also install it locally so you can follow along.

`tsc` is the Typescript compiler. It's like `gcc`, but for Typescript.

The `--init` argument is special: it means "initialize this directory as a Typescript project". The result of this command is the `tsconfig.json` file with default options.

Unfortunately, we need to change a couple of the options...

== Making our program be in Typescript (3)

Search for a line that starts with `"module"`:
```json
"module": "commonjs",
```

If it's not already like this, replace it with:
```json
"module": "esnext",
```

This is related to that "module" thing we typed into `npm init` earlier.

We'll talk about it (much) later when we get to web programming. Basically, we changed how the Typescript compiler outputs "import' statements in Javascript. It will output statements that are compatible with current browsers now.


== Making our program be in Typescript (4)

Now, let's rename our hello world program. Instead of `index.js`, we want it to be `index.ts`. `.ts` is the extension for Typescript source files.

Execute one of these commands:
```sh
rename index.js index.ts        <- in Windows CMD
mv index.js index.ts            <- in Unixy environments/PS
``` 

`mv` stands for "move". The move command in Unix is how you rename something. You could also use it to move a file to a different directory: `mv dir1/file1 dir2/file2`

After the renaming, a `dir/ls` should show you `index.ts`.

== Compiling the program

Now run this:
```sh
npx tsc
```

This will invoke the Typescript compiler on all the `.ts` files in the current project (by default, everything in the same directory as `tsconfig.json` or a sub-directory).

This will convert your `index.ts` into `index.js`, and also possibly generate a bunch of debugging files like `index.d.ts` and `index.d.ts.map` depending on `tsconfig` settings.

== Notice that you didn't change any code

Notice: we renamed the file from `index.js` to `index.ts`.

Normally, this would be a big no-no. Renaming a file does not magically convert the contents of the file. If you renamed `mydocument.docx` to `mysong.mp3`, it would just be an invalid MP3 file.

However, in this case, it happens to work because most Javascript files are automatically valid Typescript files.

Not all, but most. And our simple program was. This is by design. Typescript is supposed to add new features in Javascript in a way that enables you to switch over to it gradually.

== Running the typescript program
We run the program the same way we did before:

```sh
node index.js
```

Hopefully you still see "Hello, World!" in the console.

#focus-slide("Questions?")

== This module

In this module, we learned a lot:
- What software design is
- Why it might be worth learning
- Some essential tools: Node, npm, and our editor
- Creating an npm project in Javascript and Typescript
- Compiling and running it

Next time, we're going to learn the basics of Typescript so we can start to write basic programs. Software design isn't helpful unless we can also understand the code we're designing, so feel free to ask questions freely!

#focus-slide("Questions?")





