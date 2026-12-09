FROM mcr.microsoft.com/dotnet/sdk:11.0 AS development
WORKDIR /app
COPY TrackingJournal.Payment.Api.csproj ./
RUN dotnet restore TrackingJournal.Payment.Api.csproj
COPY . ./
ENV ASPNETCORE_URLS=http://+:8080
EXPOSE 8080
CMD ["dotnet", "watch", "--no-hot-reload", "run", "--no-launch-profile"]

FROM development AS build
RUN dotnet publish TrackingJournal.Payment.Api.csproj -c Release -o /out

FROM mcr.microsoft.com/dotnet/aspnet:11.0 AS runtime
WORKDIR /app
COPY --from=build /out ./
ENV ASPNETCORE_URLS=http://+:8080
EXPOSE 8080
USER $APP_UID
ENTRYPOINT ["dotnet", "TrackingJournal.Payment.Api.dll"]
