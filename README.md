# React + Typescript Scratching a project

---

## 📚 Table of Contents

- [❓ Key Questions](#-key-questions)
- [🧠 Conceptual Notes](#-conceptual-notes)
- [⚠️ Considerations](#️-considerations)
- [📋 Minimum Requirements](#-minimum-requirements)
- [🚀 Getting Started](#-getting-started)
  - [1. Create Project](#1-create-a-simple-project-with-vite-react--typescript)
  - [2. ESLint & Prettier](#2-adding-eslint--prettier-for-a-starting-up-project)
  - [3. ESLint Config](#3-setting-up-eslintrcjson)
  - [4. VSCode Settings](#4-vscode-workspace-settings)
- [📁 Folder Structure](#-folder-structure)

---

## ❓ Key Questions

What is the final structure you would follow? 

What is the authentication method you will use?

What is the authorization method you will use?

What are the purpose for each layer?

---

## 🧠 Conceptual Notes

### Rendering vs State Thinking
You don't need to render a component.  
You define a variable (state) that determines if the component should exist.

---

### Declarative UI (React Mental Model)
In React, UI is not controlled through actions but through state.

Instead of thinking:
> “I want to render this component”

Think:
> “If this variable is true, this component exists”

---

### State as UI Driver
A state is not just a variable.  
It is a value that, when changed, automatically updates the UI.

You don’t manually synchronize the UI — state does it for you.

---

### Imperative vs Declarative Difference
In frameworks like Angular, you often:
- Trigger behaviors
- Emit changes (BehaviorSubject, Observable, etc.)
- Explicitly control component reactions

In React:
- You don’t emit changes to the UI
- You update state
- The UI is recalculated automatically

---

### UI as a Function of State
React follows this principle:

> The UI is a function of state

Change the state → the UI updates.

---

### Thinking in Structure, Not Actions
Avoid step-by-step thinking like:
1. Trigger event  
2. Render component  

Instead, define structure:

- If `isVisible` → component exists  
- If not → it doesn’t  

---

### Practical Mental Model
Think of React as writing UI that reacts to state.

You are not controlling the UI directly.  
You are defining conditions, and React resolves the result.

---

## ⚠️ Considerations

Since React is a library not a framework, it does not include some security features you’d need for a production deployment like ADDING custom headers to prevent attacks like CSRF. To overpass it you may include an additional feature.

---

## 📋 Minimum Requirements

As minimum requirements you really need to handle some concepts before start coding, like domain paradigms as OOP, have read all the documentation about the tools used in this project template and finally to have a complete understanding of Git that is close to 20 commands at all so don't be shy here is the list.

- [ ] Command line  
- [ ] Vite - 1 hour - 2 week  
- [ ] OOP - 10 hour - 2 week  
- [ ] TypeScript - 5 hours - 2 week  
- [ ] Git - 5 hours - 2 week  
- [ ] SWC - 5 hours - 2 week  
- [ ] [NVM](https://github.com/nvm-sh/nvm?tab=readme-ov-file#intro) - 1 hour - 2 week  
- [ ] [Degit - 1 hour](https://github.com/Rich-Harris/degit)  

If you careless of complete domain at any of those aspects, please take a look onto related posts below.

---

## 🚀 Getting Started

Let's start!

---

### 1. Create a simple project with Vite React + Typescript

[npm create vite@latest](https://vite.dev/guide/#scaffolding-your-first-vite-project) or http# npm 7+, extra double-dash is needed: npm create vite@latest my-vue-app -- --template vue

---

### 2. Adding eslint & prettier for a starting up project

```powershell
npm install --save-dev eslint prettier eslint-config-prettier eslint-plugin-prettier eslint-plugin-react eslint-plugin-react-hooks @typescript-eslint/eslint-plugin @typescript-eslint/parser
```

#### What is being added?

- **eslint** → Core linter to analyze code and detect issues  
- **prettier** → Code formatter for consistent styling  
- **eslint-config-prettier** → Disables ESLint rules that conflict with Prettier  
- **eslint-plugin-prettier** → Runs Prettier as an ESLint rule  
- **eslint-plugin-react** → Adds React-specific linting rules  
- **eslint-plugin-react-hooks** → Enforces correct usage of React hooks  
- **@typescript-eslint/eslint-plugin** → Adds TypeScript-specific linting rules  
- **@typescript-eslint/parser** → Allows ESLint to understand TypeScript syntax  

#### How it works

- ESLint checks for:
  - Code smells (unused variables, bad patterns, anti-patterns)
  - React-specific issues (hooks rules, component structure)
  - TypeScript issues (types misuse, unsafe patterns)

- Prettier ensures:
  - Consistent formatting (spacing, semicolons, quotes, etc.)
  - Clean and readable code across the team

- `eslint-plugin-prettier` + `eslint-config-prettier`:
  - Integrate both tools
  - Avoid conflicts between linting rules and formatting rules

#### Why this matters

This setup helps to:

- Prevent common mistakes early  
- Enforce consistent code style automatically  
- Reduce code review noise (formatting discussions)  
- Improve maintainability and readability  
- Mitigate code smells before they reach production  

#### Result

You write code → tools validate and format it automatically → cleaner, safer, and consistent codebase

---

### 3. Setting up .eslintrc.json

```
    {
      "parser": "@typescript-eslint/parser",
      "parserOptions": {
        "ecmaVersion": 2020,
        "sourceType": "module",
        "ecmaFeatures": {
          "jsx": true
        }
      },
      "extends": [
        "eslint:recommended",
        "plugin:react/recommended",
        "plugin:react-hooks/recommended",
        "plugin:@typescript-eslint/recommended",
        "plugin:prettier/recommended"
      ],
      "plugins": ["react", "react-hooks", "@typescript-eslint"],
      "rules": {
        "prettier/prettier": "error",
        "react/react-in-jsx-scope": "off",
        "react/prop-types": "off",
        "@typescript-eslint/no-unused-vars": ["warn", { "argsIgnorePattern": "^_" }],
        "@typescript-eslint/explicit-module-boundary-types": "off"
      },
      "settings": {
        "react": {
          "version": "detect"
        }
      }
}
```

#### parser

- **@typescript-eslint/parser** → Allows ESLint to understand TypeScript syntax

---

#### parserOptions

- **ecmaVersion: 2020** → Enables modern JavaScript features  
- **sourceType: module** → Allows usage of ES modules (import/export)  
- **jsx: true** → Enables JSX parsing for React components  

---

#### extends

- **eslint:recommended** → Base set of recommended ESLint rules  
- **plugin:react/recommended** → Best practices for React components  
- **plugin:react-hooks/recommended** → Ensures correct usage of hooks (rules of hooks)  
- **plugin:@typescript-eslint/recommended** → TypeScript-specific best practices  
- **plugin:prettier/recommended** → Integrates Prettier with ESLint and disables conflicting rules  

---

#### plugins

- **react** → Enables React linting rules  
- **react-hooks** → Adds validation for hooks usage  
- **@typescript-eslint** → Adds TypeScript-specific linting capabilities  

---

#### rules

- **prettier/prettier: "error"** → Enforces Prettier formatting as errors  
- **react/react-in-jsx-scope: "off"** → Not required in modern React (no need to import React)  
- **react/prop-types: "off"** → Disabled because TypeScript handles type checking  
- **@typescript-eslint/no-unused-vars** → Warns about unused variables (ignores variables starting with `_`)  
- **@typescript-eslint/explicit-module-boundary-types: "off"** → Avoids forcing explicit return types on functions  

---

#### settings

- **react.version: "detect"** → Automatically detects the installed React version

---

### 4. VSCode workspace settings

```
{
  "editor.formatOnSave": true,
  "editor.codeActionsOnSave": {
    "source.fixAll.eslint": "always"
  }
}
```

#### editor.formatOnSave

- **true** → Automatically formats files when saving  
- Uses Prettier (through ESLint integration) to keep code consistent  

---

#### editor.codeActionsOnSave

- **source.fixAll.eslint: "always"** → Runs ESLint auto-fixes on every save  

---

#### How it works

- When you save a file:
  1. ESLint analyzes the code  
  2. Fixable issues are automatically corrected  
  3. Prettier formats the file  

---
#### Why this matters

- Eliminates manual formatting  
- Fixes common issues instantly  
- Keeps codebase consistent without effort  
- Reduces friction in development  

---

#### Result

You write code → save → code is linted and formatted automatically

---

## 📁 Folder Structure

    src

    ├── redux
    │ ├── store.ts
    │ ├── [feature]Slice.ts
    │ └── selectors.ts

    ├── hooks
    │ ├── api
    │ │ ├── useAuthApi.ts
    │ │ └── useUserApi.ts
    │ ├── data
    │ │ └── useUserData.ts
    │ ├── pages
    │ │ └── useProfilePage.ts
    │ └── [otherGlobalHooks]

    ├── components
    │ ├── atoms
    │ │ └── Button
    │ ├── molecules
    │ │ └── FormField
    │ ├── organisms
    │ │ └── Header

    ├── pages
    │ ├── authenticated
    │ │ ├── Dashboard
    │ │ └── Profile
    │ ├── static
    │ │ ├── Home
    │ │ └── About
    │ ├── passthrough
    │ │ └── [ExternalRedirects]

    ├── contexts
    │ ├── global
    │ └── pages

    ├── infrastructure
    │ ├── api
    │ └── persistence

    ├── routes
    ├── styles
    ├── types
    ├── utils
    ├── config
    ├── App.tsx
    └── main.tsx

---

> ℹ️ A `createProjectStructure.ps1` script is already included in this folder to generate this structure automatically.