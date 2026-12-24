{* Une étape du labo, un geste. $scene est tirée au hasard dans index.php ; --x porte l'avancement, de 0 à 100 %. *}
{$steps = ['envoi'=>[10,'Envoi','Glissez vos films dans la boîte','C’est parti pour le labo','Poster l’enveloppe de films','du chemin'],
'dev'=>[60,'Développement','Tirez le film à travers les trois bains','Vos images sont là, en négatif','Tirer le film à travers les trois bains','du film tiré'],
'scan'=>[58,'Scan','Glissez pour révéler l’image','','Du négatif à l’image','révélé'],
'tirage'=>[22,'Tirage','Remuez le bain pour faire monter l’image','L’image est là, on rallume','Faire monter l’image dans le bain','révélé'],
'retour'=>[24,'Réception','Déchirez la bande pour ouvrir l’enveloppe','Vos tirages et vos négatifs, chez vous','Ouvrir l’enveloppe','ouvert']]}{$s = $steps[$scene]}
<div class="promise__print" data-scene="{$scene}">
  <div class="reveal__frame sc sc--{$scene}" style="--x: {$s[0]}%; --n: {$s[0]}">
  {if $scene == 'envoi'}
    <svg class="sc__art" viewBox="0 0 1168 742" aria-hidden="true"><path class="wall" d="M0 150h1168M0 340h1168M0 530h1168M0 712h1168M210 0v150M520 150v190M150 340v190M420 530v182M1110 150v190"/>
      <g class="post"><rect x="640" y="84" width="400" height="606" rx="14"/><path class="post__cap" d="M622 112V74q0-38 38-38h360q38 0 38 38v38z"/><text x="840" y="170">LETTRES</text><rect class="post__slot" x="650" y="196" width="380" height="40" rx="8"/><path class="post__lip" d="M650 196h380"/>
      <rect class="post__card" x="700" y="330" width="280" height="250" rx="6"/><g class="post__txt"><text x="840" y="382">Heures des levées</text><path d="M730 420h220M730 460h220M730 500h220M730 540h130"/></g><path class="post__ok" d="m770 458 50 52 96-112"/><circle cx="840" cy="636" r="13"/><path class="post__key" d="M840 636v26"/></g></svg>
    <div class="sc__drop" aria-hidden="true"><div class="sc__send"><i></i><span>{include file='_partials/illustration.tpl' kind='canister' iso=400}{include file='_partials/illustration.tpl' kind='canister' iso=200}</span><div><img src="/themes/latente/assets/logo-nation-photo.png" alt=""><b></b></div></div></div>
    <div class="sc__zone"><span class="sc__knob"></span>
  {elseif $scene == 'dev'}
    {* Le film suit un seul tracé : --n fait avancer l'amorce, les vues et la poignée le long de ce zigzag. *}
    {$zig = 'M100 150H184A56 56 0 0 1 240 206V500A56 56 0 0 0 352 500V206A56 56 0 0 1 464 206V500A56 56 0 0 0 576 500V206A56 56 0 0 1 688 206V500A56 56 0 0 0 800 500V206A56 56 0 0 1 856 150H1098'}
    <svg class="sc__art" viewBox="0 0 1168 742" aria-hidden="true"><defs>
      <linearGradient id="z-film" gradientUnits="userSpaceOnUse" x1="200" x2="620" y1="0" y2="0"><stop stop-color="#a79f97"/><stop offset=".35" stop-color="#a79f97"/><stop offset="1" stop-color="#b9622a"/></linearGradient>
      <linearGradient id="z-fade" gradientUnits="userSpaceOnUse" x1="250" x2="560" y1="0" y2="0"><stop stop-color="#000"/><stop offset="1" stop-color="#fff"/></linearGradient>
      <mask id="z-cut" maskUnits="userSpaceOnUse" x="0" y="0" width="1168" height="742"><path class="zig zig--cut" d="{$zig}" pathLength="100"/></mask>
      <mask id="z-see" maskUnits="userSpaceOnUse" x="0" y="0" width="1168" height="742"><path fill="url(#z-fade)" d="M0 0h1168v742H0z"/></mask></defs>
      <g mask="url(#z-cut)"><path class="zig" d="{$zig}" stroke="url(#z-film)" stroke-width="100"/><path class="zig zig--holes" d="{$zig}" stroke-width="90"/><path class="zig" d="{$zig}" stroke="url(#z-film)" stroke-width="72"/>
        <g mask="url(#z-see)">{for $i=0 to 27}<image class="view" style="--i: {$i}" href="/themes/latente/assets/photos/film-{$i % 3 + 1}.jpg" x="-48" y="-32" width="96" height="64"/>{/for}</g></g>
      {foreach [['Révélateur',192,'a'],['Fixateur',416,'b'],['Lavage',640,'c']] as $t}<g class="tank tank--{$t[2]}"><path d="M{$t[1]} 300h208v372q0 20-20 20h-168q-20 0-20-20z"/><path class="tank__wall" d="M{$t[1]} 262v410q0 20 20 20h168q20 0 20-20V262"/><text x="{$t[1] + 104}" y="658">{$t[0]}</text></g>{/foreach}
      <g class="roll"><circle cx="296" cy="500" r="13"/><circle cx="408" cy="206" r="13"/><circle cx="520" cy="500" r="13"/><circle cx="632" cy="206" r="13"/><circle cx="744" cy="500" r="13"/></g>
      <g class="can"><path d="M58 34h44v36H58z"/><rect x="16" y="62" width="128" height="250" rx="10"/><path class="can__label" d="M16 88h128v144H16z"/><text x="80" y="180">400</text></g>
      <g class="loupe"><circle cx="1000" cy="450" r="128"/><clipPath id="z-l"><circle cx="1000" cy="450" r="116"/></clipPath><image href="/themes/latente/assets/photos/film-1.jpg" x="806" y="332" width="354" height="236" clip-path="url(#z-l)"/><path d="m1088 546 56 62"/></g>
      <g class="grip"><circle r="54"/><path d="m-9-20 20 20-20 20"/></g></svg>
    <div class="sc__zone">
  {elseif $scene == 'scan'}
    <div class="reveal__pos">{include file='_partials/photo.tpl' ph=$photos.pos eager=1}</div><div class="reveal__neg">{include file='_partials/photo.tpl' ph=$photos.neg alt='' eager=1}</div><span class="reveal__bar"></span>
  {elseif $scene == 'tirage'}
    <div class="sc__tray"><div class="sc__paper"><div>{include file='_partials/photo.tpl' ph=$photos.pos alt='' eager=1}</div></div><i class="sc__wave"></i></div><i class="sc__red"></i>
  {else}
    <div class="sc__back"></div>
    <div class="sc__mail"><span class="sc__negs">{include file='_partials/photo.tpl' ph=$photos.neg alt='' eager=1}{include file='_partials/photo.tpl' ph=$photos.neg alt='' eager=1}</span><span>{include file='_partials/photo.tpl' ph=$photos.gold1 alt='' eager=1}</span><span>{include file='_partials/photo.tpl' ph=$photos.pos alt='' eager=1}</span></div>
    <div class="sc__front" aria-hidden="true"><img src="/themes/latente/assets/logo-nation-photo.png" alt=""><i></i><b></b></div>
    <div class="sc__zone"><i class="sc__tape"></i><i class="sc__torn"></i><span class="sc__knob"></span>
  {/if}
    <input id="rev" type="range" min="0" max="100" value="{$s[0]}" aria-label="{$s[4]}" aria-valuetext="{$s[0]} % {$s[5]}" data-unit="{$s[5]}">
  {if in_array($scene, ['envoi', 'dev', 'retour'])}</div>{/if}
  </div>
  <p><strong>{$s[1]}</strong> <span data-hint data-done="{$s[3]}">{$s[2]}</span></p>
</div>
