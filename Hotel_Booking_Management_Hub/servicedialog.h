
#ifndef SERVICEDIALOG_H
#define SERVICEDIALOG_H

#include <QDialog>
#include <QString>

namespace Ui {
class ServiceDialog;
}

class ServiceDialog : public QDialog
{
    Q_OBJECT

public:
    explicit ServiceDialog(QWidget *parent = nullptr);
    ~ServiceDialog();

    void setEditMode(int serviceID,
                     const QString &serviceName,
                     const QString &price);

private:
    Ui::ServiceDialog *ui;
    bool editMode = false;
    int serviceID = -1;
};

#endif // SERVICEDIALOG_H
