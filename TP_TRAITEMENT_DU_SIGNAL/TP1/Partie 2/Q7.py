import numpy as np #Import numpy
import matplotlib.pyplot as plt #Import matplotlib

Data = np.load('TP1data.npz') #Récupération données depuis le fichier
t2 = Data['t2'] #Récupération des points temporelles
phi = Data['phi'] #Récupération des points du paramètre phi
x2 = Data['x2'] #Récupération des points de la valeur de x2

x2_moment_temp_ordre_1 = x2.mean(axis = 1) #Calcul moments temporelle d'ordre 1 de x
x2_moment_temp_ordre_2 = x2.var(axis = 1) #Calcul moments temporelle d'ordre 2 de x

print("Moment temporel ordre 1 signal de sortie: {}".format(x2_moment_temp_ordre_1)) #Affichage valeur temporelle du signal de sortie
print("Moment temporel ordre 2 signal de sortie: {}".format(x2_moment_temp_ordre_2)) #Affichage puissance du signal de sortie

fig, axs = plt.subplots(2,1) #Création objet avec 2 lignes pour affichage
axs[0].plot(x2_moment_temp_ordre_1) #Tracé moment temp ordre 1 signal x1
axs[0].set_ylabel("Moyenne temporelle [k]") #Ajout titre axe y

axs[1].plot(x2_moment_temp_ordre_2) #Tracé moment temp ordre 2 signal x1
axs[1].set_ylabel("Puissance temporelle [k]") #Ajout titre axe y
axs[1].set_xlabel("k") #Ajout titre axe x

fig.suptitle("Tracé moyenne et puissance de x en fonction du numéro d'échantillon") #Affichage
plt.show() #Affichage
#Page 102 du cours, en théorie: 
#Moyenne autour de 0
#Moment d'ordre 2 = Puissance = valeur efficace **2, ici Vmax = 315, donc P = 315**2/2 = 49 612,5

