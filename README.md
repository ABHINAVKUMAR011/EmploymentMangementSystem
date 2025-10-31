# Employee Management System (ASP.NET Core MVC + EF Core + SQL Server)

This project is a minimal Employee Management System using ASP.NET Core MVC, Entity Framework Core, and SQL Server (LocalDB by default).

Quick steps to run locally (Windows):

1. Open PowerShell in the project folder:

```powershell
cd "C:\Users\HP\OneDrive\Desktop\EmployeeManagementSystem"
```

2. Install required tools (if you don't have them already)

```powershell
# .NET SDK (install from https://dotnet.microsoft.com/download)
# dotnet-ef tool (used for migrations)
dotnet tool install --global dotnet-ef --version 9.0.0

# (optional) Docker, if you plan to build and run containers
# https://docs.docker.com/get-docker/

# (optional) Azure CLI, if you plan to deploy to Azure
# https://learn.microsoft.com/cli/azure/install-azure-cli
```

3. Restore, build and run locally (SQLite default):

```powershell
dotnet restore
dotnet build

# add a migration and create the SQLite DB file
dotnet ef migrations add InitialCreate
dotnet ef database update

dotnet run
```

4. Publish artifacts (release build):

```powershell
.
\publish.ps1
```
or
```powershell
dotnet publish -c Release -o ./publish
```

5. Run using Docker (optional)

```powershell
# build image
docker build -t ems:latest .

# run container (maps host 8080 to container 80)
docker run -p 8080:80 ems:latest

# or using docker-compose (persist sqlite file on host)
docker-compose up --build
```

Notes
- The project defaults to SQLite for easy local development (file `EmployeeManagementDb.sqlite`). For production use, switch to a server DB (Azure SQL or SQL Server) and set the connection string in your host environment (App Service connection strings or container environment variables).
- If you plan to deploy to Azure App Service, publish the `./publish` folder or build and push a container to Azure Container Registry.

Troubleshooting
- If migrations fail because old SQL Server migrations exist, backup and remove the `Migrations` folder and recreate migrations while the project uses SQLite (we already added guidance for this earlier in the README).

Support & next steps
- I added a `Dockerfile`, `docker-compose.yml`, and `publish.ps1` to help with publishing and containerization.
- If you want, I can add a GitHub Actions workflow to build and push a container or deploy to Azure App Service.


Notes and assumptions:
- Target framework: .NET 7.0. Adjust the `TargetFramework` in the .csproj if you need a different version.
- Minimal, scaffold-style views are included for CRUD operations.
- You may want to enable better error pages, authentication, paging, and input sanitization for production.

Next steps (optional): add unit tests, paging/filtering, and authentication.
