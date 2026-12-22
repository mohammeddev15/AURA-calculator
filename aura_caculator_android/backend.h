#ifndef BACKEND_H
#define BACKEND_H

#include <QObject>
#include <QVector>
#include <QNetworkAccessManager>
#include <QNetworkReply>
#include <QJsonDocument>
#include <QJsonObject>
#include <QJsonArray>
#include <QDateTime>
#include <QTimer>


class Backend : public QObject
{
    Q_OBJECT

    Q_PROPERTY(int chat READ  chat NOTIFY chatChanged)
    Q_PROPERTY(int loading READ loading  NOTIFY loadingChanged )
    Q_PROPERTY(QString players READ players  NOTIFY playersChanged )
    Q_PROPERTY(int aura READ aura  NOTIFY auraChanged )
    Q_PROPERTY(QString player_name READ player_name  NOTIFY player_nameChanged )
    Q_PROPERTY(QString full_name READ full_name  NOTIFY full_nameChanged )
    Q_PROPERTY(int error READ error  NOTIFY errorChanged )


public:
    explicit Backend(QObject *parent = nullptr);

    Q_INVOKABLE void chatai (QString message);
    int chat ()const;
    int loading()const;
    QString players ()const;
    QString player_name ()const;
    int aura ()const;
    QString full_name()const;
    int error()const;
    QString base = "your firebase link";
    Q_INVOKABLE void show_list();
    Q_INVOKABLE void lougIn(QString player_name1, QString full_name1);

signals:
    void systemPromptsChanged();
    void chatChanged();
    void loadingChanged();
    void playersChanged();
    void auraChanged();
    void player_nameChanged();
    void full_nameChanged();
    void errorChanged();

private:

    void save_aura();
    int m_chat=0;
    QNetworkAccessManager *net;
    QString lastMsg;
    void sendToCerebras();
    void sendToMistral();
    QString systemPrompt;
    int m_loading=1;
    QString m_players;
    int m_aura=0;
    QString m_player_name;
    QString m_full_name;
    int m_error=0;
    //QNetworkAccessManager *net;

};

#endif // BACKEND_H
