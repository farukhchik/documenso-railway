# Documenso image for Railway
#
# Pin a specific stable tag for reproducible deploys. Check the latest release
# at https://github.com/documenso/documenso/releases (and Docker Hub tags) and
# bump as needed.
FROM documenso/documenso:latest

# Documenso (Next.js) listens on PORT (default 3000).
# On Railway we set PORT via a variable so it binds to the assigned port.
EXPOSE 3000
