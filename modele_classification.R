# Chargement des données
projet <- read.csv("Data Projet.csv", header = TRUE, sep = ",", dec = ".", stringsAsFactors = TRUE)
str(projet)
View(projet)


# Construction des ensembles d'apprentissage et de test
projet_EA <- projet[1:900,]
projet_ET <- projet[901:1200,]
# Affichage de l'arbre par les fonctions de base de R
plot(tree1)
text(tree1, pretty=0)
# Affichages
View(projet_EA)
View(projet_ET)
summary(projet_EA)
summary(projet_ET)

# APPRENTISSAGE DE L'ARBRE RPART #
#--------------------------------#

# Installation des packages requis
install.packages("rpart")
library(rpart)

# Construction de l'arbre de decision
tree1 <- rpart(default~., projet_EA)
# Affichage de l'arbre par les fonctions de base de R
plot(tree1)
text(tree1, pretty=0)

#-----------------------#
# TEST DE L'ARBRE RPART #
#-----------------------#

# Application de l'arbre de decision a l'ensemble de test 'projet_ET'
test_tree1 <- predict(tree1, projet_ET, type="class")
# Affichage du vecteur de predictions de la classe des exemples de test
test_tree1

# Affichage du nombre de predictions pour chacune des classes
table(test_tree1)

# Ajout des predictions comme une nouvelle colonne 'Prediction' dans le data frame 'projet_ET'
projet_ET$Prediction <- test_tree1
View(projet_ET)

# Affichage de liste des exemples de test correctement predits
View(projet_ET[projet_ET$default==projet_ET$Prediction, ])

# Calcul du nombre de succes : nombre d'exemples avec classe reelle et prediction identiques
nbr_succes <- nrow(projet_ET[projet_ET$default==projet_ET$Prediction,])
nbr_succes

## nbr_succes =  218

# Calcul du taux de succes : nombre de succes sur nombre d'exemples de test
taux_succes <- nbr_succes/nrow(projet_ET)
taux_succes

## taux_succes = 0.7266667

# Calcul du nombre d'echecs : nombre d'exemples avec classe reelle et prediction differentes
nbr_echecs <- nrow(projet_ET[projet_ET$default!=projet_ET$Prediction,])
nbr_echecs
## nbr_echecs= 82

# Calcul du taux d'echecs : nombre d'echecs sur nombre d'exemples de test
taux_echecs <- nbr_echecs/nrow(projet_ET)
taux_echecs
## taux_echecs= 0.2733333

#-------------------------------#
# PREDICTIONS PAR L'ARBRE RPART #
#-------------------------------#

# Chargement des exemples à prédire
projet_New <- read.csv("Data Projet New.csv", header = TRUE, sep = ",", dec = ".", stringsAsFactors = TRUE)

# Application de l'arbre de decision aux exemples du projet_New
pred_tree1 <- predict(tree1, projet_New, type="class")

# Affichage des résultats (predictions)
pred_tree1

# Affichage du nombre de predictions pour chaque classe default =Oui et default = Non
table(pred_tree1)

# Ajout dans le data frame projet_New d'une colonne Predition contenant la classe predite 
projet_New$Prediction <- pred_tree1

# Creation d'un data frame contenant les predictions 'Oui'
projet_New_oui <- projet_New[projet_New$Prediction=="Oui",]
projet_New_oui

# Creation d'un data frame contenant les predictions 'Non'
projet_New_non <- projet_New[projet_New$Prediction=="Non",]
projet_New_non


  #----------------------------------------#
  # APPRENTISSAGE ARBRE DE DECISION 'C5.0' #
  #----------------------------------------#
install.packages("C50")
library(C50)

#----------------------------------------#
# APPRENTISSAGE ARBRE DE DECISION 'C5.0' #
#----------------------------------------#

# Apprentissage arbre
tree2 <- C5.0(default~., projet_EA)

# Affichage graphique (arcs et texte) par la fonction plot.C5.0()
plot(tree2, type="simple")

#----------------------------------------#
# APPRENTISSAGE ARBRE DE DECISION 'tree' #
#----------------------------------------#
install.packages("tree")
library(tree)

