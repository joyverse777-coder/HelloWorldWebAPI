
# Stage 1: Build
FROM mcr.microsoft.com/dotnet/sdk:8.0 AS build
WORKDIR /src

COPY ["SatishAPI.csproj", "SatishAPI/"]
RUN dotnet restore "SatishAPI/SatishAPI.csproj"

COPY . .
WORKDIR /src/HelloWorldWebAPI

RUN dotnet publish "SatishAPI.csproj" \
    -c Release \
    -o /app/publish \
    /p:UseAppHost=false

# Stage 2: Runtime
FROM mcr.microsoft.com/dotnet/aspnet:8.0 AS final
WORKDIR /app

COPY --from=build /app/publish .

ENV ASPNETCORE_URLS=http://+:8080

EXPOSE 8080

ENTRYPOINT ["dotnet", "SatishAPI.dll"]
