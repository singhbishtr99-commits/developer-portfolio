# API Summary

## What is a REST API?

A REST API is a way for programs to talk to each other over the internet using normal web requests (GET, POST, etc.). The client asks for a resource at a URL, and the server replies with data, usually in JSON format. It is "stateless", meaning every request carries all the information the server needs.

## HTTP Status Codes Observed

- **200 OK**: the request worked and the server returned the data I asked for (for example, my GitHub profile).
- **404 Not Found**: the server is reachable but the resource at that URL does not exist (for example, a wrong username or a mistyped path).

## jq Filter Used

```bash
cat API/github_profile.json | jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}'
```

| Part | Meaning |
|------|---------|
| `jq` | command-line tool that reads and transforms JSON |
| `{ ... }` | builds a new JSON object containing only the fields I choose |
| `name:.name` | creates key `name` from the `name` field of the input |
| `repos:.public_repos` | creates key `repos` from the `public_repos` field |
| `followers:.followers` | copies the `followers` count |
| `joined:.created_at` | creates key `joined` from the account creation date |

I also used `jq length` on `sample_posts.json` to count the items in the JSON array (100 posts).
