#include <QtWidgets>
#include <QtQuick>
#include <stdio.h>
#include <magic.h>
#include <string>

using namespace std;

QWidget * window;
QVBoxLayout * layout;

QString fileName;

hoedown_renderer * renderer;

magic_t my_mimetype_reader;

char * read_entire_file(const char * path) {
    FILE* f = fopen(path, "rb");
    if(!f){ exit(1); }

    fseek(f, 0, SEEK_END);
    int flen = ftell(f);
    rewind(f);
    char * fstr = malloc(flen+1);
    fstr[flen] = '\00';
    fread(fstr, flen, sizeof(char), f);

    fclose(f);

    return fstr;
}


void do_markdown(const char * source) {

}


void short_cuts() {
    QShortcut *shortcut = new QShortcut(QKeySequence("Ctrl+O"), window);

    QObject::connect(shortcut, &QShortcut::activated, []() -> void {
        qDebug() << "Open called";
        fileName = QFileDialog::getOpenFileName(nullptr,
                                                "Open File",
                                                "",
                                                "All Files (*)"
        );

        auto mime = string(magic_file(my_mimetype_reader, fileName.toStdString().c_str()));

        if (mime != "text/plain") { puts(mime.c_str()); }

        if (fileName.right(4) == ".qml") {
            QQuickView * quickView = new QQuickView();
            quickView->setSource(QUrl(fileName));
            quickView->setResizeMode(QQuickView::SizeRootObjectToView);

            QWidget * container = QWidget::createWindowContainer(quickView, window);
            container->setMinimumSize(400, 300);
            container->setMaximumSize(800, 600);

            layout->addWidget(container);
        } else
        if (fileName.right(3) == ".md") {
            char * source = read_entire_file(fileName);
            do_markdown(source);
            free(source);
        }
    });
}

int main(int argc, char **argv) {
    QApplication app(argc, argv);

    my_mimetype_reader = magic_open(MAGIC_MIME_TYPE);
    if (magic_load(my_mimetype_reader, NULL) == -1) { return 1; }

    window = new QWidget();
    window->resize(800, 600);
    window->setWindowTitle("gBase");
    window->show();

    layout = new QVBoxLayout(window);

    short_cuts();

    return app.exec();
}
