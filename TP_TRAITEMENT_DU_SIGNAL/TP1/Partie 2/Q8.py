import numpy as np #Import numpy
import matplotlib.pyplot as plt #Import matplotlib

Data = np.load('TP1data.npz') #Récupération données depuis le fichier
t2 = Data['t2'] #Récupération des points temporelles
phi = Data['phi'] #Récupération des points du paramètre phi
x2 = Data['x2'] #Récupération des points de la valeur de x2

x2_moment_stat_ordre_1 = x2.mean(axis = 0) #Calcul des moments statistiques d'ordre 1 de x
x2_moment_stat_ordre_2 = x2.var(axis = 0) #Calcul des moments statistiques d'ordre 2 de x

print("Moment statistique ordre 1 signal de sortie: {}".format(x2.mean(axis = 0))) #Affichage valeur moyenne du signal de sortie
print("Moment statistique ordre 2 signal de sortie: {}".format(x2.var(axis = 0))) #Affichage valeur moyenne du signal de sortie

fig, axs = plt.subplots(2,1) #Création objet avec 2 lignes pour affichage
axs[0].plot(t2, x2_moment_stat_ordre_1) #Tracé moment stat ordre 1 signal x1
axs[0].set_ylabel("Espérance x(t)}") #Ajout titre axe y

axs[1].plot(t2, x2_moment_stat_ordre_2) #Tracé moment stat ordre 2 signal x1
axs[1].set_ylabel("Variance x(t)}") #Ajout titre axe y
axs[1].set_xlabel("t (en s)") #Ajout titre axe x

fig.suptitle("Tracé espérance et variance de x en fonction du temps") #Affichage
plt.show() #Affichage

#Page 102 du cours, en théorie: 
#Moyenne de chaque échantillons oscillant autour de 0
#Pour chaque instant, la valeur de la variance est proche de la puissance précédente

#Q9, procédé stationnaire, les valeurs moyennes ne semble pas donner de tendance en fonction du temps
#Q9, procédé ergodique car variance et espérance temporelles et statistiques sont très proches



