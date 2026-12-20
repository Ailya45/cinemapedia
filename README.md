# cinemapedia

# Dev

1. Copiar el .env.template y renombrarlo a .env
2. Cambiar las variables de entorno (TheMovieDB)
3. Cambios en la entidad, hay que ejecutar el comando:

```
    flutter pub run build_runner build
```

# Prod

Para cambiar el nombre de la aplicacion

```
dart run change_app_package_name:main com.bermyssantana.cinemapedia
```

Para cambiar el icono de la aplicacion

```
dart run flutter_launcher_icons
```

Para cambiar el splash screen

```
dart run flutter_native_splash:create
```

Android AAB

```
flutter build appbundle
```
