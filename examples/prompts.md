# Things to ask

Plain words are enough. The agent picks the tools; these are the ones it will likely use.

| Ask | Tools |
| --- | --- |
| Which websites do I have at Nufel? | `list_sites` |
| Publish this site on mydomain.com. | `write_file`, `create_upload_link` |
| Show me what is in public_html. | `list_files` |
| Create a database for the contact form and use it in the code. | `create_database` (access saved in `.env`) |
| Make hello@mydomain.com for me. | `create_mailbox` (you choose the password on Min side) |
| Let the contact form send email. | `create_mailbox` with purpose `app` (SMTP login saved in `.env`) |
| Make staging.mydomain.com and put a copy of the site there. | `create_subdomain`, `write_file` |
| Add the TXT record Google gave me. | `add_dns_record` |
| Install WordPress with WooCommerce on shop.mydomain.com. | `install_wordpress` (checks first, then asks you) |
| Find a theme for the shop and use it. | `wordpress_addons` |
| Make a child theme with our colours and font. | `write_file`, `wordpress_addons` |
| Point mydomain.com at my Shopify shop, keep the email. | `connect_domain` (checks first, then asks you) |
| Send the newsletter every Monday morning. | `create_cron_job` (asks you first) |
| Why didn't last night's job run? | `list_cron_jobs`, `read_file` (the log in `cron-logs/`) |
| I pushed to main. Deploy it. | `deploy_git` |
| I deleted the wrong file. Put it back. | `list_trash`, `restore_file` |