# Apprentissage arbre
tree3 <- tree(default~., data=projet_EA)

# Affichage graphique : tracage des arcs par la fonction plot.tree() 
plot(tree3)
# Ajout du texte au graphique par la fonction text.tree()
text(tree3, pretty=0)

#------------------------------------------------------------------#
# TEST DES ARBRES DE DECISION PAR APPLICATION A L'ENSEMBLE DE TEST #
#------------------------------------------------------------------#

# Application de l'arbre 'tree2' a l'ensemble de test 'projet_ET' 
test_tree2 <- predict(tree2, projet_ET, type="class")
# Application de l'arbre 'tree3' a l'ensemble de test 'projet_ET' 
test_tree3 <- predict(tree3, projet_ET, type="class")

# Comparaison des repartitions des predictions
table(test_tree1)
table(test_tree2)
table(test_tree3)

#---------------------------#
# CALCUL DES TAUX DE SUCCES #
#---------------------------#

# Ajout des predictions de 'tree1' comme  nouvelle colonne 'Tree1' dans 'projet_ET'
projet_ET$Tree1 <- test_tree1
# Ajout des predictions de 'tree2' comme  nouvelle colonne 'Tree2' dans 'projet_ET'
projet_ET$Tree2 <- test_tree2
# Ajout des predictions de 'tree3' comme  nouvelle colonne 'Tree3' dans 'projet_ET'
projet_ET$Tree3 <- test_tree3

# Affichage de la classe reelle et des classes predites 
View(projet_ET[,c("default", "Tree1", "Tree2", "Tree3")])

# Calcul du taux de succes : nombre de succes sur nombre d'exemples de test
taux_succes1 <- nrow(projet_ET[projet_ET$default==projet_ET$Tree1,])/nrow(projet_ET)
taux_succes1
## taux_succes1 = 0.7266667
taux_succes2 <- nrow(projet_ET[projet_ET$default==projet_ET$Tree2,])/nrow(projet_ET)
taux_succes2
## taux-succes2 = 0.65
taux_succes3 <- nrow(projet_ET[projet_ET$default==projet_ET$Tree3,])/nrow(projet_ET)
taux_succes3
## taux_succes3 = 0.7533333
# le classifieur d'arbre de décisions le plus performant est 'tree' 
#----------------------------------------#


#-------------------------------------------#
# GENERATION DES PROBABILITES DE PREDICTION #
#------------------------------------------#
# Generation de la classe prédite pour chaque exemple de test pour l'arbre 'tree3'
test_tree3 <- predict(tree3, projet_ET, type="class")
# Generation des probabilites pour chaque exemple de test pour l'arbre 'tree3'
prob_tree3 <- predict(tree3, projet_ET, type="vector")

# Affichage des deux vecteurs de probabilites generes
print(prob_tree3)

# Affichage du vecteur de probabilites de prediction 'Oui'
prob_tree3[,2]

# Affichage du vecteur de probabilites de prediction 'Non'
prob_tree3[,1]

# Construction d'un data frame contenant classe reelle, prediction et probabilités des predictions
df_result1 <- data.frame(projet_ET$default, test_tree3, prob_tree3[,2], prob_tree3[,1])
View(df_result1)

# Rennomage des colonnes afin d'en faciliter la lecture et les manipulations
colnames(df_result1) = list("Classe","Prediction", "P(Oui)", "P(Non)")
View(df_result1)

# Quartiles et moyenne des probabilites des predictions 'Oui' pour l'arbre 'tree1'
summary(df_result1[df_result1$Prediction=="Oui", "P(Oui)"])

# Quartiles et moyenne des probabilites des predictions 'Non' pour l'arbre 'tree1'
summary(df_result1[df_result1$Prediction=="Non", "P(Non)"])

## Matrice de confusion comme deuxième methode d'évaluations des classifieurs 

#----------------------------------#
# CALCUL DES MATRICES DE CONFUSION #
#----------------------------------#

# Matrice de confusion pour 'tree1'
mc_tree1 <- table(projet_ET$default, test_tree1)

