FROM mcr.microsoft.com/dotnet/sdk:11.0.101@sha256:d50f6bd1a60bcc7a16eb0ea542e5663a7ddba5308a35f106c53e5c4465873831 AS build
WORKDIR /src
COPY global.json Directory.Build.props version.json ./
COPY src/OpcUaKb.Pipeline/OpcUaKb.Pipeline.csproj src/OpcUaKb.Pipeline/
RUN dotnet restore src/OpcUaKb.Pipeline/OpcUaKb.Pipeline.csproj
COPY src/OpcUaKb.Pipeline/ src/OpcUaKb.Pipeline/
RUN dotnet publish src/OpcUaKb.Pipeline/OpcUaKb.Pipeline.csproj -c Release -f net10.0 --no-restore -o /app

FROM mcr.microsoft.com/dotnet/runtime:10.0.16@sha256:5248d1fe87c7a74753b99db96a1509850cd22329285e614a2b58a21956ab785d
WORKDIR /app
COPY --from=build /app .
ENTRYPOINT ["dotnet", "OpcUaKb.Pipeline.dll"]
