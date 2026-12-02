# tests/Feature/ApiTest.sh

it "lists users as JSON"
    get /api/users
    assert_status 200
    assert_header "Content-Type: application/json"
    assert_see '"name":"Shigetaka Kurita"'

it "shows a user as JSON"
    get /api/users/2
    assert_status 200
    assert_see '"email":"theo@example.com"'

it "returns JSON errors on the API"
    get /api/users/999
    assert_status 404
    assert_see '"emoji":"🤷"'
