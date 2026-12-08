/* TP commun C-Py
   3 manières de transmettre les données de Mesures_fft.h
    - en ASCII avec I et Z pour début et fin de frame
    - en brut IEEE 574
    - en paquet UDP 

    Tout est envoyé dans un fichier binaire (ou texte, may bon...) pour ce prototype.
*/

#include <stdio.h>
#include <time.h>
#include <string.h>

#include "Mesure_float.h"
#define DATASIZE 1280

#pragma pack()

// Vres_fftIres_fft[ Vdc_fft Idc_fft

void send_datagram() {

    int i_paquet;

    /* Faisons 10 paquets de 128 enregistrements */
#define N_PAQUET 10
#define TAILLE_PAQUET 128


    struct datagram {
        unsigned int numero;
        time_t t;

        unsigned int taille;
        
        float donnees[TAILLE_PAQUET*4];
        unsigned char checksum;
    };

    struct datagram d;

    FILE *f;
    f = fopen("cpydata_datagram.bin","wb");  

    printf("  taille du paquet : %lu\n", sizeof(d));
    printf("    %lu\n", sizeof(d.numero));
    printf("    %lu\n", sizeof(d.t));
    printf("    %lu\n", sizeof(d.taille));
    printf("    %lu\n", sizeof(d.donnees));
    printf("    %lu\n", sizeof(d.checksum));

    for (i_paquet=0 ; i_paquet< N_PAQUET ; i_paquet++) {

        d.numero = i_paquet;
        d.t = time(NULL);
        d.taille = 4*TAILLE_PAQUET*sizeof(float);

        memcpy(&d.donnees[TAILLE_PAQUET*0], &Vres[i_paquet*TAILLE_PAQUET], TAILLE_PAQUET*sizeof(float));
        memcpy(&d.donnees[TAILLE_PAQUET*1], &Ires[i_paquet*TAILLE_PAQUET], TAILLE_PAQUET*sizeof(float));
        memcpy(&d.donnees[TAILLE_PAQUET*2], &Vdc[i_paquet*TAILLE_PAQUET], TAILLE_PAQUET*sizeof(float));
        memcpy(&d.donnees[TAILLE_PAQUET*3], &Idc[i_paquet*TAILLE_PAQUET], TAILLE_PAQUET*sizeof(float));
        
        // attention, il n'y a que Vres là

        d.checksum = 0;

        // Calcul du checksum :

        unsigned int cs = 0;
        unsigned char *p = (unsigned char *)&d;
        for (int i=0; i < sizeof(d); i++) cs += p[i] ;
        d.checksum = cs;

        fwrite(&d, 1, sizeof(struct datagram), f );

        printf("  paquet %d\n", i_paquet);
    }
 
    fclose(f);

};


void send_brut() {
    
    int i;

    FILE *f;
    f = fopen("cpydata_brut.bin","wb");  

    for (i=0;i<DATASIZE;i++)
	{
        fwrite( &Vres[i], 1, sizeof(float), f);
        fwrite( &Ires[i], 1, sizeof(float), f);
        fwrite( &Vdc[i], 1, sizeof(float), f);
        fwrite( &Idc[i], 1, sizeof(float), f);
        
    }
    fclose(f);

}

//void sendOutput(float* signalOut, unsigned long nbElements)
void send_ascii() {
/*
 * Format is:
 * - ASCII content (numbers with . except begin/end of frame: A/Z)
 * - key char 'O'  followed by number of elements before frame
 * - float number with 7 or more digits
 * - separator between numbers is CR LF
 * - key char 'Z' at end of frame
 */

    FILE *f;
    f = fopen("cpydata_ascii.txt","w");  


    //char printBuffer[24];	//compatible with double numbers
    
    long i;
    unsigned long nbElements = DATASIZE;

	//sprintf(printBuffer,"O%lu\r\n",nbElements);
    //print(printBuffer);
	fprintf(f, "O%lu\r\n",nbElements);
    
    
    for (i=0;i<nbElements;i++)
	{
		//sprintf(printBuffer,"%.7e\r\n",*(signalOut+i)); //1+7 significant digits is > float precision
		//print(printBuffer);

        fprintf(f, "%.7e\r\n",*(Vres+i)); //1+7 significant digits is > float precision
        fprintf(f, "%.7e\r\n",*(Ires+i)); //1+7 significant digits is > float precision
        fprintf(f, "%.7e\r\n",*(Vdc+i)); //1+7 significant digits is > float precision
        fprintf(f, "%.7e\r\n",*(Idc+i)); //1+7 significant digits is > float precision
	}

	// add the Z and a carriage return:
	//sprintf(printBuffer,"Z\r\n");
	//print(printBuffer);
    fprintf(f, "Z\r\n");

    fclose(f);

}

int main(void) {

    printf("Fichier ASCII...\n");
    send_ascii() ;


    printf("Fichier brut...\n");
    send_brut() ;

    printf("Fichier datagrammes...\n");
    send_datagram();
    return 0;
}