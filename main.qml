import QtQuick 2.15
import QtQuick.Controls 2.15

ApplicationWindow {
    visible: true
    width: 800
    height: 480
    title: "Controle de Estoque Local - C++ & Qt"

    Column {
        anchors.centerIn: parent
        spacing: 20
        width: 400

        Text {
            text: "Totem de Estoque Local"
            font.pointSize: 22
            horizontalAlignment: Text.AlignHCenter
            width: parent.width
        }

        Text {
            text: "Produtos válidos para teste: A100, B200, C300"
            font.pointSize: 11
            color: "gray"
            horizontalAlignment: Text.AlignHCenter
            width: parent.width
        }

        TextField {
            id: inputID
            placeholderText: "Código do Produto (Ex: A100)"
            width: parent.width
        }

        TextField {
            id: inputQtd
            placeholderText: "Quantidade"
            width: parent.width
            validator: IntValidator { bottom: 1 }
        }

        Row {
            spacing: 10
            width: parent.width

            Button {
                text: "Registrar Entrada"
                width: 195
                onClicked: {
                    estoqueManager.processarMovimentacao(inputID.text, parseInt(inputQtd.text), "entrada")
                }
            }

            Button {
                text: "Registrar Saída"
                width: 195
                onClicked: {
                    estoqueManager.processarMovimentacao(inputID.text, parseInt(inputQtd.text), "saida")
                }
            }
        }

        Text {
            id: labelStatus
            text: estoqueManager.statusMessage
            color: text.startsWith("Erro") ? "red" : "green"
            font.bold: true
            horizontalAlignment: Text.AlignHCenter
            width: parent.width
            wrapMode: Text.Wrap
        }
    }
}
