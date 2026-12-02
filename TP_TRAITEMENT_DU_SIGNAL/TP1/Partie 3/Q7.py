import numpy as np #Import numpy
import matplotlib.pyplot as plt #Import matplotlib

Data = np.load('TP1data.npz') #Récupération données depuis le fichier
x3 = Data['x3'] #Récupération des points de la valeur de x3
t3 = Data['t3'] #Récupération des points temporelles

print("Moment temporelle ordre 1: {}".format(x3.mean(axis = 1))) #Affichage valeur moyenne du signal de sortie
print("Moment temporelle ordre 2: {}".format(np.mean(x3**2, axis = 1))) #Affichage valeur variance du signal de sortie
print("Variance temporelle: {}".format(np.var(x3, axis = 1))) #Affichage valeur variance du signal de sortie

print("Moment statistique ordre 1: {}".format(x3.mean(axis = 0))) #Affichage valeur moyenne du signal de sortie
print("Moment statistique ordre 2: {}".format(np.mean(x3**2, axis = 0))) #Affichage variance statistique
print("Variance statistique: {}".format(np.var(x3, axis = 0))) #Affichage valeur variance du signal de sortie


fig, axs = plt.subplots(3, 2) #Création affichage objet avec 2 lignes
axs[0][0].plot(x3.mean(axis = 1)) #Tracé moment tempo ordre 1 x3
axs[0][0].set_ylabel("Moment ordre 1 tempo x3(t)") #Ajout titre axe y
axs[0][0].set_xlabel("Réalisation n°") #Ajout titre axe x
axs[1][0].plot(np.mean(x3**2, axis = 1)) #Tracé moment tempo ordre 2 x3
axs[1][0].set_ylabel("Moment ordre 2 tempo x3(t)") #Ajout titre axe y
axs[1][0].set_xlabel("Réalisation n°") #Ajout titre axe x
axs[2][0].plot(np.var(x3, axis = 1)) #Tracé variance tempo x3
axs[2][0].set_ylabel("Variance tempo x3(t)") #Ajout titre axe y
axs[2][0].set_xlabel("Réalisation n°") #Ajout titre axe x
axs[0][1].plot(t3, x3.mean(axis = 0)) #Tracé moment tempo ordre 1 x3
axs[0][1].set_ylabel("Moment ordre 1 stat x3(t)") #Ajout titre axe y
axs[0][1].set_xlabel("t (en s)") #Ajout titre axe x
axs[1][1].plot(t3, np.mean(x3**2, axis = 0)) #Tracé moment tempo ordre 2 x3
axs[1][1].set_ylabel("Moment ordre 2 stat x3(t)") #Ajout titre axe y
axs[1][1].set_xlabel("t (en s)") #Ajout titre axe x
axs[2][1].plot(t3, np.var(x3, axis = 0)) #Tracé variance tempo x3
axs[2][1].set_ylabel("Variance stat x3(t)") #Ajout titre axe y
axs[2][1].set_xlabel("t (en s)") #Ajout titre axe x
fig.suptitle("Tracé moment ordre 1, 2 et var tempo & stat x3") #Titre
plt.show() #Affichage

#On retrouve des résultats proches des valeurs de variance & moyenne attendues
#Q8 Signal stationnaire, ne dépend pas du temps
#Signal ergodique, les valeurs temporelles et statistiques sont très proches