print(mc_tree1)
# Rappel
mc_tree1[2,2]/(mc_tree1[2,2]+mc_tree1[2,1])
# Spécificité
mc_tree1[1,1]/(mc_tree1[1,1]+mc_tree1[1,2])
# Précision 
mc_tree1[2,2]/(mc_tree1[2,2]+mc_tree1[1,2])
## Précision = 0.6095238 pour tree1
# Taux de Vrais Négatifs 
mc_tree1[1,1]/(mc_tree1[1,1]+mc_tree1[2,1])

# Matrice de confusion pour 'tree2'
mc_tree2 <- table(projet_ET$default, test_tree2)
print(mc_tree2)
# Rappel
mc_tree2[2,2]/(mc_tree2[2,2]+mc_tree2[2,1])
# Spécificité
mc_tree2[1,1]/(mc_tree2[1,1]+mc_tree2[1,2])
# Précision 
mc_tree2[2,2]/(mc_tree2[2,2]+mc_tree2[1,2])

## précision =0.5 pour tree2

# Taux de Vrais Négatifs 
mc_tree2[1,1]/(mc_tree2[1,1]+mc_tree2[2,1])

# Matrice de confusion pour 'tree3'
# Application de l'arbre 'tree3' a l'ensemble 'projet_CS' 
class_tree3 <- predict(tree3, projet_ET, type="class")
class_tree3
table(class_tree3)
mc_tree3 <- table(projet_ET$default,test_tree3)
print(mc_tree3)
# Rappel
mc_tree3[2,2]/(mc_tree3[2,2]+mc_tree3[2,1])
# Spécificité
mc_tree3[1,1]/(mc_tree3[1,1]+mc_tree3[1,2])
# Précision 
mc_tree3[2,2]/(mc_tree3[2,2]+mc_tree3[1,2])
## Précision = 0.6781609 pour tree3 et on remarque qu'on obtient la plus meilleure précision avec le classifieur "tree"
# Taux de Vrais Négatifs 
mc_tree3[1,1]/(mc_tree3[1,1]+mc_tree3[2,1])

## Courbe ROC
install.packages("ROCR")
library(ROCR)

#-------------------------------#
# COURBE ROC DE L'ARBRE 'rpart' #
#-------------------------------#

# Génération des probabilites de prediction sur l'ensemble de test
prob_tree1 <- predict(tree1, projet_ET, type="prob")
print(prob_tree1)

# Génération des donnees necessaires pour la courbe ROC
roc_pred1 <- prediction(prob_tree1[,2], projet_ET$default)
print(roc_pred1)
roc_pred1 <- prediction(prob_tree1[,2], projet_ET$default, label.ordering = c("Non", "Oui"))

# Calcul des taux de vrais positifs (tpr) et taux de faux positifs (fpr)
roc_perf1 <- performance(roc_pred1,"tpr","fpr")
print(roc_perf1)

# Tracage de la  courbe ROC
plot(roc_perf1, col = "green")

#------------------------------------------------------------------------------#
# Pour Complément : Paramétrage pour classe négative "Oui" et classe positive "Non" #
#------------------------------------------------------------------------------#

# roc_pred_Non <- prediction(prob_tree1[,1], projet_ET$default, label.ordering = c("Oui", "Non"))
# roc_perf_Non <- performance(roc_pred_Non,"tpr","fpr")
# plot(roc_perf_Non, col = "orange")

#-------------------------------#
#  COURBE ROC DE L'ARBRE 'C5.0' #
#-------------------------------#

# Génération des probabilites de prediction sur l'ensemble de test
prob_tree2 <- predict(tree2, projet_ET, type="prob")

# Génération des donnees necessaires pour la courbe ROC
roc_pred2 <- prediction(prob_tree2[,2], projet_ET$default)

# Calcul des taux de vrais positifs (tpr) et taux de faux positifs (fpr)
roc_perf2 <- performance(roc_pred2,"tpr","fpr")

# Tracage de la  courbe ROC
plot(roc_perf2, add = TRUE, col = "blue")

#------------------------------#
# COURBE ROC DE L'ARBRE 'tree' #
#------------------------------#

