# Tracking Journal Payment API

ASP.NET Core Web API starter targeting .NET 11. It currently exposes only
`GET /health`; it does not yet create payments or connect to a provider.

## Development with Docker

From this directory:

```powershell
docker compose up --build
```

Open `http://localhost:8082/health`. Source files are mounted into the
container; `dotnet watch` recompiles and restarts the application when they
change. Build output is stored in Docker volumes. Changes to the Dockerfile
require another `docker compose up --build`.

This Compose project runs separately from the root Tracking Journal Compose
stack. It is not connected to the existing API or deployed to Amvera.
The host port binds to localhost and is not a public webhook address.

## Development without Docker

Install the .NET 11 SDK, then:

```powershell
dotnet watch run
```

The generated HTTP launch profile listens on `http://localhost:5077`.

## Production

The Dockerfile's default final stage publishes the application and runs it
using the ASP.NET runtime rather than `dotnet watch`. The Compose file above
is for development only. Provider credentials and public HTTPS webhook routing
must be configured when payment integration is implemented.
