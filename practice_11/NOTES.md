# Practice 11 — API notes

API: `https://jsonplaceholder.typicode.com`

## Level 1: Inspect the JSON

`GET /users` returns a JSON **list of 10 users**. `GET /users/1` returns a
single JSON **object**. The response content type is `application/json`.
`GET /users?id=3` returns a **list containing one object**, not one object.

### User (top-level)

| Field | JSON type | Dart type | Nullable? |
| --- | --- | --- | --- |
| id | number (integer) | int | No |
| name | string | String | No |
| username | string | String | No |
| email | string | String | No |
| address | object | Address | No |
| phone | string | String | No |
| website | string | String? | Yes (the model permits absent/null) |
| company | object | record `(name, catchPhrase)` and `companyBs` | No |

### Address (nested inside user)

| Field | JSON type | Dart type | Nullable? |
| --- | --- | --- | --- |
| street | string | String | No |
| suite | string | String | No |
| city | string | String | No |
| zipcode | string | String | No |
| geo | object | Geo | No |

### Geo (nested inside address)

| Field | JSON type | Dart type | Nullable? |
| --- | --- | --- | --- |
| lat | string (example: "-37.3159") | double, parsed from String | No |
| lng | string (example: "81.1496") | double, parsed from String | No |

### Company (nested inside user)

| Field | JSON type | Dart type | Nullable? |
| --- | --- | --- | --- |
| name | string | record field String | No |
| catchPhrase | string | record field String | No |
| bs | string | User.companyBs (String) | No |

The original JSON includes `company.bs`. The model retains that value as
`companyBs` while keeping `company` as the required two-field Dart record. This
allows `User.fromJson(user.toJson())` to preserve the response data.

### Status codes

| Request | Status | Body / observation |
| --- | --- | --- |
| GET `/users` | 200 | Array of 10 users |
| GET `/users/1` | 200 | A single user object |
| GET `/users/999` | 404 | Empty JSON object `{}` |
| POST `/users` with JSON | 201 | A response with the request fields and the assigned `id: 11` |
| GET `/users?id=3` | 200 | Array of one user |

The JSONPlaceholder service is a fake writing backend: POST responds successfully,
but a subsequent GET does not permanently include that newly created user.

## Level 2: Intentional cast failures

Correct geo parsing uses `double.parse(json['lat'] as String)` because latitude
is a JSON string. Changing it to `json['lat'] as double` produces a type error.
Likewise, changing the `id` value to `"1"` makes `as int` fail. Both mistakes
are caught as `BadResponseException` when parsing happens through the repository.

## Level 5: Network timing observations

**Fill these two values in after testing; the timings are not pre-measured.**

| Scenario | Measured time before Offline view |
| --- | --- |
| Airplane mode / no network route | _____ seconds |
| Connected to Wi-Fi/hotspot without internet | _____ seconds (expected around 10 s if the request waits for the timeout) |

DevTools screenshots to commit: `screenshot_timeout.png` (request with no status,
around 10,000 ms) and `screenshot_200.png` (GET `/users` with 200 status and
response body expanded). The assignment asks for real captures, not example
images.

## Quick curl commands

```bash
curl -i https://jsonplaceholder.typicode.com/users
curl -i https://jsonplaceholder.typicode.com/users/1
curl -i https://jsonplaceholder.typicode.com/users/999
curl -i 'https://jsonplaceholder.typicode.com/users?id=3'
curl -i -X POST https://jsonplaceholder.typicode.com/users \
  -H 'Content-Type: application/json' \
  -d '{"name":"New Student","username":"student1","email":"student@example.com"}'
```
