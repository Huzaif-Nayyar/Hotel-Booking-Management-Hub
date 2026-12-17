
#ifndef STAFFDIALOG_H
#define STAFFDIALOG_H

#include <QDialog>
#include <QString>

namespace Ui {
class StaffDialog;
}

class StaffDialog : public QDialog
{
    Q_OBJECT

public:
    explicit StaffDialog(QWidget *parent = nullptr);
    ~StaffDialog();

    void setEditMode(int staffID,
                     const QString &firstName,
                     const QString &lastName,
                     int hotelID,
                     const QString &role,
                     const QString &email,
                     const QString &username);

private:
    Ui::StaffDialog *ui;
    bool editMode = false;
    int staffID = -1;
};

#endif // STAFFDIALOG_H
