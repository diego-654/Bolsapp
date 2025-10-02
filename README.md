# sab-bolsapp

Flutter 3.16.8

## Compilar android

```bash
flutter build apk --release
```

## Compilar ios

```bash
flutter build ios --release
```

## Compilar web

```bash
flutter build web --release
```

## Produccion Android

1. Insertar el androidsabkey2022.jks en la carpeta /android

2. Crear archivo key.properties

```bash
cp ./android/key.properties.example ./android/key.properties
```

3. Asignar los valores del archivo key.properties

```bash
storePassword=
keyPassword=
keyAlias=
storeFile=../androidsabkey2022.jks
```

4. Configurar versionCode y versionName en el archivo android/app/build.gradle

```bash
versionCode 4
versionName "2.0"
```

4. Generar AAB

```bash
flutter build appbundle
```

## Produccion Ios

1. Compilar para ios

```bash
flutter build ios --release
```

2. Abrir Xcode
3. Configurar Version y Build
4. Product > Archive