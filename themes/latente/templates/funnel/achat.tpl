{extends file='layouts/layout-full-width.tpl'}
{block name='body_class'}page-cfg{/block}
{block name='content'}
<div class="wrap" data-funnel>
  <header class="cat-head cat-head--list"><div><h1>Acheter une pellicule</h1><p>Trois questions, et les films qui vous vont s’affichent juste en dessous.</p></div><a class="btn btn--line" href="/10-pellicules">Voir toutes les pellicules</a></header>
  <form id="find" class="cfg" action="/10-pellicules">
    <div class="cfg__qs">
      <section class="q is-open">{include file='funnel/step.tpl' n=1 t='Appareil' q='Quel est votre appareil ?'}<div class="q__body" id="q1-b"><fieldset><legend class="vh">Format</legend><div class="opts opts--v">
        {foreach [['135','canister','35 mm','Le plus courant : reflex, compact'],['120','roll','Moyen format','Rouleau 120 : Holga, Rolleiflex'],['110','cart110','Appareil de poche','Cassette 110'],['film-instantane','instant','Instantané','Polaroid ou Instax']] as $x}<label class="opt"><input type="radio" name="type" value="{$x[0]}"{if $x@first} checked{/if}>{include file='_partials/illustration.tpl' kind=$x[1] iso=0}<span class="opt__t">{$x[2]}</span><span class="opt__d">{$x[3]}</span></label>{/foreach}</div></fieldset><p class="aside-link">Vous hésitez ? Une petite cartouche en métal, c’est du 35 mm.</p></div></section>
      <section class="q">{include file='funnel/step.tpl' n=2 t='Lumière' q='Où prendrez-vous vos photos ?'}<div class="q__body" id="q2-b"><fieldset><legend class="vh">Lumière</legend><div class="opts">
        {foreach [['','Un peu partout','Toutes les sensibilités'],['bas','En plein soleil','Moins de 200 ISO'],['moyen','Dehors, par tous les temps','200 à 400 ISO'],['haut','En intérieur ou le soir','Plus de 400 ISO']] as $x}<label class="opt"><input type="radio" name="iso" value="{$x[0]}"{if $x@first} checked{/if}><span class="opt__t">{$x[1]}</span><span class="opt__d">{$x[2]}</span><span class="opt__p" data-n></span></label>{/foreach}</div></fieldset></div></section>
      <section class="q">{include file='funnel/step.tpl' n=3 t='Rendu' q='Quel rendu vous attire ?'}<div class="q__body" id="q3-b"><fieldset><legend class="vh">Rendu</legend><div class="opts opts--v">
        {foreach [['','Les deux me vont','Couleur ou noir et blanc','all'],['c41','Couleur','Négatif couleur','c41'],['bw','Noir et blanc','Négatif noir et blanc','bw']] as $x}<label class="opt"><input type="radio" name="process" value="{$x[0]}"{if $x@first} checked{/if}><span class="thumb thumb--{$x[3]}" aria-hidden="true">{include file='_partials/photo.tpl' ph=$photos.pos alt=''}</span><span class="opt__t">{$x[1]}</span><span class="opt__d">{$x[2]}</span><span class="opt__p" data-n></span></label>{/foreach}</div></fieldset></div></section>
      {include file='funnel/nav.tpl' total=false}<noscript><button class="btn">Voir les pellicules</button></noscript>
    </div>
    <div class="cfg__side">
      <figure class="stage"><div class="table table--look" id="stage">{foreach ['films'=>'','gold1'=>'Dehors, à la lumière du jour','portra1'=>'À l’intérieur, il faut une pellicule plus sensible','labo3'=>'Un tirage noir et blanc, dans son bac','instax'=>'Pris avec un Instax Square, au jardin'] as $k => $c}<div class="look" data-look="{$k}" data-cap="{$c}"{if !$c@first} hidden{/if}>{include file='_partials/photo.tpl' ph=$photos[$k] eager=1}</div>{/foreach}</div><figcaption id="get">Chaque pellicule a ses couleurs.</figcaption></figure>
    </div>
    <p class="vh" role="status" id="live"></p>
  </form>
  <section class="found js-only" id="results" aria-labelledby="res-t"><header class="found__h"><h2 id="res-t" tabindex="-1">Vos pellicules</h2><a id="all" href="/10-pellicules">Les voir toutes</a></header><ul class="grid grid--4">{foreach $films as $p}<li class="pick" data-cat="{$p.cat}" data-iso="{$p.iso}" data-p="{$p.process}" hidden>{include file='_partials/product-miniature.tpl' h='h3'}</li>{/foreach}</ul></section>
</div>
{/block}
