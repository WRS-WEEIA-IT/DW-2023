# EEIA's faculty day website - [LINK](https://dzienweeia.vercel.app)

## About the page

With the annual event that takes place in our university's faculty, we had an opportunity to create an informative website for both the students and newcomers.

## Tech stack

We have used:

- React
- Vite 3.0
- Typescript
- Firebase
- smtpJS
- Framer Motion
- SCSS
- SwiperJS

## Docker deployment

The Supabase variables must be provided at image build time because Vite embeds them in the static app:

```powershell
docker build `
  --build-arg VITE_SUPABASE_URL="https://your-project.supabase.co" `
  --build-arg VITE_SUPABASE_ANON_KEY="your-anon-key" `
  -t dw-2027 .
```

Setting them only when starting the container will not configure the frontend. Rebuild and redeploy the image after changing either value.
