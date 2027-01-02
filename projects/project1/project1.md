## Project 1: let's make a game!

One of the best ways to learn software design is to make a video game. Video games are complex projects that will test every aspect of your software engineering skills. 

The genre of game will be a text-based RPG in the vein of [Zork](https://en.wikipedia.org/wiki/Zork).

If you have never made a game before, or are not interested in games, don't worry! The reason we are making a game is specifically because they are challenging to code, and the skills you develop (state management, error handling, algorithms, data structure design, etc.) will be valuable for any software you want to work on.

Our game will be simple. You will not need to be a gamer to understand what to do.


### Before starting

Create a new directory for your project. Inside the directory, run the following:

* `npm init`
    * This creates `package.json`
    * You can leave the repository blank for now. In the next project, we will use a Git repository, but for now, it's not needed.
    * Remember to choose "module" as your module type, not "commonjs". This will be important later.
    * Remember the license can be `UNLICENSED` if you want to be sure to retain copyright ownership of your game.
* `npx tsc --init`
    * This creates `tsconfig.json`
    * remember to change "module" from "commonjs" to "esnext" if it isn't set that way already.
* `npm install readline-sync`
    * This installs a package we will use to read user input.
    * The built-in ways of reading user input in Node require using feautures of Javascript/Typescript that we won't be learning for a while (async/await).
* `npm install --save-dev @types/readline-sync`
    * This installs the type declarations for that package, so that the typescript compiler knows what the functions are supposed to take and return.

To test that you did everything correctly, create a file `index.ts` and make it a basic hello world file, but with a little extra:
```ts
import readline from "readline-sync";
console.log('hello, world!');
console.log('what is your name?');
const name = readline.question("Enter name:");
console.log(`Hello, ${name}!`);
```

This bit of code explains how to use that `readline-sync` package we installed. We `import` an object from `"readline-sync"`, and we name it `readline`. We can write `readline.question` to ask the user to imput something, and it will return the string they entered.

Run `npx tsc` to compile `index.ts` into `index.js`. Then run `node index.js` and make sure it asks for your name and gives you a hello.

### Our simple game


