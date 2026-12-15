
#ifndef GUESTDIALOG_H
#define GUESTDIALOG_H

#include <QDialog>
#include <QString>

namespace Ui {
class GuestDialog;
}

class GuestDialog : public QDialog
{
    Q_OBJECT

public:
    explicit GuestDialog(QWidget *parent = nullptr);
    ~GuestDialog();

    void setEditMode(int guestID,
                     const QString &firstName,
                     const QString &lastName,
                     const QString &email,
                     const QString &phone,
                     const QString &cnic);

private:
    Ui::GuestDialog *ui;
    bool editMode = false;
    int guestID = -1;
};

#endif // GUESTDIALOG_H
