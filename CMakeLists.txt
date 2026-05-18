cmake_minimum_required(VERSION 3.16)

# Nome do projeto e definição do C++17
project(EstoqueLocalApp VERSION 1.0 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

# Habilita o processamento automático de arquivos do framework Qt
set(CMAKE_AUTOMOC ON)
set(CMAKE_AUTORCC ON)
set(CMAKE_AUTOUIC ON)

# Procura as bibliotecas do Qt5 necessárias para a interface gráfica local
find_package(Qt5 COMPONENTS Gui Qml Quick REQUIRED)

# Compila o arquivo de recursos que embute o main.qml dentro do executável final
qt5_add_resources(RESOURCES recursos.qrc)

# Define o executável e aponta os arquivos de origem do projeto
add_executable(EstoqueLocalApp
    main.cpp
    ${RESOURCES}
)

# Vincula as bibliotecas do Qt ao nosso executável
target_link_libraries(EstoqueLocalApp PRIVATE
    Qt5::Gui
    Qt5::Qml
    Qt5::Quick
)
