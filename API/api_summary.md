cat << 'EOF' > API/api_summary.md
# REST API Interaction Summary

## What is a REST API?
A REST (Representational State Transfer) API is an architectural style for web services that lets applications communicate over HTTP using standard methods like GET, POST, PUT, and DELETE. It exposes resources through structured URLs and typically exchanges data in lightweight JSON format.

## HTTP Status Codes Observed
- **200 OK**: The request succeeded and the server returned the requested JSON resource (observed when fetching `/users/Ashmitaman` and `/posts`).
- **404 Not Found**: The server could not locate the requested endpoint or resource (for example, if a misspelled username or invalid path is queried).

## jq Filter Explanation
Filter used: `{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}`

- `{...}` constructs a new JSON object with custom key names.
- `name:.name` extracts the `.name` field from the GitHub API response and maps it to the key `name`.
- `repos:.public_repos` extracts `.public_repos` and renames it to `repos`.
- `followers:.followers` extracts `.followers` and maps it to `followers`.
- `joined:.created_at` extracts `.created_at` (account creation timestamp) and renames it to `joined`.
EOF
