# Build & chay ASP.NET Core MVC (net8.0) trong container
FROM mcr.microsoft.com/dotnet/sdk:8.0 AS build
WORKDIR /src
COPY Baithi.csproj .
RUN dotnet restore
COPY . .
RUN dotnet publish -c Release -o /app/publish

FROM mcr.microsoft.com/dotnet/aspnet:8.0
WORKDIR /app
COPY --from=build /app/publish .
# Host (Render...) truyen cong qua bien PORT, mac dinh 8080
ENV PORT=8080
EXPOSE 8080
CMD ["sh", "-c", "dotnet Baithi.dll --urls http://0.0.0.0:${PORT}"]
