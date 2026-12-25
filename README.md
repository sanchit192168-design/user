# Arpan Enterprises

Static website. Deploy with GitHub Pages:

1. Create a repository on GitHub and upload ALL files in this folder (index.html, 404.html, .nojekyll, README.md) to the root.
2. Repository Settings > Pages > Source: "Deploy from a branch" > Branch: main, folder: / (root) > Save.
3. Wait 1-2 minutes, then open https://YOUR-USERNAME.github.io/REPO-NAME/

## UPI payments
Run `upi_payments_setup.sql` once in the Supabase SQL editor (project khgicasklidgfmawgyql). The store (UPI checkout) and the admin panel (UPI payments page) both use it.

## Products, categories and minimum cart value
Products and categories come only from Supabase; add or edit them in the admin panel.
Run `minimum_cart_value.sql` once, then set the amount in Admin > Minimum cart value.

## Wallet removed
Run `remove_wallet.sql` once to switch off the wallet functions. `delivery_setup.sql` is only needed if delivery settings are not set up yet.
