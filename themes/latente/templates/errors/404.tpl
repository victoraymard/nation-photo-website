{extends file='layouts/layout-full-width.tpl'}
{* Un film vierge, une fois développé, est une bande orange sans image : c'est ce que montre le dessin. Les vues portent les numéros 4, 0 et 4.
   Toucher une vue déclenche un éclair, et rien n’apparaît : le film reste vierge. *}
{block name='content'}<div class="wrap blank">
<div class="blank__txt"><h1>Film vierge</h1><p class="blank__lead">Aucune photo n’a été trouvée sur votre pellicule.</p><p>Erreur 404 : la page demandée n’existe pas ou a changé d’adresse.</p>
<div class="row"><a class="btn" href="/">Retour à l’accueil</a><button class="btn btn--line js-find" type="submit" form="search" aria-controls="finder" aria-expanded="false">Rechercher une référence</button></div></div>
<div class="blank__play" role="group" aria-label="Film vierge de trois vues"><div class="blank__film"><svg viewBox="0 0 780 260" aria-hidden="true" focusable="false">
<defs><pattern id="perfos" x="158" y="38" width="24" height="172" patternUnits="userSpaceOnUse"><rect x="5" width="14" height="12" rx="3"/></pattern><clipPath id="fente"><path d="M146 0h634v260H146z"/></clipPath></defs>
<g clip-path="url(#fente)"><g class="blank__strip"><path class="blank__base" d="M140 30h634v200H140z"/><path fill="url(#perfos)" d="M158 38h600v12H158zM158 210h600v12H158z"/>
{foreach ['4','0','4'] as $n}{$x=170+$n@index*198}<rect class="blank__view" x="{$x}" y="80" width="186" height="122" rx="3"/><text x="{$x+4}" y="72">{$n}</text><path class="blank__aim" d="M{$x+22} 114v-14h14M{$x+150} 100h14v14M{$x+164} 168v14h-14M{$x+36} 182h-14v-14M{$x+93} 131v20M{$x+83} 141h20"/><path class="blank__mark" d="M{$x+24} 57l11 7-11 7z"/>{/foreach}</g></g>
<g class="blank__can"><path class="blank__cap" d="M58 4h40v16H58zM58 240h40v16H58z"/><path class="blank__body" d="M14 26h132v208H14z"/><path class="blank__cap" d="M6 16h146v20H6zM6 224h146v20H6zM138 36h14v188h-14z"/><text x="76" y="122">NATION</text><text x="76" y="150">PHOTO</text></g>
</svg>
{for $i=0 to 2}<button class="blank__shot" type="button" style="--i:{$i}" aria-label="Prendre une photo sur la vue {$i+1}"></button>{/for}</div><p class="vh" role="status"></p></div></div>{/block}
