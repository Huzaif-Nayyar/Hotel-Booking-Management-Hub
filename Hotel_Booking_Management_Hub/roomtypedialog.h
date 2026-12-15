
#ifndef ROOMTYPEDIALOG_H
#define ROOMTYPEDIALOG_H

#include <QDialog>
#include <QString>

namespace Ui {
class RoomTypeDialog;
}

class RoomTypeDialog : public QDialog
{
    Q_OBJECT

public:
    explicit RoomTypeDialog(QWidget *parent = nullptr);
    ~RoomTypeDialog();
    void setEditMode(int typeID,
                     const QString &roomTypeName,
                     const QString &price,
                     const QString &capacity);

private:
    Ui::RoomTypeDialog *ui;
    bool editMode = false;
    int typeID = -1;
};

#endif // ROOMTYPEDIALOG_H
