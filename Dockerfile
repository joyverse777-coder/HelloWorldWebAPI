# Stage 1: Build
FROM mcr.microsoft.com/dotnet/sdk:8.0 AS build
WORKDIR /src

# Copy project file and restore
COPY ["SatishAPI.csproj", "SatishAPI.csproj"]
RUN dotnet restore "SatishAPI.csproj"

# Copy everything else
COPY . .

# Build and Publish
RUN dotnet publish "SatishAPI.csproj" \
    -c Release \
    -o /app/publish \
    --self-contained false \
    /p:UseAppHost=false

# Stage 2: Runtime
FROM mcr.microsoft.com/dotnet/aspnet:8.0 AS final
WORKDIR /app

COPY --from=build /app/publish .

ENV ASPNETCORE_URLS=http://+:8080

EXPOSE 8080
ENTRYPOINT ["dotnet", "SatishAPI.dll"]
