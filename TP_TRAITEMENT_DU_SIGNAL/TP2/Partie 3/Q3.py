import numpy as np #Numpy
import matplotlib.pyplot as plt #Matplotlib
import scipy #Scipy

Data = np.load("TP2data.npz") #Chargement des données
x2 = Data['x2'] #Récupération des pts x
t2 = Data['t2'] #Récupérations des pts y

rxx2 = [] #Création tableau de tableau pour contenir les corrélation
for sub_tab in x2: #Pour chaque sous tableau dans x2
    rxx2.append(scipy.signal.correlate(sub_tab, sub_tab, mode = 'same')) #Calcul de l'autocorrélation du sous tableau, et ajout

print("Tableau {} : {}".format(2, rxx2[2])) #Affichage test
t_auto_correl = np.linspace(-t2[-1]/2, t2[-1]/2, len(rxx2[2])) #Création abscisse pour l'autocorrélation
plt.figure() #Création objet figure
plt.plot(t_auto_correl, rxx2[2]) #Affichage de l'autocorrélation du sous tableau 2
plt.xlabel('t') #Titre axe x
plt.ylabel('rxx2_2(t)') #Titre axe y
plt.title('Affichage de l\'autocorrélation du sous tableau 2') #Titre
plt.show() #Affichage