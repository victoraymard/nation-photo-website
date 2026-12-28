{extends file='layouts/layout-full-width.tpl'}
{block name='body_class'}page-cfg{/block}
{block name='content'}
<div class="wrap" data-funnel>
  <header class="cat-head cat-head--list"><div><h1>Acheter une pellicule</h1><p>Trois questions, et le shop s’ouvre sur les films qui vous vont.</p></div><a class="btn btn--line" href="/10-pellicules">Voir toutes les pellicules</a></header>
  <form id="find" class="cfg" action="/10-pellicules">
    <div class="cfg__qs">
      <section class="q is-open">{include file='funnel/step.tpl' n=1 t='Appareil' q='Quel est votre appareil ?'}<div class="q__body" id="q1-b"><fieldset><legend class="vh">Format</legend><div class="opts opts--v">
        {foreach [['135','canister','35 mm','Le plus courant : reflex, compact'],['120','roll','Moyen format','Rouleau 120 : Holga, Rolleiflex'],['110','cart110','Appareil de poche','Cassette 110'],['film-instantane','instant','Instantané','Polaroid ou Instax']] as $x}<label class="opt"><input type="radio" name="type" value="{$x[0]}"{if $x@first} checked{/if}>{include file='_partials/illustration.tpl' kind=$x[1] iso=0}<span class="opt__t">{$x[2]}</span><span class="opt__d">{$x[3]}</span></label>{/foreach}</div></fieldset><p class="aside-link">Vous hésitez ? Une petite cartouche en métal, c’est du 35 mm.</p></div></section>
      <section class="q">{include file='funnel/step.tpl' n=2 t='Lumière' q='Où prendrez-vous vos photos ?'}<div class="q__body" id="q2-b"><fieldset><legend class="vh">Lumière</legend><div class="opts opts--v">
        {foreach [['','Un peu partout','Toutes les sensibilités','sunmoon'],['bas','En plein soleil','Moins de 200 ISO','sun'],['moyen','Dehors, par tous les temps','200 à 400 ISO','cloud'],['haut','En intérieur ou le soir','Plus de 400 ISO','moon']] as $x}<label class="opt"><input type="radio" name="iso" value="{$x[0]}"{if $x@first} checked{/if}>{include file='_partials/illustration.tpl' kind=$x[3] iso=0}<span class="opt__t">{$x[1]}</span><span class="opt__d">{$x[2]}</span><span class="opt__p" data-n></span></label>{/foreach}</div></fieldset></div></section>
      <section class="q">{include file='funnel/step.tpl' n=3 t='Rendu' q='Quel rendu vous attire ?'}<div class="q__body" id="q3-b"><fieldset><legend class="vh">Rendu</legend><div class="opts opts--v">
        {foreach [['c41','Couleur','Négatif couleur','c41'],['bw','Noir et blanc','Négatif noir et blanc','bw'],['','Les deux me vont','Couleur et noir et blanc','all']] as $x}<label class="opt"><input type="radio" name="process" value="{$x[0]}"{if $x@first} checked{/if}><span class="thumb thumb--{$x[3]}" aria-hidden="true">{include file='_partials/photo.tpl' ph=$photos.pos alt=''}</span><span class="opt__t">{$x[1]}</span><span class="opt__d">{$x[2]}</span><span class="opt__p" data-n></span></label>{/foreach}</div></fieldset></div></section>
      {include file='funnel/nav.tpl' total=false}<noscript><button class="btn">Voir les pellicules</button></noscript>
    </div>
    <div class="cfg__side">
      <figure class="stage stage--live"><div class="table table--look" id="stage">
        {foreach [['135','canister','pos','35 mm : une image de 24 × 36 mm.',22,1.5],['120','roll','gold1','120 : une image de 6 × 6 cm, bien plus grande qu’en 35 mm.',34,1],['110','cart110','pos','110 : une image de 13 × 17 mm, toute petite, avec du grain.',10.5,1.31],['film-instantane','instant','instax','Instantané : la photo se révèle toute seule, sans labo.',34,1]] as $x}<div class="look look--fmt" data-look="f{$x[0]}" data-cap="{$x[3]}" style="--iw:{$x[4]}cqw;--ir:{$x[5]}"{if !$x@first} hidden{/if}>{include file='_partials/illustration.tpl' kind=$x[1] iso=0}{include file='_partials/photo.tpl' ph=$photos[$x[2]] alt='' eager=1}</div>{/foreach}
        {foreach ['gold1'=>'Dehors, à la lumière du jour','pos'=>'Dehors, même sous les nuages','portra1'=>'À l’intérieur, il faut une pellicule plus sensible','labo3'=>'Un tirage noir et blanc, dans son bac'] as $k => $c}<div class="look" data-look="{$k}" data-cap="{$c}" hidden>{include file='_partials/photo.tpl' ph=$photos[$k] eager=1}</div>{/foreach}
        {foreach ['jour-nuit'=>['gold1','portra1','De jour comme à l’intérieur'],'deux'=>['pos','labo3','En couleur, et en noir et blanc']] as $k => $x}<div class="look look--duo" data-look="{$k}" data-cap="{$x[2]}" hidden>{include file='_partials/photo.tpl' ph=$photos[$x[0]] eager=1}{include file='_partials/photo.tpl' ph=$photos[$x[1]] eager=1}</div>{/foreach}
      </div><figcaption id="get">35 mm : une image de 24 × 36 mm.</figcaption></figure>
    </div>
    <p class="vh" role="status" id="live"></p>
  </form><script type="application/json" id="films">{$films nofilter}</script>
</div>
{/block}
