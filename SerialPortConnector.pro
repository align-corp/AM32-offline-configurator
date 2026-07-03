QT += core gui
QT += widgets
QT += serialport

CONFIG += c++11

CONFIG += release

CONFIG(release, debug|release) {
    CONFIG += static
}

# macOS: Qt 5.15's mkspec links the legacy AGL framework, which Apple removed
# from recent SDKs (linker fails with "framework 'AGL' not found"). Drop it and
# silence the newer-SDK-than-Qt-was-tested-with warning.
macx {
    CONFIG += sdk_no_version_check
    QMAKE_LIBS_OPENGL = -framework OpenGL
}

# The following define makes your compiler emit warnings if you use
# any Qt feature that has been marked deprecated (the exact warnings
# depend on your compiler). Please consult the documentation of the
# deprecated API in order to know how to port your code away from it.
DEFINES += QT_DEPRECATED_WARNINGS

# You can also make your code fail to compile if it uses deprecated APIs.
# In order to do so, uncomment the following line.
# You can also select to disable deprecated APIs only up to a certain version of Qt.
#DEFINES += QT_DISABLE_DEPRECATED_BEFORE=0x060000    # disables all the APIs deprecated before Qt 6.0.0

SOURCES += \
    BF_ROOTLOADER.cpp \
    bluejaymelody.cpp \
    fourwayif.cpp \
    main.cpp \
    music.cpp \
    widget.cpp

HEADERS += \
    BF_ROOTLOADER.h \
    bluejaymelody.h \
    defaults.h \
    fourwayif.h \
    music.h \
    widget.h

FORMS += \
    widget.ui

# Default rules for deployment.
qnx: target.path = /tmp/$${TARGET}/bin
else: unix:!android: target.path = /opt/$${TARGET}/bin
!isEmpty(target.path): INSTALLS += target


