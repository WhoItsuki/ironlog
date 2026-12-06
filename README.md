# Ironlog

A mobile web app for logging your workouts: a daily check-in for each training day, custom routines and colours, a GitHub-style grid of squares on your profile, progress charts for every exercise, and bodyweight tracking.

## What's in this folder

| File | What it does |
| --- | --- |
| `index.html` | The whole app |
| `config.js` | Your Supabase project URL and anon key |
| `supabase.sql` | Creates the database table and its security rules |
| `sw.js` | Lets the app open without a signal |
| `manifest.json`, `icon.png` | Home-screen name and icon |

## 1. Set up Supabase (free)

1. Create a free account at https://supabase.com and click **New project**. Pick a region close to you, such as Singapore.
2. Open **SQL Editor → New query**, paste everything in `supabase.sql`, and click **Run**.
3. Open **Authentication → Sign In / Providers → Email** and turn **off** "Confirm email". Ironlog signs people in with a username and password. Behind the scenes it makes an email address from the username, so a confirmation email would never arrive.
4. Open **Project Settings → API** and copy the **Project URL** and the **anon public** key into `config.js`:

```js
window.IRONLOG_CONFIG = {
  supabaseUrl: "https://abcdefgh.supabase.co",
  supabaseAnonKey: "eyJhbGciOi..."
};
```

The anon key is designed to be public. What protects your data is the row-level security in `supabase.sql`: each signed-in user can read and change only their own rows. Never put the `service_role` key in this file.

If `config.js` is left empty, the app still works, but accounts and workouts stay in the browser of the phone they were made on.

## 2. Host it on GitHub Pages (free)

1. Create a GitHub repository, for example `ironlog`, and push these files to it.
2. In the repository, open **Settings → Pages**. Under **Build and deployment**, choose **Deploy from a branch**, then pick `main` and `/ (root)`.
3. After a minute, the app is live at `https://<your-username>.github.io/ironlog/`.

Netlify, Vercel and Cloudflare Pages also work. Upload the folder as it is: there is no build step.

## 3. Install it on an iPhone

Open the link in **Safari**, tap **Share → Add to Home Screen**, then **Add**. Ironlog opens full screen with its own icon.

## Updating the app

Edit the files and push them again. Phones pick up the new version the next time the app is opened with a connection. If you change files the app needs to work offline, bump `CACHE` in `sw.js` (for example `ironlog-v2`).