# Génération des probabilites de prediction sur l'ensemble de test
prob_tree3 <- predict(tree3, projet_ET, type="vector")

# Génération des donnees necessaires pour la courbe ROC
roc_pred3 <- prediction(prob_tree3[,2], projet_ET$default)

# Calcul des taux de vrais positifs (tpr) et taux de faux positifs (fpr)
roc_perf3 <- performance(roc_pred3,"tpr","fpr")

# Ajout de la courbe ROC au precedent graphique
plot(roc_perf3, add = TRUE, col = "red")


#----------------------------------------#
# CALCUL DES INDICES AUC DES COURBES ROC #
#----------------------------------------#

# Calcul de l'AUC à partir des données générées : arbre 'rpart()'
auc_tree1 <- performance(roc_pred1, "auc")
# Affichage de la structure de l'objet 'auc_tree1' généré
str(auc_tree1)
# Affichage de la valeur de l'AUC stockee dans l'attribut 'y.values' de 'auc_tree1'
attr(auc_tree1, "y.values")
## auc_tree1 = 0.750989

# Calcul de l'AUC de l'arbre 'C5.0()'
auc_tree2 <- performance(roc_pred2, "auc")
# Affichage de la valeur de l'AUC
attr(auc_tree2, "y.values")
## auc_tree2 = 0.735116
# Calcul de l'AUC de l'arbre 'tree()'
auc_tree3 <- performance(roc_pred3, "auc")
# Affichage de la valeur de l'AUC
attr(auc_tree3, "y.values")
## auc_tree3 = 0.7709158, donc le classifieur "tree" est le deuxième plus performant

## Approches algorithmiques 

#-------------------------#
# ARBRE DE DECISION RPART #
#-------------------------#

# Definition de la fonction d'apprentissage, test et evaluation par courbe ROC
test_rpart <- function(arg1, arg2, arg3, arg4){
  # Apprentissage du classifeur
  dt <- rpart(default~., projet_EA, parms = list(split = "gini"), control = rpart.control(minbucket = 10))
  
  # Tests du classifieur : classe predite
  dt_class <- predict(dt, projet_ET, type="class")
  
  # Matrice de confusion
  print(table(projet_ET$default, dt_class))
  
  # Tests du classifieur : probabilites pour chaque prediction
  dt_prob <- predict(dt, projet_ET, type="prob")
  
  # Courbes ROC
  dt_pred <- prediction(dt_prob[,2], projet_ET$default)
  dt_perf <- performance(dt_pred,"tpr","fpr")
  plot(dt_perf, main = "Arbres de décision rpart()", add = TRUE, col = "green")
  
  # Calcul de l'AUC et affichage par la fonction cat()
  dt_auc <- performance(dt_pred, "auc")
  cat("AUC = ", as.character(attr(dt_auc, "y.values")))
  
  ## Valeur de AUC pour ce classifieur est telle que AUC = 0.750989010989011
  
  # Return sans affichage sur la console
  invisible()
}

# Arbres de decision
test_rpart("gini", 10, FALSE, "green")
test_rpart("gini", 5, TRUE, "green")
test_rpart("information", 10, TRUE, "green")
test_rpart("information", 5, TRUE, "green")


## installation et activation de packages

install.packages("kknn")
library(kknn)

#---------------------#
# K-NEAREST NEIGHBORS #
#---------------------#

# Definition de la fonction d'apprentissage, test et evaluation par courbe ROC
test_knn <- function(arg1, arg2, arg3, arg4){
  # Apprentissage et test simultanes du classifeur de type k-nearest neighbors
  knn <- kknn(default~., projet_EA, projet_ET, k = 10, distance = 1)
  
  # Matrice de confusion
  print(table(projet_ET$default, knn$fitted.values))
  
  # Courbe ROC
  knn_pred <- prediction(knn$prob[,2], projet_ET$default)
  knn_perf <- performance(knn_pred,"tpr","fpr")
  plot(knn_perf, main = "Classifeurs K-plus-proches-voisins kknn()", add = TRUE, col = "orange")
  
  # Calcul de l'AUC et affichage par la fonction cat()
  knn_auc <- performance(knn_pred, "auc")
  cat("AUC = ", as.character(attr(knn_auc, "y.values")))
  
  ## Valeur de AUC pour ce classifieur est telle que AUC = 0.757362637362637 
  
  
  # Return sans affichage sur la console
  invisible()
}

