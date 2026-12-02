# tests/Feature/WebTest.sh

it "renders the welcome page"
    get /
    assert_status 200
    assert_see "Laravel Smiley"
    assert_header "X-Vibe: 😁"

it "routes emoji URLs, as a browser sends them"
    get /%F0%9F%98%81
    assert_status 200
    assert_see "Laravel Smiley"

it "lists the seeded users"
    get /users
    assert_status 200
    assert_see "Shigetaka Kurita"
    assert_see "Grace Hopper"

it "shows a user by id"
    get /users/1
    assert_status 200
    assert_see "kurita@example.com"

it "throws a TypeError on a non-numeric id"
    get /users/abc
    assert_status 500
    assert_see "expected 🔢"

it "returns 404 for a missing user"
    get /users/999
    assert_status 404
    assert_see "No query results for model [👤]"
    assert_see "🤷"

it "returns 404 for an unknown route"
    get /this/does/not/exist
    assert_status 404

it "answers HEAD on GET routes, as route:list promises"
    _request HEAD /users
    assert_status 200

it "returns 405 for the wrong method"
    _request DELETE /users
    assert_status 405

it "validates the name"
    post /users "name=&email=ada%40example.com"
    assert_status 422
    assert_see "The name field is required."

it "validates the email, thoroughly"
    post /users "name=Ada&email=nope"
    assert_status 422
    assert_see "It needs an @"

it "stores a user and redirects"
    post /users "name=Ada+Lovelace&email=ada%40example.com"
    assert_status 302
    assert_header "Location: /users/4"
    get /users/4
    assert_see "Ada Lovelace"
    assert_see "ada@example.com"

it "stores emoji, obviously"
    post /users "name=%F0%9F%98%81+Smiley&email=smile%40example.com"
    assert_status 302
    get /users/5
    assert_see "😁 Smiley"

it "escapes output in {{ }}"
    post /users "name=%3Cscript%3E&email=x%40example.com"
    get /users/6
    assert_see "&lt;script&gt;"
    assert_dont_see "<script>"
