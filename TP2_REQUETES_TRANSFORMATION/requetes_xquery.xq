(: PARTIE 1 — FLWOR simple :)
for $e in //etudiant
return $e/nom            <admis> {$e/nom}{$e/moyenne}</admis>


(: PARTIE 2 — FLWOR simple :)

for $e in //etudiant
return 

(: PARTIE 3 — Filtrage :)

for $e in //etudiant
where $e/moyenne > 15
return $e

(: PARTIE 4 — Tri :)

for $e in //etudiant
order by $e/moyenne descending
return $e/nom

(: PARTIE 5 — Construction XML :)

for $e in //etudiant
where $e/moyenne > 15
return
<admis>
   {$e/nom}
   {$e/moyenne}
</admis>

(: PARTIE 6 — Moyenne Générale :)

let $moyenne := avg(//moyenne)
return <moyenne_generale>{$moyenne}</moyenne_generale>

(: PARTIE 7 — Trouver le Major :)

let $max := max(//moyenne)

for $e in //etudiant
where $e/moyenne = $max
return <major>{$e/nom}</major>

(: PARTIE 8 — Regroupement par Département :)

for $d in //departement
return
<departement>
   <nom>{$d/nom_departement}</nom>
   <nb_etudiants>{count($d/etudiant)}</nb_etudiants>
</departement>

(: PARTIE 9 — Rapport Analytique  :)

let $moyenne := avg(//moyenne)
let $max := max(//moyenne)
let $nb := count(//etudiant)

return
<rapport>
   <moyenne_generale>{$moyenne}</moyenne_generale>
   <nombre_etudiants>{$nb}</nombre_etudiants>
   <major>{
      for $e in //etudiant
      where $e/moyenne = $max
      return $e/nom
   }</major>
</rapport>

(: PARTIE 10 — Etudiants par Tranche :)

for $e in //etudiant
return
<tranche>
   {$e/nom}
   {
      if ($e/moyenne >= 16) then "Excellent"
      else if ($e/moyenne >= 14) then "Bien"
      else "Passable"
   }
</tranche>

(: PARTIE 11 — Analyse par Département :)

for $d in //departement
return
<analyse>
   <nom>{$d/nom_departement}</nom>
   <moyenne_dep>{avg($d/etudiant/moyenne)}</moyenne_dep>
   <major_dep>{
       let $max := max($d/etudiant/moyenne)
       for $e in $d/etudiant
       where $e/moyenne = $max
       return $e/nom
   }</major_dep>
</analyse>

(: PARTIE 12 — Construction Hiérarchique :)

<rapport_global>
{
for $d in //departement
return
<departement>
   <nom>{$d/nom_departement}</nom>
   <moyenne>{avg($d/etudiant/moyenne)}</moyenne>
   <nb>{count($d/etudiant)}</nb>
   <etudiants>
   {
      for $e in $d/etudiant
      order by $e/moyenne descending
      return
      <etudiant>
         {$e/nom}
         {$e/moyenne}
      </etudiant>
   }
   </etudiants>
</departement>
}
</rapport_global>




