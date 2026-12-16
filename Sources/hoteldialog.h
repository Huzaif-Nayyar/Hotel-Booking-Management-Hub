#ifndef HOTELDIALOG_H
#define HOTELDIALOG_H

#include <QDialog>

namespace Ui {
class HotelDialog;
}

class HotelDialog : public QDialog
{
    Q_OBJECT

public:
    explicit HotelDialog(QWidget *parent = nullptr);
    ~HotelDialog();

    void setEditMode(int hotelID,
                     const QString &hotelName,
                     const QString &address,
                     const QString &city,
                     const QString &phone,
                     const QString &email);

private:
    Ui::HotelDialog *ui;
    bool editMode = false;
    int hotelID = -1;
};

#endif // HOTELDIALOG_H