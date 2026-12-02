import numpy as np #Import numpy
import matplotlib.pyplot as plt #Import matplotlib

Data = np.load('TP1data.npz') #Récupération données depuis le fichier
x4 = Data['x4'] #Récupération des points de la valeur de x4
t4 = Data['t4'] #Récupération des points temporelles

print("Moment temporelle ordre 1: {}".format(x4.mean(axis = 1))) #Affichage valeur moyenne du signal de sortie
print("Moment temporelle ordre 2: {}".format(np.mean(x4**2, axis = 1))) #Affichage valeur variance du signal de sortie
print("Variance temporelle: {}".format(np.var(x4, axis = 1))) #Affichage valeur variance du signal de sortie

print("Moment statistique ordre 1: {}".format(x4.mean(axis = 0))) #Affichage valeur moyenne du signal de sortie
print("Moment statistique ordre 2: {}".format(np.mean(x4**2, axis = 0))) #Affichage variance statistique
print("Variance statistique: {}".format(np.var(x4, axis = 0))) #Affichage valeur variance du signal de sortie


fig, axs = plt.subplots(3, 2) #Création affichage objet avec 2 lignes
axs[0][0].plot(x4.mean(axis = 1)) #Tracé moment tempo ordre 1 x4
axs[0][0].set_ylabel("Moment ordre 1 tempo x4(t)") #Ajout titre axe y
axs[0][0].set_xlabel("Réalisation n°") #Ajout titre axe x
axs[1][0].plot(np.mean(x4**2, axis = 1)) #Tracé moment tempo ordre 2 x4
axs[1][0].set_ylabel("Moment ordre 2 tempo x4(t)") #Ajout titre axe y
axs[1][0].set_xlabel("Réalisation n°") #Ajout titre axe x
axs[2][0].plot(np.var(x4, axis = 1)) #Tracé variance tempo x4
axs[2][0].set_ylabel("Variance tempo x4(t)") #Ajout titre axe y
axs[2][0].set_xlabel("Réalisation n°") #Ajout titre axe x
axs[0][1].plot(t4, x4.mean(axis = 0)) #Tracé moment tempo ordre 1 x4
axs[0][1].set_ylabel("Moment ordre 1 stat x4(t)") #Ajout titre axe y
axs[0][1].set_xlabel("t (en s)") #Ajout titre axe x
axs[1][1].plot(t4, np.mean(x4**2, axis = 0)) #Tracé moment tempo ordre 2 x4
axs[1][1].set_ylabel("Moment ordre 2 stat x4(t)") #Ajout titre axe y
axs[1][1].set_xlabel("t (en s)") #Ajout titre axe x
axs[2][1].plot(t4, np.var(x4, axis = 0)) #Tracé variance tempo x4
axs[2][1].set_ylabel("Variance stat x4(t)") #Ajout titre axe y
axs[2][1].set_xlabel("t (en s)") #Ajout titre axe x
fig.suptitle("Tracé moment ordre 1, 2 et var tempo & stat x4") #Titre
plt.show() #Affichage

#On retrouve des résultats proches des valeurs de variance & moyenne attendues
#Q8 Signal stationnaire, ne dépend pas du temps
#Signal ergodique, les valeurs temporelles et statistiques sont très proches

