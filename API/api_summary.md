# REST API Interaction Summary

## What is a REST API?
A REST API (Representational State Transfer Application Programming Interface) lets applications exchange data over HTTP using standard methods such as `GET`, `POST`, `PUT`, and `DELETE`. Clients send requests to endpoint URLs and typically receive structured JSON responses.

## Observed HTTP Status Codes
* **200 OK:** The request succeeded and the server returned the requested JSON resource (such as valid GitHub profile data or JSONPlaceholder posts).
* **404 Not Found:** The requested endpoint or resource could not be found on the server (for example, querying a non-existent GitHub username or invalid path).

## `jq` Filter Explanation
Example filter used on `API/github_profile.json`:
```bash
jq '{name: .name, login: .login, public_repos: .public_repos, followers: .followers, created_at: .created_at}' API/github_profile.json
{ ... } creates a new JSON object with only the selected keys.

.name, .login, .public_repos, .followers, and .created_at read those fields from the incoming GitHub JSON object.

jq length API/sample_posts.json counts the top-level items (100) in the JSONPlaceholder posts array.
