# Atelier 05 — À lire avant de commencer (~15 min)

> ⚠️ **Cadre pédagogique défensif.** On apprend à **se protéger**. On joue
> l'attaque uniquement pour comprendre la défense, et **uniquement** sur le
> laboratoire de Yohann : le VPS `109.199.97.174` et le projet cloud de lab
> `soluvia-cloud-lab`. On ne touche à rien d'autre.

Cette page se lit la veille, tranquillement. Elle ne contient aucune commande :
juste de quoi comprendre **de quoi on va parler** demain. Si un mot te bloque,
note-le — on le revoit en début de séance.

---

## L'idée centrale en 3 lignes

Quand on parle de piratage, on imagine quelqu'un qui « casse » un mot de passe.
Mais aujourd'hui, le plus souvent, l'attaquant **n'a rien à casser** : une clé
secrète a été **laissée traîner quelque part** (par erreur), il la ramasse, et
le système le prend pour un utilisateur tout à fait légitime. **Avec une seule
clé oubliée, il entre dans un serveur — puis dans le « coffre cloud » que ce
serveur contrôle.** L'impact est double, immédiat, et souvent invisible pendant
des semaines.

## Pourquoi c'est LA technique d'aujourd'hui

Tout est dans le cloud maintenant : les fichiers de paie, les contrats, les
sauvegardes. Et pour qu'un programme accède au cloud sans humain, on lui donne
une **clé** (un fichier). Le problème : ces clés finissent parfois dans un dépôt
de code public, dans une sauvegarde, dans un fichier de configuration. Des robots
parcourent Internet en permanence pour les trouver. **Une clé exposée 30 secondes
peut être réutilisée des mois plus tard.**

## Le scénario : Soluvia SAS

Soluvia est une **entreprise fictive** : une PME parisienne de 87 salariés. Son
informaticien, Romain, voulait tester un script chez lui un soir. Pour ne pas
« perdre ses fichiers », il a copié deux clés secrètes dans un dépôt de code
qu'il croyait privé — il était public. Quelques minutes plus tard, un robot
les avait déjà archivées.

Trois semaines après, quelqu'un retrouve ces clés et les utilise :

- une clé pour entrer dans le **serveur** de Soluvia (le VPS) ;
- une clé pour ouvrir le **coffre cloud** de Soluvia (où sont les fichiers RH).

Demain, tu vas rejouer ce scénario — pour comprendre comment Soluvia aurait dû
se protéger, et comment on **détecte** ce genre d'intrusion après coup.

## Les deux terrains de jeu

| Terrain | C'est quoi | Adresse de lab |
|---|---|---|
| **Le VPS** | Un serveur Linux loué par Soluvia (site web, fichiers internes) | `109.199.97.174` |
| **Le cloud (GCP)** | Le « coffre » Google Cloud où Soluvia range ses fichiers RH | projet `soluvia-cloud-lab` |

La clé du cloud se trouve **sur** le VPS. Donc entrer dans le serveur (1ère
étape) ouvre la porte du coffre cloud (2ème étape). On appelle ça un **pivot**.

## Le vocabulaire à avoir en tête (sans le mémoriser)

| Mot | En clair |
|---|---|
| **Credential leak** | Une clé / un mot de passe **exposé par erreur** (dépôt de code, fichier de config). Pas deviné : *trouvé*. |
| **SSH** | La porte d'entrée pour piloter un serveur Linux à distance, depuis un terminal. |
| **VPS** | Un serveur loué à distance (ici celui de Soluvia). |
| **Cloud / GCP** | Google Cloud Platform : on y range des fichiers (dans des « buckets ») et on y fait tourner des services. |
| **Bucket** | Un grand « dossier » de stockage dans le cloud. Ici, l'un contient les fichiers confidentiels. |
| **Service account** | Un « compte pour une machine » (pas un humain). Il s'identifie avec un **fichier clé** (`.json`), **sans mot de passe ni double authentification**. |
| **IAM** | Le système qui dit « qui a le droit de faire quoi » dans le cloud. |
| **Moindre privilège** | Ne donner à chacun **que** les droits strictement nécessaires. Le contraire = « droits au cas où ». |
| **Persistence** | Tout ce que l'attaquant installe pour **rester** même si on change le mot de passe (une clé en plus, une tâche planifiée, un faux service). |
| **C2 / beacon** | Un implant qui « téléphone à la maison » à intervalles réguliers pour dire « le système est toujours sous mon contrôle ». |
| **Exfiltration** | Copier des données vers chez l'attaquant. |
| **Audit Logs** | Le journal qui enregistre tout ce qui se passe dans le cloud — *s'il est activé*. C'est ce qui permet l'enquête après coup. |
| **IOC** (indicateur de compromission) | Une **trace** qui révèle une intrusion (une connexion réussie inconnue, un téléchargement massif…). |

## Pourquoi on fait ça

Le but n'est **pas** de devenir pirate. C'est de **sentir à quel point une seule
clé oubliée peut tout ouvrir**, pour comprendre pourquoi on ne committe jamais un
secret, pourquoi on donne le minimum de droits, et pourquoi on active les journaux
*avant* l'incident, pas après. Demain, quand tu liras « le cloud, c'est sécurisé »,
tu sauras que ça dépend surtout de **comment on s'en sert**.

➡️ **Avant la séance** : vérifie que ton poste est prêt avec
`bash scripts/check_atelier_ready.sh 05` (voir l'atelier 00 « Pré-vol »).
