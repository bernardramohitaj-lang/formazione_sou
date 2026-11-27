
#==========================================================================================================
#                              ESERCIZIO = REGEX ESTESA

##                                    TRACCIA 

## Utilizzare il comando egrep per risolvere i seguenti esercizi (dando esempi di possibili input):
## Matchare sequenze alfabetiche di almeno un carattere, sia maiuscole che minuscole
## Togliere tutte le righe di commento di uno script Bash matchando le righe che iniziano con '#'
## Matchare in un file le righe che contengono sequenze di 'a' ripetute da 3 a 6 volte
## Matchare in un file tutte le righe che contengono una delle seguenti parole: apple, pear, orange

#===========================================================================================================

## prima cosa mi creo un file di testo con il nome extended_regex.txt e ci copio e incollo il contenuto della traccia .
## dunque , preparo prima il file su cui lavorare creo e aggiungo tutte le informazioni necessarie a diagnosticare se 
## i comandi che poi andrò a lanciare mi daranno l'output desiderato o meno. 

#==========================================================================================================

vi extended_regex.txt 

## all'interno del file extended_regex.txt scrivo le seguenti righe di testo :
# Questo è un commento da escludere (l'unico che dentro il file ha realmente # prima del testo , gli altri son messi per fare il commento sul mio file)

## 123456
## CiaoMondo123
## gaatto (2 a)
## gaaatto (3 a)
## gaaaaaatto (6 a)
## gaaaaaaatto (7 a)
## Vorrei una mela e una banana
## La torta di mele è buona
## Sul tavolo c'è una pera
## Succo di aranciata fresco
## 42


#==========================================================================================================

## Successivamente lancio i comandi egrep per risolvere i vari esercizi della traccia.

## i comandi in ordine cronologico di risoluzione sono i seguenti :
 
 grep -E '^[a-zA-Z]' extended_regex.txt           
 
 grep -E -v '^[#]' extended_regex.txt
 
 grep -E 'a{3,6}' extended_regex.txt
 
 grep -E '\b(mela|pera|aranciata)\b' extended_regex.txt