# K plus proches voisins

test_knn(10, 2, TRUE, "orange")
test_knn(20, 1, TRUE, "orange")
test_knn(20, 2, TRUE, "orange")
## Classifieurs Naves Bayes et Support Vector Machines

install.packages("e1071")
install.packages("naivebayes")
library(e1071)
library(naivebayes)


#-------------------------#
# SUPPORT VECTOR MACHINES #
#-------------------------#

# Definition de la fonction d'apprentissage, test et evaluation par courbe ROC
test_svm <- function(arg1, arg2, arg3){
  # Apprentissage du classifeur
  svm <- svm(default~., projet_EA, probability=TRUE, kernel =  "linear" )
  
  # Test du classifeur : classe predite
  svm_class <- predict(svm, projet_ET, type="response")
  View(svm_class)
  # Matrice de confusion
  print(table(projet_ET$default, svm_class))
  
  # Test du classifeur : probabilites pour chaque prediction
  svm_prob <- predict(svm, projet_ET, probability=TRUE)
  
  # Recuperation des probabilites associees aux predictions
  svm_prob <- attr(svm_prob, "probabilities")
  
  # Courbe ROC 
  svm_pred <- prediction(svm_prob[,1], projet_ET$default)
  svm_perf <- performance(svm_pred,"tpr","fpr")
  plot(svm_perf, main = "Support vector machines svm()", add = TRUE, col ="black ")
  
  # Calcul de l'AUC et affichage par la fonction cat()
  svm_auc <- performance(svm_pred, "auc")
  cat("AUC = ", as.character(attr(svm_auc, "y.values")))
  
  ## Valeur de AUC pour ce classifieur est telle que AUC= 0.187448107448107 et c'est le moins pertinent
  
  
  # Return sans affichage sur la console
  invisible()
}


# Support vector machines
test_svm("linear", FALSE, "black")
test_svm("polynomial", TRUE, "black")
test_svm("radial", TRUE, "black")
test_svm("sigmoid", TRUE, "black")

#-------------#
# NAIVE BAYES #
#-------------#

# Definition de la fonction d'apprentissage, test et evaluation par courbe ROC
test_nb <- function(arg1, arg2, arg3, arg4){
  # Apprentissage du classifeur 
  nb <- naive_bayes(default~., projet_EA, laplace = 0, usekernel = FALSE)
  
  # Test du classifeur : classe predite
  nb_class <- predict(nb, projet_ET, type="class")
  
  # Matrice de confusion
  print(table(projet_ET$default, nb_class))
  
  # Test du classifeur : probabilites pour chaque prediction
  nb_prob <- predict(nb, projet_ET, type="prob")
  
  # Courbe ROC
  nb_pred <- prediction(nb_prob[,2], projet_ET$default)
  nb_perf <- performance(nb_pred,"tpr","fpr")
  plot(nb_perf, main = "Classifieurs bayésiens naïfs naiveBayes()", add = TRUE, col ="yellow" )
  
  # Calcul de l'AUC et affichage par la fonction cat()
  nb_auc <- performance(nb_pred, "auc")
  cat("AUC = ", as.character(attr(nb_auc, "y.values")))
  ## Valeur de AUC pour ce classifieur est  0.774603174603175 et c'est le plus pertinent

  # Return sans affichage sur la console
  invisible()
}


test_nb(0, FALSE, FALSE, "yellow")
test_nb(20, FALSE, TRUE, "yellow")
test_nb(0, TRUE, TRUE, "yellow")
test_nb(20, TRUE, TRUE, "yellow")

## Réseau de neurones 

install.packages("nnet")
library(nnet)


#-----------------#
# NEURAL NETWORKS #
#-----------------#

