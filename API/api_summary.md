# API Interaction Summary

## What is a REST API?
A REST API (Representational State Transfer Application Programming Interface) allows client applications to send standard HTTP requests (such as GET, POST, PUT, and DELETE) over the web to access or manipulate data from a server. Responses are commonly returned in lightweight, structured formats like JSON so different systems can communicate easily.

## HTTP Status Codes Observed
* **200 (OK):** The request succeeded and the server returned the requested data (such as when fetching the GitHub user profile or sample JSONPlaceholder posts).
* **404 (Not Found):** The server could not find the requested resource or endpoint at the given URL (for example, if a username or post ID does not exist).

## `jq` Filter Explanation
* Filter used: `jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}'`
* `{ ... }` creates a new JSON object with clean, custom field names on the left (`name`, `repos`, `followers`, `joined`).
* `.name`, `.public_repos`, `.followers`, and `.created_at` extract those specific values from the incoming GitHub profile JSON object.
