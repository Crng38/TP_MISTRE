#Q4
#Par défaut, full, tous les points
#Sinon same, points pour lesquels on a un overlap
#Q5
import numpy as np #Numpy
import matplotlib.pyplot as plt #Matplotlib
import scipy #Scipy

Fsb, Son_b = scipy.io.wavfile.read("1_b.wav") #Récupération du fichier audio

correlation = scipy.signal.correlate(Son_b.astype(np.float64), Son_b.astype(np.float64), mode = 'full') #Auto corrélation signal audio
#Conversion nécessaire car par défaut la lecture convertit en entier => Nombre négatif petit devient grand, pb dans la forme finale
tab_t = np.linspace(-len(correlation)/(2*Fsb), len(correlation)/(2*Fsb), len(correlation)) #Tableau temps pour affichage
#Par défaut, full, tous les points
#Sinon same, points pour lesquels on a un overlap
plt.figure() #Objet figure pour affichage
plt.plot(tab_t, correlation) #Affichage de la corrélation
plt.xlabel("Temps (s)") #Label de l'axe des abscisses
plt.ylabel("Amplitude") #Label de l'axe des ordonnées
plt.title("Affichage autocorrélation audio") #Titre du graphique
plt.show() #Affichage

#Q6
print("Mesure du temps séparant 2 pics d'une série de deux pics décroissant : {} ".format(0.8051-0.7964)) #Affichage temps entre deux pics (en s)
print("Fréquence en Hz: {}".format(1/(0.0437-0.0352))) #Affichage de la fréquence en Hz

