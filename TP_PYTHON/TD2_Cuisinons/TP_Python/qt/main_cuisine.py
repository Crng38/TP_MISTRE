#!/usr/bin/env python3
#  pyuic5 sondage.ui-o  sondage_ui.py


import sys
from PyQt5 import QtWidgets
from cuisine import Ui_Dialog
import pandas as pd


df = pd.read_csv("CUISINE.IDX", sep='\t', encoding = 'ISO-8859-1', 
                 header = None,
                 names = ['numéro', 'nom','ligne', 'début', 'fin', 'catégorie', 'fichier_base', 'que_dalle']) 

"""
Ouvre cuisine.txt, création d'une ligne avec séparation des données par tabulation
encodage ISO
Pas de header
Nom de chaque colonnes pour le fichier
"""

class MaClasseGenerale(QtWidgets.QDialog, Ui_Dialog):

    #Attributs
    liste = []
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
        #self.pushButton.clicked.connect(self.babar)
        #self.pushButton_2.clicked.connect(self.dumbo)
        self.tabWidget.currentChanged.connect(self.get_current_tab) #Connection évennement changement de fenetre vers finction
        self.liste = []
        for ele in df["nom"]: #Pour chaque nom de fichier
            ele_buff = ele.replace("/", "") #Récupération élément sans /
            if ele_buff not in self.liste: #Si n'existe pas déjà dans liste fichier*
                self.liste.append(ele_buff) #Ajout de l'élément sans le /
        self.listWidget.addItems(self.liste) #Ajout liste dans catégorie

        self.liste = []
        for ele in df["catégorie"]: #Pour chaque nom de fichier
            ele_buff = ele.replace("/", "") #Récupération élément sans /
            if ele_buff not in self.liste: #Si n'existe pas déjà dans liste fichier*
                self.liste.append(ele_buff) #Ajout de l'élément sans le /
        self.listWidget_2.addItems(self.liste) #Ajout liste dans catégorie

    """
    Ajouter vos fonctions connectées aux widgets, par exemple :

    def accept(self):
        print("OK, fin.")
    """

    def babar(self) :
        print("Yeah it is Babar the stronger!")

    def dumbo(self) :
        print("Yeah Dumbo Rocks!")
    
    def get_current_tab(self, index): #fonction pour détecter l'indice de la fenetre
        print("Type : {}".format(type(index))) 
        

if __name__ == "__main__": 
    print("Hello World!")
    print(df.head(5))
    app = QtWidgets.QApplication(sys.argv) 
    dialog = MaClasseGenerale() 
    dialog.show() 
    sys.exit(app.exec_())
