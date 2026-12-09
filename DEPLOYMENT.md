# Deployment quick guide

1. Complete and test cloud CRUD first; do not publish a page that claims cloud sync before it works.
2. Push the project folder to a private or public GitHub repository as appropriate.
3. Import the repository into Vercel or Netlify.
4. If the final implementation uses build-time environment variables, configure only the public `SUPABASE_URL` and `SUPABASE_ANON_KEY`/publishable key. A browser app may expose these public values only when RLS is correctly enabled.
5. Add the deployed domain to Supabase Authentication → URL Configuration → Site URL and Redirect URLs.
6. Deploy and test sign-up, email confirmation, sign-in, refresh, CRUD, logout, and RLS isolation on the deployed domain.
7. Record the live URL only after the deployed tests pass.

Never configure the service-role key in client-side environment variables.
