# AM32 Offline Configurator

A Qt desktop application (`SerialPortConnector`) for configuring AM32 ESCs over a
serial passthrough connection, with support for offline editing and saving of
configuration files.

## Requirements

- **Qt 5.15** with the **Widgets**, **GUI**, and **SerialPort** modules
- A C++11 compiler (Clang on macOS, GCC/MSVC elsewhere)

### macOS (Homebrew)

```sh
brew install qt@5
```

`qt@5` is keg-only, so its tools are not on your `PATH` by default. The build
commands below call `qmake` by its full path. Qt 6 is **not** used here because
its `serialport` module is not shipped with the default Homebrew `qt` formula.

## Building

Do an out-of-source build so generated files stay out of the source tree:

```sh
mkdir -p build
cd build
/usr/local/opt/qt@5/bin/qmake ../SerialPortConnector.pro CONFIG+=sdk_no_version_check
make -j4
```

- `qmake` reads `SerialPortConnector.pro` and generates a `Makefile`.
- `CONFIG+=sdk_no_version_check` silences a harmless warning about the macOS SDK
  version being newer than what Qt 5.15 was tested against.
- On Apple Silicon, Homebrew installs to `/opt/homebrew`, so use
  `/opt/homebrew/opt/qt@5/bin/qmake` instead.

The result is a macOS app bundle at `build/SerialPortConnector.app`.

To rebuild from scratch, delete the `build/` directory and repeat, or run
`make clean` inside it.

## Running

Launch the app bundle:

```sh
open build/SerialPortConnector.app
```

Or run the binary directly to keep a terminal attached and see console
(`qInfo`) output:

```sh
build/SerialPortConnector.app/Contents/MacOS/SerialPortConnector
```

On first launch, macOS Gatekeeper may block the unsigned app. If so, right-click
the `.app` and choose **Open**, or run the binary form above.

Configuring an ESC requires it to be connected over a serial passthrough link;
the Settings tab can be inspected without hardware.
