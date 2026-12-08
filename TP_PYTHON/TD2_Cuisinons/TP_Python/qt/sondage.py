#!/usr/bin/env python3
#  pyuic5 sondage.ui-o  sondage_ui.py


import sys
from PyQt5 import QtWidgets 
from sondage_ui import Ui_Dialog

class MaClasseGenerale(QtWidgets.QDialog, Ui_Dialog):

    def __init__(self, parent=None):
        super().__init__(parent)

        # Configure l'interface utilisateur.
        self.setupUi(self)
        self.faitConnexions()
        self.show()

    def faitConnexions(self):
        """
        Ajouter des connexions sur le modèle de :

        self.monBouton.clicked.connect(self.maFonction)
        """
        self.pushButton.clicked.connect(self.babar)
        self.pushButton_2.clicked.connect(self.dumbo)

    """
    Ajouter vos fonctions connectées aux widgets, par exemple :

    def accept(self):
        print("OK, fin.")
    """

    def babar(self) :
        print("Yeah it is Babar the stronger!")

    def dumbo(self) :
        print("Yeah Dumbo Rocks!")

if __name__ == "__main__": 
    app = QtWidgets.QApplication(sys.argv) 
    dialog = MaClasseGenerale() 
    #dialog.show() 
    sys.exit(app.exec_())
