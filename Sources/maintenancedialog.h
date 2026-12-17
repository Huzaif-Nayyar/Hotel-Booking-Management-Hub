
#ifndef MAINTENANCEDIALOG_H
#define MAINTENANCEDIALOG_H

#include <QDialog>
#include <QString>

namespace Ui {
class MaintenanceDialog;
}

class MaintenanceDialog : public QDialog
{
    Q_OBJECT

public:
    explicit MaintenanceDialog(QWidget *parent = nullptr);
    ~MaintenanceDialog();

    void setEditMode(int maintenanceID,
                     int hotelID,
                     int roomNumber,
                     const QString &description,
                     const QString &date,
                     const QString &status);

private:
    Ui::MaintenanceDialog *ui;
    bool editMode = false;
    int maintenanceID = -1;
};

#endif // MAINTENANCEDIALOG_H
