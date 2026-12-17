QT += widgets sql

CONFIG += c++17

# You can make your code fail to compile if it uses deprecated APIs.
# In order to do so, uncomment the following line.
#DEFINES += QT_DISABLE_DEPRECATED_BEFORE=0x060000    # disables all the APIs deprecated before Qt 6.0.0


SOURCES += \
    bookingdialog.cpp \
    bookingservicedialog.cpp \
    guestdialog.cpp \
    hoteldialog.cpp \
    main.cpp \
    maintenancedialog.cpp \
    mainwindow.cpp \
    paymentdialog.cpp \
    roomdialog.cpp \
    roomtypedialog.cpp \
    servicedialog.cpp \
    staffdialog.cpp

HEADERS += \
    bookingdialog.h \
    bookingservicedialog.h \
    guestdialog.h \
    hoteldialog.h \
    maintenancedialog.h \
    mainwindow.h \
    paymentdialog.h \
    roomdialog.h \
    roomtypedialog.h \
    servicedialog.h \
    staffdialog.h

FORMS += \
    bookingdialog.ui \
    bookingservicedialog.ui \
    guestdialog.ui \
    hoteldialog.ui \
    maintenancedialog.ui \
    mainwindow.ui \
    paymentdialog.ui \
    roomdialog.ui \
    roomtypedialog.ui \
    servicedialog.ui \
    staffdialog.ui

# Default rules for deployment.
qnx: target.path = /tmp/$${TARGET}/bin
else: unix:!android: target.path = /opt/$${TARGET}/bin
!isEmpty(target.path): INSTALLS += target
