<div align="center">

<img src="art/logo.svg" alt="Laravel Smiley" width="620">

### The Emojicode framework for ambitious vibes.

<p>
<img src="https://img.shields.io/badge/Emojicode-1.0%20beta%202-ffca28?style=flat-square" alt="Emojicode 1.0 beta 2">
<img src="https://img.shields.io/badge/last%20compiler%20release-February%202020-orange?style=flat-square" alt="Last compiler release: February 2020">
<img src="https://img.shields.io/badge/vibe-%F0%9F%98%81-success?style=flat-square" alt="Vibe: 😁">
<img src="https://img.shields.io/badge/AI--first-yes-ff2d20?style=flat-square" alt="AI-first">
<img src="https://img.shields.io/badge/readability-not%20a%20requirement-lightgrey?style=flat-square" alt="Readability: not a requirement">
<img src="https://img.shields.io/badge/license-MIT-blue?style=flat-square" alt="License: MIT">
</p>

**Write once. Read never.**

<table><tr><td align="center">

🤖 **Real vibe coders don't read code anyway.**<br>
So why on earth is it still made of **letters**? 🔤❌<br>
<sub>We removed them. You won't notice. That's the point. 😁</sub>

</td></tr></table>

🧩 **Part of the movement:** Laravel Smiley is proudly listed in<br>
**[Laravel for Laravel Ports](https://github.com/pihedy/laravel-for-laravel-ports)**, the collection of Laravel ports nobody asked for.<br>
<sub>Rust, Go, COBOL, BASIC… and now emoji. Go see the others. 😁</sub>

[About](#about-laravel-smiley) ·
[Why Emojicode?](#why-emojicode) ·
[A Taste](#a-taste-of-laravel-smiley) ·
[Getting Started](#getting-started) ·
[Battle-tested](#battle-tested-on-a-compiler-from-2020) ·
[Roadmap](#roadmap) ·
[Contributing](#contributing)

</div>

---

> [!IMPORTANT]
> **Laravel Smiley is an unofficial, satirical project.** It is not affiliated with, endorsed by, or connected to Laravel or Laravel Holdings Inc. "Laravel" is used here purely for parody and commentary.

---

## About Laravel Smiley

Software development is changing. As AI agents become increasingly capable of writing and maintaining application code, the programming language itself is becoming less relevant. Developers no longer need to understand every line of code their applications execute.

Laravel now runs on Rust. Laravel now runs on Go. Somebody ported it to COBOL, and then to BASIC.

We asked ourselves the obvious question: **if nobody reads the code anyway, why is it still written in letters?**

Laravel Smiley is a modern, **AI-first, full-stack web framework** written entirely in [Emojicode](https://www.emojicode.org), a statically typed, object-oriented, compiled programming language whose keywords are emoji. It is the first framework built for the true vibe coding era: the code is vibes, all the way down.

## Why Emojicode?

Emoji are the most widely understood writing system on Earth. Your grandmother can't read PHP, but she can read 👀.

|                            | PHP            | Emojicode                          |
| -------------------------- | -------------- | ---------------------------------- |
| Keywords                   | ASCII          | **Emoji**                          |
| String delimiter           | `"`            | **🔤**                             |
| Escape character           | `\`            | **❌**                             |
| `if` / `else`              | `if` / `else`  | **↪️ / 🙅**                        |
| `return`                   | `return`       | **↩️**                             |
| `throw`                    | `throw`        | **🚨**                             |
| Bytes per keyword          | 2–8            | **4–8, more with a ZWJ**           |
| Compiler releases since 2020 | Many         | **None. It's stable.**             |
| Context for your AI agent  | Limited        | **Abundant, in UTF-8**             |

## Built for the AI era

Historically, writing a web framework in emoji has been considered a bad idea. With modern AI agents, we believe this is no longer a limitation.

Your agent reads 🍇 as easily as `{`. You never read either.

> You focus on your vibes.
> Your agent focuses on the emoji.
> Nobody focuses on maintaining it.

## Everything you love about Laravel

- 🧭 **Expressive routing**: `👀` for GET, `📮` for POST
- 🥫 **Eloquent ORM**: `👤` models, stored in tab-separated files in a can
- 🔪 **Blade templating**: `{{ }}` escapes, `{!! !!}` doesn't, files end in `.🔪.html`
- 💥 **Exception handling**: `abort(404)` is `🚨 🆕💥 404 🔤…🔤❗️`, and every status code has its own emoji
- 🤖 **JSON APIs**: JSON, hand-assembled with string interpolation
- 🏭 **Octane-style workers**: the HTTP server is written in Emojicode too. No nginx, no PHP-FPM, no lighttpd. One TCP socket, eight 🧵 threads, a lot of hope
- 🔥 **Hot reload**: `😁tisan build` recompiles and restarts the server
- 🩹 **Self-healing**: if the server panics, a `while true` loop restarts it

## A taste of Laravel Smiley

### Routing

```
💭 routes/🌐.🍇

🐇 🌐 🍇
  🐇❗️ 🧩 route 🧭 🍇
    🆕🏠❗️ ➡️ welcome
    🆕👥❗️ ➡️ users

    👀 route 🔤/🔤 welcome 🔤index🔤❗️
    👀 route 🔤/users🔤 users 🔤index🔤❗️
    👀 route 🔤/users/{id}🔤 users 🔤show🔤❗️
    📮 route 🔤/users🔤 users 🔤store🔤❗️
  🍉
🍉
```

`👀` because GET only looks. `📮` because you send it something. Emoji URLs work too: `👀 route 🔤/😁🔤 …` serves `http://localhost:8000/😁`.

### Controllers

Every controller extends `🎮` and overrides two methods with `✒️`:

```
💭 app/Http/Controllers/👥.🍇

🐇 👥 🎮 🍇
  ✒️❗️ 🏷 ➡️ 🔡 🍇
    ↩️ 🔤👥🔤
  🍉

  ✒️❗️ 🎬 action 🔡 request 📨 ➡️ 📤 🚧🚧 🍇
    ↪️ action 🙌 🔤index🔤 🍇 ↩️ 🔺📚👇 request❗️ 🍉
    ↪️ action 🙌 🔤show🔤 🍇 ↩️ 🔺👀👇 request❗️ 🍉
    ↪️ action 🙌 🔤store🔤 🍇 ↩️ 🔺💾👇 request❗️ 🍉
    ↩️ 🔺⤴️🎬 action request❗️
  🍉

  ❗️ 👀 request 📨 ➡️ 📤 🚧🚧 🍇
    🍺 📎 request 🔤id🔤❗️ ➡️ id
    🔺🔍🐇👤 id❗️ ➡️ user
    ↩️ 🔺🎨🐇📤 🔤users.show🔤 📋 user❗️❗️
  🍉
🍉
```

> [!TIP]
> `🔺🔍🐇👤 id❗️` is `User::findOrFail($id)`. `🔺🎨🐇📤 🔤users.show🔤 …❗️` is `view('users.show', …)`. Once you see it, you can't unsee it.

### Eloquent models

| Laravel                     | Laravel Smiley                    |
| --------------------------- | --------------------------------- |
| `User::all()`               | `🔺📚🐇👤❗️`                       |
| `User::find($id)`           | `🔺🔎🐇👤 id❗️`                    |
| `User::findOrFail($id)`     | `🔺🔍🐇👤 id❗️`                    |
| `User::create([...])`       | `🔺✨🐇👤 name email❗️`            |
| `$user->name`               | `🏷 user 🔤name🔤❗️`              |
| `$user->toArray()`          | `📋 user❗️`                       |
| `$user->toJson()`           | `🧾 user❗️`                       |

The database driver is `🥫`: every table is a tab-separated file in `database/data`. `id` auto-increments, in the sense that we count. `WHERE id = ?` is a full table scan, the way nature intended.

### Blade

Views live in `resources/views` and end in `.🔪.html`:

```html
<h1>👤 {{ name }}</h1>     <!-- escaped -->
<tbody>{!! rows !!}</tbody> <!-- raw -->
```

`@foreach` is with an agent. Until then, controllers render a `_row` partial per row and pass the HTML in, like it's 2004.

### Errors

| You did                      | You get                                       |
| ---------------------------- | --------------------------------------------- |
| `GET /users/abc`             | 🔥 `500` TypeError: expected 🔢, got 🔤abc🔤 |
| `GET /users/999`             | 🤷 `404` No query results for model [👤]     |
| `DELETE /users`              | 🙅 `405` Method Not Allowed                   |
| `POST /users` without a name | 🧐 `422` The name field is required.          |

The error page comes with an emoji stack trace. Under `/api`, errors are JSON, with an `"emoji"` field.

### 😁tisan

```bash
./😁tisan serve                    # docker compose up
./😁tisan route:list
./😁tisan make:controller 🍕       # the name must be an emoji. "Pizza" is rejected
./😁tisan migrate:fresh --seed
./😁tisan call GET /users/1        # a request without a server
./😁tisan test
./😁tisan lint                     # fails if the emoji density drops below 20%
./😁tisan dump-autoload            # Composer could never
./😁tisan inspire
./😁tisan about
```

```
$ ./😁tisan route:list

  🟦 GET|HEAD  / ............................................... 🏠@index
  🟦 GET|HEAD  /😁 .............................................. 🏠@index
  🟦 GET|HEAD  /users .......................................... 👥@index
  🟦 GET|HEAD  /users/{id} ..................................... 👥@show
  🟨 POST      /users .......................................... 👥@store
  🟦 GET|HEAD  /api/users ...................................... 🤖@index
  🟦 GET|HEAD  /api/users/{id} ................................. 🤖@show

  Showing [7] routes. Each one hand-crafted. 🤌
```

## Getting started

### Requirements

| Component      | Supported                                                   |
| -------------- | ----------------------------------------------------------- |
| Runtime        | Docker. The image brings the Emojicode compiler             |
| Compiler       | Emojicode 1.0 beta 2, the latest. And, so far, the last     |
| Architecture   | x86_64. On Apple Silicon, Docker emulates it                |
| Database       | 🥫 TSV files                                                |
| Web server     | 🏭 the one in this repository, written in 🍇                |
| Font           | Anything with color emoji                                   |
| Patience       | Optional. It compiles in about a second                     |

### Installation

You need Docker (with Docker Compose) and Git. You don't need an Emojicode compiler: the image includes one. On Windows, run the commands from Git Bash or WSL.

1. Clone the repository:

   ```bash
   git clone https://github.com/<your-org>/laravel-smiley.git my-app
   cd my-app
   ```

2. Optional: if port 8000 is already taken, create `.env` and pick another port:

   ```bash
   cp .env.example .env
   # then edit: APP_PORT=8070
   ```

3. Start the server:

   ```bash
   ./😁tisan serve
   ```

   On first start, the container creates `.env` if it doesn't exist, compiles everything into `build/🏁`, migrates and seeds.

4. Open `http://localhost:8000` (or the port you set).

5. Optional: in a second terminal, check that everything works:

   ```bash
   ./😁tisan test
   ```

To stop the server, press `Ctrl+C` or run `./😁tisan down`. After changing a `.🍇` file, run `./😁tisan build`: it recompiles and restarts the running server.

### How it works

There is one binary, `build/🏁`, compiled from `public/🏁.🍇`. It is the web server, the console kernel and the test runner:

- `build/🏁 serve` opens a TCP socket and starts `WORKERS` threads that accept connections. Each one parses HTTP/1.1 by hand and sends the request through the router, the controller and the view. Handling a request takes a mutex, so the router and the 🥫 only ever see one request at a time.
- `build/🏁 route:list`, `migrate`, `db:seed` and `inspire` are console commands.
- `build/🏁 call GET /users` handles one request without a socket and prints the raw HTTP response. The tests use this.

Emojicode has no autoloader, so `😁tisan dump-autoload` writes `bootstrap/cache/🧺.🍇`: one `📜` include per source file. The framework comes first, because a subclass included before its superclass crashes the compiler (see below).

### Directory structure

```
my-app/
├── app/
│   ├── Http/Controllers/       # 🏠 Welcome, 👥 Users, Api/🤖 Users as JSON
│   └── Models/                 # 👤 User
├── bootstrap/cache/🧺.🍇       # generated: the "autoloader"
├── database/
│   ├── migrations/🐣.🍇        # tables hatch here
│   ├── seeders/🌻.🍇           # not 🌱: the standard library took it
│   └── data/                   # the 🥫 tables, as .tsv files
├── framework/src/              # what vendor/laravel would be, in emoji
│   ├── Console/🎤.🍇           # console kernel
│   ├── Database/🥫.🍇          # the query builder, in a can
│   ├── Foundation/🏭.🍇        # application, HTTP kernel, web server
│   ├── Http/                   # 📨 request, 📤 response, 💥 exceptions
│   ├── Routing/                # 🧭 router, 🚏 route, 🎮 controller
│   ├── Support/🧰.🍇           # helpers
│   └── View/🔪.🍇              # Blade
├── public/🏁.🍇                # the front controller (and everything else)
├── resources/views/            # *.🔪.html
├── routes/
│   ├── 🌐.🍇                   # web.php
│   └── 🔌.🍇                   # api.php
├── stubs/                      # make:* templates
├── tests/Feature/              # run with ./😁tisan test
└── 😁tisan
```

## Battle-tested on a compiler from 2020

The last Emojicode release came out in February 2020. Building a web framework on it surfaced some features the documentation doesn't mention. Every one of these is real, and every workaround is in the code:

| Discovery                                                                 | Workaround                                              |
| ------------------------------------------------------------------------- | ------------------------------------------------------- |
| Protocol (`🐊`) methods can't raise errors. The parser skips the `🚧`     | `🎮` is a superclass instead of a protocol              |
| A subclass included before its superclass crashes the compiler: `Assertion 'wasAnalysed()' failed` | `dump-autoload` lists the framework first               |
| A method that returns its own parameter, or `👇`, returns an object the compiler already released. Segfault | No fluent API. Middleware changes the response in place |
| Reraising a `files` package error with `🔺` breaks LLVM code generation   | Every file operation is wrapped in `🆗`                 |
| The `❌e` escape is in the docs, but not in the compiler                  | No ANSI colors in Emojicode output. More emoji instead  |
| `🌱` is already a type in the standard library                            | The seeder is a `🌻`                                    |

We consider these features. They keep the framework honest, and they keep the agents busy.

## Roadmap

Laravel Smiley is in **early development**. Our AI agents are working hard to close the gap between announced functionality and existing functionality.

| Feature                                | Status                  |
| -------------------------------------- | ----------------------- |
| This README                            | ✅ Shipped              |
| Expressive routing (👀, 📮)             | ✅ Shipped              |
| Emoji URLs                             | ✅ Shipped              |
| Eloquent ORM (🥫 driver)                | ✅ Shipped              |
| Blade (`{{ }}`, `{!! !!}`)             | ✅ Shipped              |
| A web server written in 🍇             | ✅ Shipped, surprisingly |
| Feature tests                          | ✅ Shipped              |
| Middleware                             | 🤖 Agent assigned       |
| CSRF protection (`@csrf`)              | 🤖 Agent assigned       |
| `@foreach`, `@if`                      | 🤖 Agent assigned       |
| `make:model`, `make:migration`         | 🤖 Agent assigned       |
| Benchmarks against Laravel (PHP)       | 🤖 Agent assigned       |
| Emoji-only Blade (`🫱 name 🫲`)         | 💭 Under consideration  |
| Livewire, but the DOM is emoji too     | 💭 Under consideration  |
| Reading the codebase                   | 🚫 Not on the roadmap   |

## Agentic development

Laravel Smiley is designed to be written by AI agents from day one. For the best results:

1. Describe what you want in plain language.
2. Let your agent generate the 🍇 and the 🍉 and everything in between.
3. Commit with confidence.
4. Do not read the diff. You can't.

## Philosophy

We believe that developers should never be limited by their choice of programming language, their understanding of the underlying technology, or the alphabet.

**The future of web development is 😁.**

## Contributing

Thank you for considering contributing to Laravel Smiley! Pull requests are welcome. Please:

- Keep the emoji density above 20%. `./😁tisan lint` checks it.
- Name new types and methods with emoji. Variable names can't be emoji; the compiler insists, and we are not proud of it.
- Run `./😁tisan test` before opening a pull request.

## Code of Conduct

Be kind and respectful to everyone, including the people who have to review an emoji diff.

## Security Vulnerabilities

If you discover a security vulnerability in Laravel Smiley, please report it privately through [GitHub Security Advisories](../../security/advisories/new) rather than opening a public issue. Please describe it in words. We will reply in emoji.

## License

Laravel Smiley is open-sourced software licensed under the [MIT license](LICENSE).

---

<div align="center">

**Laravel Smiley 😁** Write once. Read never.

<sub>Laravel Smiley is an unofficial satirical project and is not affiliated with Laravel or Laravel Holdings Inc.</sub>

</div>
