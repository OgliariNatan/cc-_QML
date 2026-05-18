import QtQuick 2.15
import QtQuick.Controls 2.15

ApplicationWindow {
    visible: true
    width: 800
    height: 480
    // Abre em tela cheia automática e sem bordas para o totem
    visibility: ApplicationWindow.FullScreen 

    Column {
        anchors.centerIn: parent
        spacing: 20
        width: 500 // Aumentado um pouco para caber os 3 botões lado a lado

        Text {
            text: "Totem de Estoque Local"
            font.pointSize: 24
            font.bold: true
            horizontalAlignment: Text.AlignHCenter
            width: parent.width
        }

        Text {
            text: "Produtos no Sistema: A100, B200, C300"
            font.pointSize: 12
            color: "gray"
            horizontalAlignment: Text.AlignHCenter
            width: parent.width
        }

        TextField {
            id: inputID
            placeholderText: "Código do Produto (Ex: A100)"
            width: parent.width
            font.pointSize: 14
        }

        TextField {
            id: inputQtd
            placeholderText: "Quantidade (Apenas para Entrada/Saída)"
            width: parent.width
            font.pointSize: 14
            validator: IntValidator { bottom: 1 }
        }

        // Linha com os 3 botões de ação
        Row {
            spacing: 10
            width: parent.width

            Button {
                text: "Registrar Entrada"
                width: 160
                onClicked: {
                    estoqueManager.processarMovimentacao(inputID.text, parseInt(inputQtd.text), "entrada")
                }
            }

            Button {
                text: "Registrar Saída"
                width: 160
                onClicked: {
                    estoqueManager.processarMovimentacao(inputID.text, parseInt(inputQtd.text), "saida")
                }
            }

            // NOVO BOTÃO: Consulta de estoque
            Button {
                text: "Consultar Estoque"
                width: 160
                contentItem: Text {
                    text: parent.text
                    color: "white"
                    horizontalAlignment: Text.AlignHCenter
                    verticalAlignment: Text.AlignVCenter
                    font.bold: true
                }
                background: Rectangle {
                    color: "#007BFF" // Azul padrão
                    radius: 4
                }
                onClicked: {
                    estoqueManager.consultarEstoque(inputID.text)
                }
            }
        }

        // Área de exibição de mensagens de sucesso ou erro
        Text {
            id: labelStatus
            text: estoqueManager.statusMessage
            // Define a cor do texto baseado no tipo de mensagem (Erro = Vermelho, Consulta = Azul, Sucesso = Verde)
            color: text.startsWith("Erro") ? "red" : (text.startsWith("Consulta") ? "#0056b3" : "green")
            font.bold: true
            font.pointSize: 14
            horizontalAlignment: Text.AlignHCenter
            width: parent.width
            wrapMode: Text.Wrap
        }
    }
}
