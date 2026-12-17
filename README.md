<p align="center"><img src="assets/icon.png" width="96" height="96" alt="Nufel"></p>

# Nufel MCP

[![MCP Registry](https://img.shields.io/badge/MCP_Registry-no.nufel%2Fnufel-F46521)](https://registry.modelcontextprotocol.io/v0/servers?search=no.nufel)
[![Glama](https://glama.ai/mcp/connectors/no.nufel/nufel/badges/score.svg)](https://glama.ai/mcp/connectors/no.nufel/nufel)
[![Listed on AI-Powered](https://ai-powered.com/badge/listed/nufel-web-hosting.svg)](https://ai-powered.com/mcp/nufel-web-hosting?utm_source=badge)
[![License: MIT](https://img.shields.io/badge/license-MIT-blue.svg)](LICENSE)

Let your AI agent work on your own websites: files, databases, email, subdomains, DNS, WordPress, scheduled jobs and
git deploy, on [Nufel](https://nufel.com) web hosting.

*Norsk: koble Claude, ChatGPT eller Cursor til webhotellet ditt hos Nufel. Se [dokumentasjonen på norsk](https://nufel.no/dokumentasjon).*

```
https://mcp.nufel.no
```

A remote MCP server (streamable HTTP). There is nothing to install: you add the URL to your agent and sign in, or use a
key. This repository holds the documentation, examples and the registry entry; the server itself runs at Nufel.

- **Your account only.** The agent works on your websites, with the rights you give it, and never sees a password.
- **Nothing lost by mistake.** Deleting moves files to a trash for 7 days, and they can be put back.
- **Secrets stay out of the chat.** Database and email logins go straight into `.env`, outside `public_html`.
- **Everything is logged.** You see what the agent did on Min side, file by file.

## Connect

MCP is included in every Nufel package. Order at [nufel.com](https://nufel.com) if you don't have hosting yet.

### With a login: Claude and ChatGPT

For Claude Desktop, claude.ai and ChatGPT. No key needed.

1. In the agent, add a custom connector: in Claude, **Settings → Connectors → Add custom connector**.
2. Name it `Nufel` and paste `https://mcp.nufel.no` as the server URL.
3. Leave authentication on sign in, click **Add**, then **Connect**.
4. Nufel opens. Log in, choose what the agent may do and on which websites, and approve.

In ChatGPT, custom connectors need developer mode (paid plans). Step by step:
[publish a website made with ChatGPT](https://nufel.com/guides/publish-website-made-with-chatgpt).

### With a key: Claude Code, Cursor and others

Make a key on Min side: **AI agent → Create a key**. Choose its rights, its websites and how long it is valid. The key
starts with `nfk_` and is shown once. Keep it out of repositories and website code.

**Claude Code**

```sh
claude mcp add --transport http nufel https://mcp.nufel.no --header "Authorization: Bearer nfk_..."
```

Restart Claude Code and type `/mcp` to see that Nufel is connected.

**Cursor and other agents** (`mcp.json`, in Cursor: **Settings → MCP → Add new MCP server**)

```json
{
  "mcpServers": {
    "nufel": {
      "type": "http",
      "url": "https://mcp.nufel.no",
      "headers": { "Authorization": "Bearer nfk_..." }
    }
  }
}
```

Then ask: *"Which websites do I have at Nufel?"* More in [examples/prompts.md](examples/prompts.md).

## Rights

Each key, or each login, has its own rights, and can be limited to some of your websites. The agent can never change
passwords, your package or payment.

| Right | On Min side | Tools |
| --- | --- | --- |
| (every key) | | `list_sites` |
| `files:read` | Read files | `list_files`, `read_file`, `list_trash`, `list_subdomains`, `list_cron_jobs` |
| `files:write` | Change files | `write_file`, `upload_file`, `create_upload_link`, `create_folder`, `move_file`, `delete_file`, `restore_file`, `set_env` |
| `db:read` | See databases | `list_databases` |
| `db:write` | Create databases | `create_database` |
| `git:deploy` | Deploy with git | `list_git_repos`, `deploy_git` |
| `mail:read` | See email accounts | `list_mailboxes` |
| `mail:write` | Create and change email accounts | `create_mailbox`, `set_mailbox_size`, `save_forwarder`, `delete_forwarder` |
| `sites:write` | Create subdomains | `create_subdomain` |
| `dns:read` | See DNS | `list_dns` |
| `dns:write` | Change own DNS records | `add_dns_record`, `delete_dns_record`, `connect_domain` |
| `apps:install` | Install WordPress | `install_wordpress`, `wordpress_addons` |
| `cron:write` | Scheduled jobs | `create_cron_job`, `update_cron_job`, `delete_cron_job` |

## Tools

Every tool takes `site`, the domain (for example `company.com`). It can be left out when the key covers one website.
File, `.env` and database tools also take a subdomain with its own folder, such as `staging.company.com`.

| Tool | What it does |
| --- | --- |
| `list_sites` | The websites the key reaches, and what it may do. Start here. |
| `list_files` | Files and folders in one folder. |
| `read_file` | Reads a text file, up to 256 KB. Secret files show key names only. |
| `write_file` | Creates or replaces a text file, up to 512 KB. |
| `upload_file` | Puts any file in place byte for byte, up to 4 MB. |
| `create_upload_link` | A one-time upload URL for a file on your disk, up to 32 MB. The bytes never pass through the chat. |
| `create_folder` | Creates a folder, with the folders on the way. |
| `move_file` | Moves or renames a file or folder. |
| `delete_file` | Moves a file or folder to the trash, for 7 days. |
| `list_trash` | What is in the trash. |
| `restore_file` | Puts something from the trash back. |
| `list_databases` | The MySQL databases on the account. |
| `create_database` | A MySQL database with its own user; the access is saved in `.env`, never returned. |
| `set_env` | Adds or changes keys in `.env`. |
| `list_mailboxes` | Email accounts and forwarders on the domain, with settings for mail apps. |
| `create_mailbox` | An email account for a person (they choose the password themselves) or for the website (SMTP login in `.env`). |
| `set_mailbox_size` | More or less space for an email account. |
| `save_forwarder` | Forwards an address to other addresses. |
| `delete_forwarder` | Stops a forwarder. |
| `list_subdomains` | The website's subdomains, and how many more there is room for. |
| `create_subdomain` | A subdomain with https, with its own folder or showing a folder of the website. |
| `list_dns` | The domain's DNS records, marked `nufel` (keep the site and email working) or `customer`. |
| `add_dns_record` | A DNS record of your own: verification TXT, CNAME for another service, A, MX and more. |
| `delete_dns_record` | Deletes one of your own records. |
| `connect_domain` | The domain and www to your Shopify shop, or back to Nufel. Email stays. Checks first. |
| `install_wordpress` | WordPress, optionally with WooCommerce, on the website or a subdomain. Checks first. |
| `wordpress_addons` | Themes and plugins: list, search wordpress.org, install, switch on and off, remove to the trash. |
| `list_cron_jobs` | The website's scheduled jobs, their next runs, the log, and how many more there is room for. |
| `create_cron_job` | Runs one `.php` file of the website on a schedule: `hourly`, `daily`, `weekly` or cron fields in UTC. |
| `update_cron_job` | Changes the schedule, script or note of a job; the id and the log stay. |
| `delete_cron_job` | Stops a scheduled job. Its script and log stay. |
| `list_git_repos` | The git repositories connected to the website. |
| `deploy_git` | Fetches the newest commit and deploys the branch now. |

Every tool is marked for your agent: `readOnlyHint` when it only reads, `openWorldHint` when it changes your live
hosting, and `destructiveHint` when it overwrites or removes, so the agent can ask you first.

## Safety

- Paths are relative to the website's own folder; `public_html` is what visitors see. Nothing outside your account can
  be reached.
- `.env` lives next to `public_html` and is never served. A secret file can not be put in `public_html`, moved, or
  replaced whole; `read_file` shows only its key names.
- Executables, `.htaccess` lines that make other files run as PHP, and PHP that looks like a backdoor are refused. Every
  file is scanned for malware.
- Themes and plugins come only from wordpress.org.
- Scheduled jobs run one `.php` file of the website, never shell commands or URLs: at least 5 minutes apart, 3, 10
  or 20 jobs per package, and each run is stopped after 5 minutes. The output goes to `cron-logs/`.
- Websites send email through SMTP on port 587, up to 100 emails a day per account; PHP's `mail()` is off.
- Connected agents at once: 1 in Nufel Prompt, up to 5 in Nufel Commit, unlimited in Nufel Deploy. Revoking a key frees
  its place right away.

## More

- Documentation: [nufel.com/documentation](https://nufel.com/documentation), also as plain text for agents:
  [nufel.com/llms-en.txt](https://nufel.com/llms-en.txt)
- Guides: [nufel.com/guides](https://nufel.com/guides)
- Registry entry: [`server.json`](server.json), `no.nufel/nufel` in the official MCP Registry
- Changes: [CHANGELOG.md](CHANGELOG.md)
- Questions or a security issue: [nufel.com/contact](https://nufel.com/contact)

Nufel is a Norwegian web host. The name dates from 2009; the company and the platform are new in 2026.
