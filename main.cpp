#include <QGuiApplication>
#include <QQmlApplicationEngine>
#include <QQmlContext>
#include <QObject>
#include <QMap>
#include <QDebug>

// Estrutura para representar o produto na memória
struct Produto {
    QString nome;
    int saldo;
};

class EstoqueLocalManager : public QObject {
    Q_OBJECT
    Q_PROPERTY(QString statusMessage READ statusMessage NOTIFY statusChanged)

public:
    explicit EstoqueLocalManager(QObject *parent = nullptr) : QObject(parent), m_status("Aguardando operação...") {
        // Inicializa o estoque simulado em variáveis na memória
        m_estoque["A100"] = {"Parafuso Sextavado", 0};
        m_estoque["B200"] = {"Porca Autotravante", 0};
        m_estoque["C300"] = {"Arruela Lisa", 0};
    }

    QString statusMessage() const { return m_status; }

    // Função que o QML dispara ao clicar nos botões
    Q_INVOKABLE void processarMovimentacao(const QString &id, int qtd, const QString &tipo) {
        // Validações básicas
        if (id.isEmpty() || qtd <= 0) {
            setUpdateStatus("Erro: Código inválido ou quantidade zerada!");
            return;
        }

        // Verifica se o produto existe no mapa
        if (!m_estoque.contains(id)) {
            setUpdateStatus("Erro: Produto '" + id + "' não cadastrado!");
            return;
        }

        // Referência direta ao produto na memória
        Produto &prod = m_estoque[id];

        if (tipo == "entrada") {
            prod.saldo += qtd;
            setUpdateStatus(QString("Sucesso: %1 (%2) | Novo Saldo: %3")
                            .arg(prod.nome).arg(id).arg(prod.saldo));
        } 
        else if (tipo == "saida") {
            if (prod.saldo < qtd) {
                setUpdateStatus(QString("Erro: Estoque insuficiente! Saldo atual de %1 é %2")
                                .arg(prod.nome).arg(prod.saldo));
                return;
            }
            prod.saldo -= qtd;
            setUpdateStatus(QString("Sucesso: %1 (%2) | Novo Saldo: %3")
                            .arg(prod.nome).arg(id).arg(prod.saldo));
        }

        // Exibe o painel de depuração no terminal do VS Code / Raspberry
        imprimirEstoqueNoTerminal();
    }

signals:
    void statusChanged();

private:
    QString m_status;
    QMap<QString, Produto> m_estoque; // Nosso "Banco de dados" em memória

    void setUpdateStatus(const QString &newStatus) {
        if (m_status != newStatus) {
            m_status = newStatus;
            emit statusChanged(); // Atualiza o texto na tela do QML automaticamente
        }
    }

    void imprimirEstoqueNoTerminal() {
        qDebug() << "\n========================================";
        qDebug() << "------- ESTOQUE ATUAL EM MEMÓRIA -------";
        QMap<QString, Produto>::const_iterator i = m_estoque.constBegin();
        while (i != m_estoque.constEnd()) {
            qDebug() << "Código:" << i.key() 
                     << " | Item:" << QString("%1").arg(i.value().nome, -20) 
                     << " | Saldo:" << i.value().saldo;
            ++i;
        }
        qDebug() << "========================================\n";
    }
};

int main(int argc, char *argv[]) {
    QGuiApplication app(argc, argv);

    QQmlApplicationEngine engine;
    EstoqueLocalManager manager;

    // Registra a classe C++ dentro do contexto do QML com o novo nome
    engine.rootContext()->setContextProperty("estoqueManager", &manager);
    
    const QUrl url(QStringLiteral("qrc:/main.qml"));
    engine.load(url);

    return app.exec();
}

#include "main.moc"