# Definition de la fonction d'apprentissage, test et evaluation par courbe ROC
test_nnet <- function(arg1, arg2, arg3, arg4, arg5){
  # Redirection de l'affichage des messages intermédiaires vers un fichier texte
  sink('output.txt', append=T)
  
  # Apprentissage du classifeur 
  nn <- nnet(default~., projet_EA, size = 50, decay = 0.01, maxit=100)
  
  # Réautoriser l'affichage des messages intermédiaires
  sink(file = NULL)
  
  # Test du classifeur : classe predite
  nn_class <- predict(nn, projet_ET, type="class")
  
  # Matrice de confusion
  print(table(projet_ET$default, nn_class))
  
  # Test des classifeurs : probabilites pour chaque prediction
  nn_prob <- predict(nn, projet_ET, type="raw")
  
  # Courbe ROC 
  nn_pred <- prediction(nn_prob[,1], projet_ET$default)
  nn_perf <- performance(nn_pred,"tpr","fpr")
  plot(nn_perf, main = "Réseaux de neurones nnet()", add = TRUE, col = "brown")
  
  # Calcul de l'AUC
  nn_auc <- performance(nn_pred, "auc")
  cat("AUC = ", as.character(attr(nn_auc, "y.values")))
  ## Valeur de AUC pour ce classifieur est telle que AUC= 0.5 et c'est le deuxième claissifieur le moins performant
  # Return ans affichage sur la console
  invisible()
}

#-------------------------------------------------#
# APPRENTISSAGE DES CONFIGURATIONS ALGORITHMIQUES #
#-------------------------------------------------#

# Réseaux de neurones nnet()
test_nnet(50, 0.01, 100, FALSE, "brown")
test_nnet(50, 0.01, 300, TRUE, "tomato")
test_nnet(25, 0.01, 100, TRUE, "brown")
test_nnet(25, 0.01, 300, TRUE, "brown")
test_nnet(50, 0.001, 100, TRUE, "brown")
test_nnet(50, 0.001, 300, TRUE, "turquoise")
test_nnet(25, 0.001, 100, TRUE, "grey")
test_nnet(25, 0.001, 300, TRUE, "brown")

# PREDICTIONS DU CLASSIFIEUR SELECTIONNE #
#----------------------------------------#

# Chargement des donnees a predire dans un data frame 'projet_New'
projet_New <- read.csv("Data Projet New.csv", sep=",", dec=".", header=T, stringsAsFactors = TRUE)

# Application du classifieur a l'ensemble 'projet_New' 
nb_class <- predict(nb, projet_ET, type="class")
nb_class
table(nb_class)

#---------------------------------#
# ENREGISTREMENT DES PREDICTIONS  #
#---------------------------------#

# Ajout des resultat dans une colonne Prediction au data frame 'projet_New' 
projet_New$Prediction <- nb_class
View(projet_New)

# Enregistrement du fichier de resultats au format csv
write.table(projet_New, file='resultats.csv', sep="\t", dec=".", row.names = F)

#-------------------------------------------#
# GENERATION DES PROBABILITES DE PREDICTION #
#------------------------------------------#
# Generation de la classe prédite pour chaque exemple de test pour le classifieur 'NAVE BAYES'
nb_class <- predict(nb, projet_ET, type="class")
# Generation des probabilites pour chaque exemple de test pour le classifieur "NAVE BAYES"
nb_prob <- predict(nb, projet_ET, type="prob")

# Affichage des deux vecteurs de probabilites generes
print(nb_prob)

# Affichage du vecteur de probabilites de prediction 'Oui'
nb_prob[,2]

# Affichage du vecteur de probabilites de prediction 'Non'
nb_prob[,1]

# Construction d'un data frame contenant classe reelle, prediction et probabilités des predictions
df_result <- data.frame(projet_ET$customer,projet_ET$default,nb_class, nb_prob[,2], nb_prob[,1])

View(df_result)

# Rennomage des colonnes afin d'en faciliter la lecture et les manipulations
colnames(df_result) = list("Customer","Classe","Prediction", "Probabilité(Oui)","Probabilité(Non)")
View(df_result)

# Enregistrement du fichier de resultats au format csv
write.table(df_result, file='df_result.csv', sep="\t", dec=".", row.names = F)
