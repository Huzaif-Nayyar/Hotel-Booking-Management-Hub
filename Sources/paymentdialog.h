
#ifndef PAYMENTDIALOG_H
#define PAYMENTDIALOG_H

#include <QDialog>
#include <QString>

namespace Ui {
class PaymentDialog;
}

class PaymentDialog : public QDialog
{
    Q_OBJECT

public:
    explicit PaymentDialog(QWidget *parent = nullptr);
    ~PaymentDialog();

    void setEditMode(int paymentID,
                     int bookingID,
                     const QString &date,
                     const QString &amount,
                     const QString &method);

private:
    Ui::PaymentDialog *ui;
    bool editMode = false;
    int paymentID = -1;
};

#endif // PAYMENTDIALOG_H
