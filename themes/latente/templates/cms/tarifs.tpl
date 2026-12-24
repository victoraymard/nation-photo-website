{extends file='layouts/layout-full-width.tpl'}
{* Une ligne : libellé, prix, précision facultative *}
{function name=prices sub='' cls=''}<div class="price-list{if $cls} {$cls}{/if}"><h3>{$t}</h3>{if $sub}<p>{$sub}</p>{/if}<dl>{foreach $list as $r}<div><dt>{$r[0]}{if isset($r[2])}<small>{$r[2]}</small>{/if}</dt><dd>{$r[1]}</dd></div>{/foreach}</dl></div>{/function}
{function name=units plus='+ '}{$rows=[]}{foreach $set as $x}{if $x[2]}{$rows[]=[$x[0],"{$plus}{($x[2]*$unit)|eur}",$x[1]]}{/if}{/foreach}{prices t=$t sub=$sub list=$rows}{/function}
{function name=sizes cls=''}{$rows=[]}{foreach $papers[$k] as $s => $v}{$rows[]=["{$s|replace:'x':' × '} cm",$v|eur]}{/foreach}{prices t=$t sub=$sub list=$rows cls=$cls}{/function}
{block name='content'}<div class="wrap tarifs"><header class="cat-head"><h1>Nos tarifs</h1><p>Mêmes prix par courrier et en boutique.</p></header>
<nav class="tabs" aria-label="Catégories de tarifs">{foreach [['film','canister','Films'],['tirages','print','Tirages'],['negatifs','scan','Négatifs'],['carnets','gift','Carnets'],['identite','compact','Identité']] as $x}<a href="#{$x[0]}" id="tab-{$x[0]}"{if $x@first} class="is-on"{/if}>{include file='_partials/illustration.tpl' kind=$x[1] iso=0}<span>{$x[2]}</span></a>{/foreach}</nav>
<div class="panels">

<section class="panel is-on" id="film" aria-labelledby="film-t"><header><h2 id="film-t">Développer un film</h2><p>Le développement, puis les options que vous ajoutez. Prix par film.</p></header>
<div class="prices prices--4">{units t='Développement' sub='Prêt en 4 jours ouvrés au labo' set=$lab.process plus=''}{units t='Images numérisées' sub='Toute la pellicule' set=$lab.scan}{units t='Tirages papier' sub='Toute la pellicule' set=$lab.prints}{prices t='Express' sub='48 h, ou 1 h en boutique pour la couleur' list=[['Développement seul',"+ {$unit|eur}"],['Avec images ou tirages',"+ {($unit*2)|eur}"]]}</div>
<footer><p><strong>Exemple :</strong> un film couleur avec images standard coûte <strong>{($unit*2)|eur}</strong>. Pour une diapositive, le supplément express est doublé.</p><a class="btn" href="/parcours-argentique">Développer mes films</a></footer></section>

<section class="panel" id="tirages" aria-labelledby="tirages-t"><header><h2 id="tirages-t">Tirer des photos</h2><p>Depuis vos fichiers numériques. Prix par tirage.</p></header>
<div class="prices prices--sizes">{sizes k='classique' t='Classique' sub='Pour l’album ou à offrir' cls='price-list--2'}{sizes k='fineart' t='Fine Art' sub='Papier Hahnemühle'}{sizes k='poster' t='Poster' sub='Papier Kodak Lustre'}</div>
<footer><p><strong>Tirages classiques en nombre :</strong> −&nbsp;10&nbsp;% au-delà de 30, −&nbsp;20&nbsp;% au-delà de 60, −&nbsp;30&nbsp;% au-delà de 100.</p><a class="btn" href="/parcours-tirages">Tirer mes photos</a></footer></section>

<section class="panel" id="negatifs" aria-labelledby="negatifs-t"><header><h2 id="negatifs-t">Négatifs déjà développés</h2><p>Pour retrouver les images de vos anciens films.</p></header>
<div class="prices">{prices t='Numériser' sub='Vous recevez des fichiers' list=[['Une vue','1 €'],['Une bande de 4 ou 6 vues','3 €'],['Un film entier','10 €'],['Une vue en haute définition','dès 2,50 €','6 € l’unité jusqu’à 5 vues']]}{prices t='Tirer sur papier' sub='Prix par tirage' list=[['10 × 15 cm','0,80 €'],['13 × 19 cm','1,50 €'],['15 × 23 cm','2 €'],['20 × 30 cm','6 €'],['30 × 45 cm','9 €']]}</div>
<footer><a class="btn" href="/30-negatifs-developpes">Voir ces prestations</a></footer></section>

<section class="panel" id="carnets" aria-labelledby="carnets-t"><header><h2 id="carnets-t">Carnets d’unités</h2><p>Une unité vaut {$unit|eur}. En carnet, elle coûte moins cher et reste valable deux ans.</p></header>
<div class="prices">{$rows=[]}{foreach $packs as $n => $x}{$rows[]=["{$n} unités",$x|eur,"{($x/$n)|eur} l’unité, {($n*$unit-$x)|eur} d’économie"]}{/foreach}{prices t='Le carnet' sub='Pour vos films de l’année' list=$rows}{prices t='Ce que coûte un film' sub='Couleur, noir et blanc ou cinéma' list=[['Développement seul','1 unité'],['Avec images standard','2 unités'],['Avec images HD','3 unités'],['Avec images standard et tirages 10 × 15','4 unités']]}</div>
<footer><p><strong>Exemple :</strong> 5 films développés avec images standard utilisent un carnet de 10.</p></footer></section>

<section class="panel" id="identite" aria-labelledby="identite-t"><header><h2 id="identite-t">Photo d’identité</h2><p>En boutique.</p></header>
<div class="prices">{prices t='La planche' list=[['Papiers français','12 €','8 photos'],['Permis de conduire','15 €','4 photos et code ANTS'],['Papiers étrangers','12 €','4 photos']]}{prices t='En plus' list=[['Fichier numérique','+ 5 €']]}</div>
<footer><a class="btn" href="/content/boutiques">Trouver une boutique</a></footer></section>
</div>
<p class="source">D’après la <a href="https://www.nationphoto.com/fr/content/15-nos-prix" rel="noopener">grille publique</a>, relevée le {$checked}.</p></div>{/block}
