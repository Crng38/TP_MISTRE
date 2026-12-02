import numpy as np #Numpy
import matplotlib.pyplot as plt #Matplotlib
import scipy #Scipy

Fsb, Son_b = scipy.io.wavfile.read("1_y.wav") #Récupération du fichier audio

nb_echantillons_periode = 14740 - 14420 #Indice des échantillons correspondant à des pts de début de période (mesure graphique)

print("Fréquence d'échantillonnage : {} Hz".format(Fsb)) #Affichage de fréquence d'échantillonnage
print("Nb échantillon par période : {}".format(nb_echantillons_periode)) #Affichage du nombre d'échantillons par période
print("Calcul rapide fréquence fondamentale : {} Hz".format(Fsb/nb_echantillons_periode)) #Affichage de la fréquence fondamentale

plt.figure() #Figure pour affichage
plt.plot(Son_b) #Affichage du signal
plt.title("Signal audio") #Titre du graphique
plt.ylabel("Amplitude") #Label de l'axe des ordonnées
plt.xlabel("Indice échantillon") #Label de l'axe des abscisses
plt.show() #Affichage du graphique

correlation = scipy.signal.correlate(Son_b.astype(np.float64), Son_b.astype(np.float64), mode = 'full') #Auto corrélation signal audio
tab_t = np.linspace(-len(correlation)/(2*Fsb), len(correlation)/(2*Fsb), len(correlation)) #Tableau temps pour affichage

plt.figure() #Objet figure pour affichage
plt.plot(tab_t, correlation) #Affichage de la corrélation
plt.xlabel("Temps (s)") #Label de l'axe des abscisses
plt.ylabel("Amplitude") #Label de l'axe des ordonnées
plt.title("Affichage autocorrélation audio") #Titre du graphique
plt.show() #Affichage

print("Mesure du temps séparant 2 pics d'une série de deux pics décroissant : {} ".format(0.0437-0.0352)) #Affichage temps entre deux pics (en s)
print("Fréquence en Hz: {}".format(1/(0.02792 - 0.02086))) #Affichage de la fréquence en Hz


