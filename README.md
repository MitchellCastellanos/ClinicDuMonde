# ClinicDuMonde

Travail pratique - Salesforce

**Étudiant :** Mitchell Castellanos  
**Formation :** AEC Analyste-programmeur  
**Établissement :** Collège de Bois-de-Boulogne  
**Cours :** 420-A20-BB  
**Session :** Automne 2026

## Description

ClinicDuMonde est une application Salesforce permettant de gérer
les cliniques, les fournisseurs et les items pharmaceutiques.

## Fonctionnalités

- Création et consultation des cliniques.
- Conversion automatique du nom des cliniques en majuscules.
- Validation du nom des cliniques (minimum cinq lettres).
- Validation de la quantité en stock (supérieure à cinq).
- Envoi automatique d'un courriel de confirmation.
- Gestion des fournisseurs et des items pharmaceutiques.
- Relations Master-Detail et Lookup.
- Calcul automatique du nombre d'items par clinique.
- Processus d'approbation automatique pour le fentanyl.
- Recherche des cliniques avec un Lightning Web Component.
- Gestion des accès avec un profil, un rôle et un Permission Set.

## Technologies utilisées

- Salesforce Lightning Experience
- Apex
- Lightning Web Components
- HTML, JavaScript et CSS
- SOQL
- Salesforce CLI
- Git et GitHub

## Résultats des tests

Les six méthodes de test Apex ont réussi.

| Composant | Couverture |
| --- | --- |
| ClinicTrigger | 100 % |
| ClinicEmailService | 100 % |
| PharmaceuticalItemTrigger | 88 % |
| Couverture globale de l'organisation | 88 % |

## Livrables

- [Rapport du travail pratique (PDF)](livrables/TP_ClinicDuMonde_Castellanos.pdf)
- [Rapport du travail pratique (Word)](livrables/TP_ClinicDuMonde_Castellanos.docx)
- [Vidéo de démonstration](livrables/Demonstration_ClinicDuMonde_Castellanos.mp4)
- [Captures d'écran](captures/)
- [Code source Salesforce](force-app/main/default/)

## Structure du projet

    force-app/
        main/
            default/
                applications/
                approvalProcesses/
                classes/
                layouts/
                lwc/
                objects/
                permissionsets/
                profiles/
                roles/
                tabs/
                triggers/
    captures/
    livrables/
    sfdx-project.json
    README.md

## Configuration

Le projet a été développé et testé dans une organisation
Salesforce Developer Edition.

Pour une installation dans une autre organisation, certains
éléments doivent être adaptés :

- L'adresse courriel du responsable dans ClinicEmailService.
- L'utilisateur responsable du processus d'approbation.
- Le profil, le rôle et les permissions des utilisateurs.
- L'activation du processus d'approbation.
- Les données de démonstration.

L'adresse courriel personnelle a été remplacée dans cette copie
du code source pour des raisons de confidentialité.

Le déploiement dans une nouvelle organisation nécessite
une configuration supplémentaire.

## Auteur

Mitchell Castellanos

Projet réalisé dans le cadre de la formation
AEC Analyste-programmeur.
