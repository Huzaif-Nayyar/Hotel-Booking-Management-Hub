
#ifndef BOOKINGDIALOG_H
#define BOOKINGDIALOG_H

#include <QDialog>
#include <QString>

namespace Ui {
class BookingDialog;
}

class BookingDialog : public QDialog
{
    Q_OBJECT

public:
    explicit BookingDialog(QWidget *parent = nullptr);
    ~BookingDialog();

    void setEditMode(int bookingID,
                     int guestID,
                     int roomNumber,
                     int staffID,
                     const QString &checkIn,
                     const QString &checkOut);


private:
    Ui::BookingDialog *ui;
    bool editMode = false;
    int bookingID = -1;
    QString bookingStatus = "Confirmed";

};

#endif // BOOKINGDIALOG_H
