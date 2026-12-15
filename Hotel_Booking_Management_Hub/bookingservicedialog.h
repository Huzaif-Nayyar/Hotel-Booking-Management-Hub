
#ifndef BOOKINGSERVICEDIALOG_H
#define BOOKINGSERVICEDIALOG_H

#include <QDialog>
#include <QString>

namespace Ui {
class BookingServiceDialog;
}

class BookingServiceDialog : public QDialog
{
    Q_OBJECT

public:
    explicit BookingServiceDialog(QWidget *parent = nullptr);
    ~BookingServiceDialog();

    void setEditMode(int bookingServiceID,
                     const QString &booking,
                     const QString &service,
                     int quantity);

private:
    Ui::BookingServiceDialog *ui;
    bool editMode = false;
    int bookingServiceID = -1;
};

#endif // BOOKINGSERVICEDIALOG_H
