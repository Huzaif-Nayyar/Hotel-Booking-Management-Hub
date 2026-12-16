
#ifndef ROOMDIALOG_H
#define ROOMDIALOG_H

#include <QDialog>
#include <QString>

namespace Ui {
class RoomDialog;
}

class RoomDialog : public QDialog
{
    Q_OBJECT

public:
    explicit RoomDialog(QWidget *parent = nullptr);
    ~RoomDialog();

    void setEditMode(const QString &roomNumber,
                     const QString &floorNumber,
                     int hotelID,
                     int typeID,
                     const QString &status);

private:
    Ui::RoomDialog *ui;
    bool editMode = false;
};

#endif // ROOMDIALOG_H
