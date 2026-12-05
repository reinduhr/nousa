# 📆 nousa 📺
add your favorite shows and nousa will create an ical feed keeping you informed on upcoming episodes!

![nousa ui preview](https://github.com/reinduhr/nousa/blob/main/static/nousa.gif)

this is a tool with an easy to use UI which is accessible by a browser. you can search for tv shows and add them to a list. episode data is updated once a week. nousa adds one day to an episode's official air date due to worldwide availability.

## optional features
can be enabled by environment variables.
### email and ntfy notifications
get notified by application events.
### jellyfin integration
scan your jellyfin media server and present those shows on the recommendations page where you can easily add them to your list.
### sonarr integration
sync shows to sonarr.\
you can optionally pass a comma separated list of nousa list ids (e.g. "1,2") to the allowed list environment variable. all lists will be synced if you don't use this env var.

see .env.example for more information on environment variables\
container exposes port 5000\
mount path to data for database and logs is: /code/data\
the app runs as uid:gid 3333:3333 (nousa:nousa) by default

### running as a different user
the container starts as root, makes /code/data owned by the app user and then drops to that user. to pick the user, set:
 - `PUID` (default 3333) and `PGID` (default 3333), e.g. `PUID=1000` and `PGID=1000` to match your own user for a bind mounted data folder. `PUID=0` runs as root.

alternatively, start the container as a user directly with `docker run --user 1000:1000` or `user: "1000:1000"` in compose. the data folder must then already be writable by that user, e.g. a bind mounted folder owned by it.

docker.io/reinduhr/nousa:latest

## this project is using: 
 - show data: api.**tvmaze**.com
 - docker image: **python** 3.x-alpine
 - server: **uvicorn** (asgi web server)
 - web framework: **starlette** (lightweight asgi framework/toolkit)    
 - database: **sqlite**, **sqlalchemy**, **alembic**
 - template: **jinja**, **bootstrap**
