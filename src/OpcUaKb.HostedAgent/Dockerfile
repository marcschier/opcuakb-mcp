FROM mcr.microsoft.com/dotnet/sdk:11.0.101-alpine3.24@sha256:92a0af16d2c12d44bcbac29e985153764654e7242a42f3627cb5e03aa0a71a73 AS build
WORKDIR /src
COPY . .
RUN dotnet restore
RUN dotnet publish -c Release -f net10.0 --no-restore -o /app

FROM mcr.microsoft.com/dotnet/aspnet:10.0.16-alpine3.24@sha256:9dd98219c969bce690111b002347724bbcb903c4604ec3bd09b452ed640b816a AS final
WORKDIR /app
COPY --from=build /app .
EXPOSE 8088
ENTRYPOINT ["dotnet", "OpcUaKb.HostedAgent.dll"]
