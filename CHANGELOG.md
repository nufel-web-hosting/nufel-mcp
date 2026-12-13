# Changelog

The version is the one in the [official MCP Registry](https://registry.modelcontextprotocol.io/) (`no.nufel/nufel`).
The server at `https://mcp.nufel.no` is always the newest; there is nothing to install or update on your side.

## 1.1.0 (13.12.2026)

29 tools, up from 15.

- Email: `list_mailboxes`, `create_mailbox`, `set_mailbox_size`, `save_forwarder`, `delete_forwarder`
- Subdomains: `list_subdomains`, `create_subdomain`
- DNS: `list_dns`, `add_dns_record`, `delete_dns_record`, `connect_domain` (Shopify, or back to Nufel)
- WordPress: `install_wordpress` (optionally with WooCommerce), `wordpress_addons` (themes and plugins from wordpress.org)
- Secrets: `set_env`; `create_database` saves its access in `.env` and never returns the password; `read_file` shows
  only the key names of secret files
- New rights: `mail:read`, `mail:write`, `sites:write`, `dns:read`, `dns:write`, `apps:install`

## 1.0.0 (04.12.2026)

First version: sites, files, trash, uploads, databases and git deploy.
