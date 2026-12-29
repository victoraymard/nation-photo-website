<?php
declare(strict_types=1);
error_reporting(E_ALL & ~E_DEPRECATED);
$root = dirname(__DIR__);
$path = rawurldecode(parse_url($_SERVER['REQUEST_URI'], PHP_URL_PATH) ?: '/');

// Fichiers du thème (liste fermée d'extensions, jamais hors du dossier assets)
if (str_starts_with($path, '/themes/latente/assets/')) {
    $base = realpath("$root/themes/latente/assets"); $f = str_contains($path, "\0") ? false : realpath($root.$path);
    $types = ['css'=>'text/css','js'=>'text/javascript','woff2'=>'font/woff2','svg'=>'image/svg+xml','png'=>'image/png','jpg'=>'image/jpeg','webp'=>'image/webp'];
    $ext = pathinfo($path, PATHINFO_EXTENSION);
    if ($f && str_starts_with($f, $base.'/') && isset($types[$ext])) { header('Content-Type: '.$types[$ext].'; charset=utf-8'); header('Cache-Control: no-cache'); readfile($f); return; }
    http_response_code(404); return;
}
require "$root/vendor/smarty/libs/Smarty.class.php"; require "$root/src/Catalog.php"; require "$root/src/Lab.php"; require "$root/src/Prints.php"; require "$root/src/Sessions.php"; require "$root/src/Shops.php"; require "$root/src/Workshops.php";
date_default_timezone_set('Europe/Paris');
if (!Sessions::start()) { http_response_code(503); header_remove('Set-Cookie'); /* le visiteur garde son panier après la panne */ header('Content-Type: text/html; charset=utf-8'); header('Cache-Control: no-store'); header('Retry-After: 30'); echo '<!doctype html><html lang="fr"><meta charset="utf-8"><meta name="viewport" content="width=device-width"><title>Site momentanément indisponible</title><h1>Le site est momentanément indisponible</h1><p>Rechargez la page dans quelques instants.</p></html>'; return; }
$_SESSION['token'] ??= bin2hex(random_bytes(16)); $_SESSION['cart'] ??= [];
// Un panier ouvert avant une évolution du parcours est complété avec les valeurs par défaut
foreach ($_SESSION['cart'] as $k=>$i) if(($i['type']??'')==='lab') $_SESSION['cart'][$k]['options']=Lab::clean($i['options']);
if (isset($_SESSION['order']) && !isset($_SESSION['order']['cart']['back'],$_SESSION['order']['dropShops'])) unset($_SESSION['order']);
$cat = new Catalog("$root/data/products.json");
$sm = new Smarty\Smarty(); $sm->setTemplateDir("$root/themes/latente/templates")->setCompileDir(getenv('SMARTY_COMPILE_DIR') ?: "$root/var/compile"); $sm->setEscapeHtml(true);
$sm->registerPlugin('modifier', 'eur', fn($n)=>number_format((float)$n, fmod((float)$n,1.0)==0.0?0:2, ',', "\u{202F}")."\u{00A0}€");

function cart(Catalog $c): array {
    $l=[]; $t=0; $n=0; $films=0; $post=0; $drops=[]; $works=[]; $quote=false; $physical=false; $buy=false; $back=['scan'=>false,'neg'=>false,'prints'=>false]; $prep=['post'=>[],'drop'=>[]];
    foreach ($_SESSION['cart'] as $k=>$i) {
        if ($i['type']==='lab') { $o=$i['options']; $x=Lab::FORMATS[$o['format']]; $row=['name'=>'Développement, '.mb_strtolower($o['format']==='autre'?Lab::OTHER[$o['other']]:$x[0]),'details'=>array_merge(array_column(Lab::lines($o),0),Lab::details($o)),'unit'=>Lab::price($o),'qty'=>$o['qty'],'max'=>20,'kind'=>$x[1],'tone'=>$x[2],'quote'=>Lab::quote($o),'edit'=>'/parcours-argentique?modifier='.$k]; $films+=$o['qty']; if($o['drop']==='boutique') $drops[$o['shop']]=1; else $post+=$o['qty']; $quote=$quote||$row['quote']; $physical=$physical||Lab::physical($o);
            $back['scan']=$back['scan']||$o['scan']!=='aucun'; $back['neg']=$back['neg']||$o['cut']!=='aucun'; $back['prints']=$back['prints']||$o['prints']!=='aucun'; $prep[$o['drop']==='boutique'?'drop':'post'][$o['format']]=Lab::PREP[$o['format']]; }
        elseif ($i['type']==='print') { $o=$i['options']; $row=['name'=>Prints::TYPES[$o['type']][0].' '.Prints::label($o['format']),'details'=>Prints::details($o),'unit'=>Prints::unit($o),'qty'=>$o['qty'],'max'=>500,'kind'=>'print','tone'=>'sky','edit'=>'/parcours-tirages?modifier='.$k,'note'=>'Maquette : vos photos n’ont pas été envoyées.']; $physical=true; }
        elseif ($i['type']==='workshop') { $o=$i['options']; $p=$c->get($o['id']); if(!$p) continue; $w=Workshops::TYPES[$o['type']]; $row=['name'=>'Atelier, '.mb_strtolower($p['name']),'details'=>Workshops::details($o,$p),'unit'=>$p['price'],'qty'=>$o['qty'],'max'=>Workshops::MAX,'kind'=>$w[1],'tone'=>'sun']; $works[]=['name'=>$p['name'],'details'=>$row['details'],'bring'=>$w[5]]; }
        else { $p=$c->get($i['id']); if(!$p) continue; $row=['name'=>$p['name'],'url'=>$p['url'],'details'=>[$p['detail']],'unit'=>$p['price'],'qty'=>$i['qty'],'max'=>20,'kind'=>$p['kind'],'tone'=>$p['tone']]; $physical=$physical||!$p['digital']; $buy=$buy||in_array($p['cat'],['135','120','jetable']); }
        $row+=['key'=>$k,'type'=>$i['type'],'quote'=>false,'url'=>'','edit'=>'','note'=>'']; $row['total']=round($row['unit']*$row['qty'],2); $t+=$row['total']; $n+=$row['qty']; $l[]=$row;
    }
    return ['lines'=>$l,'total'=>round($t,2),'count'=>$n,'films'=>$films,'post'=>$post,'drops'=>array_keys($drops),'works'=>$works,'parcels'=>(int)ceil($post/4),'suggestLab'=>$buy&&!$films,'physical'=>$physical,'quote'=>$quote,'back'=>$back,'prep'=>$prep];
}
function nav(string $p, int $g): string { return match(true) { $p==='/parcours-argentique'||$g===30=>'dev', $p==='/parcours-tirages'=>'tirages', $p==='/parcours-pellicules'||$g===10=>'films', $p==='/shop'||in_array($g,[20,40,60])=>'shop', $p==='/parcours-ateliers'=>'ateliers', $p==='/content/tarifs'=>'tarifs', default=>'' }; }
/** Choix de cookies : « a » audience, « s » réseaux et publicité, gardé six mois. */
function consent(): array { $c=is_string($_COOKIE['np_consent']??null)?$_COOKIE['np_consent']:null; return ['asked'=>$c!==null,'audience'=>str_contains($c??'','a'),'social'=>str_contains($c??'','s')]; }
/** Retour sûr : uniquement un chemin de ce site. */
function back(string $b): string { return preg_match('#^/(?![/\\\\])[\w./-]*$#',$b)?$b:'/'; }
/** Aide : une seule source pour la page Aide et les réponses du chat. */
function aide(string $root): array { return json_decode(file_get_contents("$root/data/aide.json"),true); }
function posts(string $root): array { return json_decode(file_get_contents("$root/data/blog.json"),true); }
/** Bandeau d'horaires : l'accueil et l'aide. Ailleurs, les horaires sont là où ils servent (boutiques, dépôt d'un film, confirmation). */
const BAR=['/','/content/aide'];
function show(string $tpl, array $v=[], int $code=200): void { global $sm,$cat,$path; http_response_code($code);
    global $root; $brand=json_decode(file_get_contents("$root/themes/latente/config/brand.json"),true); $v['title']=str_replace('Latente',$brand['name'],$v['title']??'Latente');
    $flash=$_SESSION['flash']??null; unset($_SESSION['flash']);
    $sh=Shops::load("$root/data/shops.json");
    $sm->assign($v+['brand'=>$brand,'menu'=>array_intersect_key(Catalog::GROUPS,[10=>1,20=>1,40=>1,60=>1]),'cart'=>cart($cat),'token'=>$_SESSION['token'],'path'=>$path,'groups'=>Catalog::GROUPS,'flash'=>$flash,'checked'=>Catalog::CHECKED,'group'=>null,'q'=>'','found'=>[],'finding'=>false,'bar'=>in_array($path,BAR,true)?Shops::summary($sh):'','contact'=>$sh['nation'],'aide'=>$h=aide($root),'aideJson'=>json_encode($h,JSON_HEX_TAG|JSON_HEX_AMP|JSON_UNESCAPED_UNICODE),'nav'=>nav($path,$v['group']??0),'consent'=>consent(),'photos'=>Catalog::photos(),'nl'=>$_SESSION['nl']??[]]); unset($_SESSION['nl']);
    header('Content-Type: text/html; charset=utf-8'); header("Content-Security-Policy: default-src 'self'; img-src 'self' blob:; style-src 'self' 'unsafe-inline'; frame-ancestors 'self'"); $sm->display($tpl); }
function go(string $u): never { header("Location: $u",true,303); exit; }
$str=fn(string $k,array $a)=>is_string($a[$k]??null)?trim($a[$k]):'';

$post=$_SERVER['REQUEST_METHOD']==='POST';
if ($post && !hash_equals($_SESSION['token'],$str('token',$_POST))) { show('errors/message.tpl',['title'=>'Session expirée','heading'=>'Votre session a expiré','message'=>'Revenez en arrière, rechargez la page et recommencez.'],403); return; }

// --- Panier
if ($post && $path==='/panier/ajouter') { $p=$cat->get((int)$str('id',$_POST)); if(!$p) go('/panier'); if($p['cat']==='ateliers') go('/parcours-ateliers?date='.$p['id']); $k='p'.$p['id'];
    $q=max(1,min(20,(int)$str('qty',$_POST))); $_SESSION['cart'][$k]=['type'=>'product','id'=>$p['id'],'qty'=>min(20,($_SESSION['cart'][$k]['qty']??0)+$q)];
    if($str('js',$_POST)) { $c=cart($cat); header('Content-Type: application/json; charset=utf-8'); header('Cache-Control: no-store'); echo json_encode(['name'=>$p['name'],'qty'=>$_SESSION['cart'][$k]['qty'],'count'=>$c['count'],'total'=>$c['total'],'quote'=>$c['quote']]); return; }
    $_SESSION['flash']="{$p['name']} est dans votre panier."; go('/panier'); }
if ($post && $path==='/panier/labo') { $o=Lab::clean($_POST); $k=$str('key',$_POST); if(!isset($_SESSION['cart'][$k])||$_SESSION['cart'][$k]['type']!=='lab') $k='l'.bin2hex(random_bytes(3));
    if(Lab::nothing($o)) { $_SESSION['draft']=$o; $_SESSION['flash']='Votre pochette n’est pas dans le panier : vous ne recevriez rien.'; go('/parcours-argentique'.(isset($_SESSION['cart'][$k])?'?modifier='.$k:'')); }
    $_SESSION['cart'][$k]=['type'=>'lab','options'=>$o]; $_SESSION['flash']='Votre pochette de développement est dans le panier.'; go('/panier'); }
if ($post && $path==='/panier/tirage') { $o=Prints::clean($_POST); if(!$o) go('/parcours-tirages'); $k=$str('key',$_POST); if(($_SESSION['cart'][$k]['type']??'')!=='print') $k='t'.bin2hex(random_bytes(3)); $_SESSION['cart'][$k]=['type'=>'print','options'=>$o]; $_SESSION['flash']='Vos tirages sont dans le panier.'; go('/panier'); }
if ($post && $path==='/panier/atelier') { if($str('date',$_POST)==='cadeau') { $q=max(1,min(Workshops::MAX,(int)$str('places',$_POST))); $_SESSION['cart']['p22037']=['type'=>'product','id'=>22037,'qty'=>min(20,($_SESSION['cart']['p22037']['qty']??0)+$q)]; $_SESSION['flash']=$q>1?'Vos cartes cadeaux sont dans le panier.':'Votre carte cadeau est dans le panier.'; go('/panier'); }
    $o=Workshops::clean($_POST,$cat); if(!$o) go('/parcours-ateliers'); foreach(['',...array_keys(Workshops::AFTER)] as $x) unset($_SESSION['cart']['a'.$o['id'].$x]); $_SESSION['cart']['a'.$o['id'].$o['after']]=['type'=>'workshop','options'=>$o]; $_SESSION['flash']='Votre place d’atelier est dans le panier.'; go('/panier'); }
// Le panier est un seul formulaire : toutes les quantités sont enregistrées, quel que soit le bouton. Un champ vide ne change rien.
if ($post && $path==='/panier/modifier') { $qs=is_array($_POST['qty']??null)?$_POST['qty']:[]; $done='';
    foreach($_SESSION['cart'] as $k=>$i) { $v=$qs[$k]??null; if(!is_string($v)||!preg_match('/^\d{1,4}$/',$v)) continue; $t=$i['type']; $q=min(['print'=>500,'workshop'=>Workshops::MAX][$t]??20,(int)$v);
        if($q<1) { unset($_SESSION['cart'][$k]); $done='Article retiré du panier.'; continue; }
        if($q===($t!=='product'?$i['options']['qty']:$i['qty'])) continue;
        if($t!=='product') $_SESSION['cart'][$k]['options']['qty']=$q; else $_SESSION['cart'][$k]['qty']=$q; $done='Quantité mise à jour.'; }
    if(isset($_SESSION['cart'][$k=$str('retirer',$_POST)])) { unset($_SESSION['cart'][$k]); $done='Article retiré du panier.'; }
    if($str('action',$_POST)==='commander') go('/commande'); if($done) $_SESSION['flash']=$done; go('/panier'); }

// --- Newsletter, cookies et identification (maquette : rien n'est stocké, le mot de passe n'est jamais lu au-delà de sa longueur)
if ($post && $path==='/newsletter') { $m=mb_substr($str('email',$_POST),0,200); $_SESSION['nl']=filter_var($m,FILTER_VALIDATE_EMAIL)?['ok'=>'Adresse valide. Dans cette maquette, rien n’est enregistré ni envoyé.']:['err'=>'Saisissez une adresse complète, par exemple nom@exemple.fr.','email'=>$m]; go(back($str('back',$_POST)).'#newsletter'); }
if ($post && $path==='/cookies') { $ch=$str('choix',$_POST); $v=$ch==='accepter'?'-as':($ch==='perso'?'-'.(isset($_POST['audience'])?'a':'').(isset($_POST['social'])?'s':''):'-');
    setcookie('np_consent',$v,['expires'=>time()+15552000,'path'=>'/','secure'=>Sessions::https(),'httponly'=>true,'samesite'=>'Lax']); $_SESSION['flash']='Votre choix de cookies est enregistré.'; if($str('js',$_POST)){ unset($_SESSION['flash']); http_response_code(204); return; } go(back($str('back',$_POST))); }
if (in_array($path,['/connexion','/commande/identification'],true)) { $co=$path!=='/connexion'; $mode=$str('mode',$post?$_POST:$_GET); if(!$post&&$co&&$mode!=='connexion') $mode='creer'; $m=mb_substr($str('email',$_POST),0,200); $err=[]; if($co&&!$_SESSION['cart']) go('/panier');
    if($post) { if($co&&$mode==='invite') { session_regenerate_id(true); $_SESSION['who']=['mode'=>'invite','email'=>'']; go('/commande'); }
        $mode=$mode==='creer'?'creer':'connexion'; $n=mb_strlen(is_string($_POST['mdp']??null)?$_POST['mdp']:'');
        if(!filter_var($m,FILTER_VALIDATE_EMAIL)) $err['email']='Saisissez une adresse e-mail complète, par exemple nom@exemple.fr.'; if($n===0) $err['mdp']='Saisissez votre mot de passe.'; elseif($mode==='creer'&&$n<12) $err['mdp']='Choisissez au moins 12 caractères.';
        if(!$err) { if($co) { session_regenerate_id(true); $_SESSION['who']=['mode'=>$mode,'email'=>$m]; go('/commande'); } $_SESSION['flash']='L’espace client n’est pas encore ouvert dans cette maquette. Rien n’a été enregistré.'; go('/connexion'); } }
    show('customer/auth.tpl',['title'=>($err?'Erreur : ':'').($mode==='creer'?'Créer un compte':($co?'Identification':'Mon compte')).' | Latente','checkout'=>$co,'action'=>$path,'mode'=>$mode,'email'=>$m,'err'=>$err],$err?422:200); return; }

$shops=Shops::load("$root/data/shops.json");
switch (true) {
case $path==='/':
    // Hero : une étape du labo au hasard, jamais deux fois de suite la même. ?etape=envoi|dev|scan|tirage|retour force une scène.
    $all=['envoi','dev','scan','tirage','retour']; $scene=$str('etape',$_GET);
    if(!in_array($scene,$all,true)) { $left=array_values(array_diff($all,[$_SESSION['scene']??''])); $scene=$left[random_int(0,count($left)-1)]; } $_SESSION['scene']=$scene;
    show('index.tpl',['scene'=>$scene,'rendus'=>['gold1'=>['p'=>$cat->get(14609),'t'=>'En plein jour, en 120'],'instax'=>['p'=>$cat->get(7511),'t'=>'Au jardin, en instantané'],'portra1'=>['p'=>$cat->get(2427),'t'=>'Au musée, en 120']],'title'=>'Latente, labo photo argentique en ligne','shops'=>$shops]); break;
case $path==='/developper': go('/parcours-argentique'.(($_SERVER['QUERY_STRING']??'')?'?'.$_SERVER['QUERY_STRING']:''));
case $path==='/parcours-argentique':
    $k=$str('modifier',$_GET); $edit=($_SESSION['cart'][$k]['type']??'')==='lab'; $draft=$_SESSION['draft']??null; unset($_SESSION['draft']); $o=$draft??($edit?$_SESSION['cart'][$k]['options']:Lab::clean($_GET));
    show('funnel/envoi.tpl',['title'=>'Faire développer mes films | Latente','o'=>$o,'key'=>$edit?$k:'','nothing'=>$draft!==null,'shops'=>$shops,'fast'=>Lab::fast($o),'lab'=>['drop'=>Lab::DROP,'format'=>Lab::FORMATS,'other'=>Lab::OTHER,'process'=>Lab::PROCESS,'treat'=>Lab::TREAT,'scan'=>Lab::SCAN,'scanner'=>Lab::SCANNERS,'prints'=>Lab::PRINTS,'speed'=>Lab::SPEED,'cut'=>Lab::CUT],'lines'=>Lab::lines($o),'unit'=>Lab::price($o),'quote'=>Lab::quote($o),'rules'=>json_encode(['process'=>Lab::PROCESS,'scan'=>Lab::SCAN,'prints'=>Lab::PRINTS],JSON_HEX_TAG|JSON_HEX_AMP|JSON_UNESCAPED_UNICODE)]); break;
case $path==='/parcours-pellicules': show('funnel/achat.tpl',['title'=>'Acheter une pellicule | Latente','films'=>json_encode(array_map(fn($p)=>[(string)$p['cat'],$p['iso'],$p['process']],array_values(array_filter($cat->find(['group'=>10]),fn($p)=>in_array($p['cat'],['135','120','110','film-instantane'])))),JSON_HEX_TAG|JSON_HEX_AMP|JSON_UNESCAPED_UNICODE)]); break;
case $path==='/parcours-tirages': $k=$str('modifier',$_GET); $edit=($_SESSION['cart'][$k]['type']??'')==='print'; $o=($edit?$_SESSION['cart'][$k]['options']:[])+['type'=>$str('type',$_GET),'format'=>'','finish'=>'brillant','margin'=>'sans','qty'=>1,'photos'=>0];
    show('funnel/tirages.tpl',['title'=>'Tirer mes photos | Latente','types'=>Prints::TYPES,'formats'=>Prints::FORMATS,'from'=>array_map('min',Prints::FORMATS),'start'=>$o['type'],'o'=>$o,'key'=>$edit?$k:'']); break;
case $path==='/shop': $q=mb_substr($str('s',$_GET),0,80); show('catalog/shop.tpl',['finding'=>isset($_GET['s']),'q'=>$q,'found'=>$q===''?[]:$cat->find(['q'=>$q]),'title'=>'Shop | Latente','picks'=>$cat->many([2209,103,14629,2326,14507,21979,22276,22037])]); break;
case $path==='/50-ateliers': go('/parcours-ateliers');
case $path==='/parcours-ateliers':
    $d=$cat->find(['type'=>'ateliers']); foreach($d as &$x) $x['w']=Workshops::type($x); unset($x); $p=$cat->get((int)$str('date',$_GET)); $sel=$p&&$p['cat']==='ateliers'?$p['id']:0; $t=$sel?Workshops::type($p):$str('type',$_GET);
    show('funnel/ateliers.tpl',['title'=>'Réserver un atelier | Latente','types'=>Workshops::TYPES,'after'=>Workshops::AFTER,'place'=>Workshops::PLACE,'dates'=>$d,'has'=>array_fill_keys(array_column($d,'w'),true),'type'=>isset(Workshops::TYPES[$t])?$t:'dev','sel'=>$sel]); break;
case $path==='/blog': show('cms/blog.tpl',['title'=>'Blog | Latente','posts'=>posts($root)]); break;
case (bool)preg_match('#^/blog/([a-z-]+)$#',$path,$m) && isset(posts($root)[$m[1]]): $ps=posts($root); show('cms/article.tpl',['title'=>$ps[$m[1]]['title'].' | Latente','a'=>$ps[$m[1]],'more'=>array_slice(array_diff_key($ps,[$m[1]=>1]),0,3,true)]); break;
case $path==='/content/a-propos': show('cms/a-propos.tpl',['title'=>'À propos | Latente','shops'=>$shops]); break;
case $path==='/panier': show('checkout/cart.tpl',['title'=>'Panier | Latente']); break;
case $path==='/commande':
    $c=cart($cat); if(!$c['lines']) go('/panier'); $who=$_SESSION['who']??null; if(!$who) go('/commande/identification'); $err=[]; $f=['email'=>$who['email'],'prenom'=>'','nom'=>'','retour'=>'domicile','adresse'=>'','cp'=>'','ville'=>'','boutique'=>'','accord'=>'']; if($c['drops']&&!$c['post']) { $f['retour']='boutique'; $f['boutique']=$c['drops'][0]; }
    if ($post) { foreach($f as $k=>$_) $f[$k]=mb_substr($str($k,$_POST),0,200);
        if(!filter_var($f['email'],FILTER_VALIDATE_EMAIL)) $err['email']='Saisissez une adresse e-mail complète, par exemple nom@exemple.fr.';
        if($f['prenom']==='') $err['prenom']='Indiquez votre prénom.'; if($f['nom']==='') $err['nom']='Indiquez votre nom : le labo l’écrit sur votre pochette.';
        if($c['physical']) { if($f['retour']==='boutique'){ if(!isset($shops[$f['boutique']])) $err['boutique']='Choisissez la boutique où récupérer votre commande.'; }
            else { $f['retour']='domicile'; if($f['adresse']==='') $err['adresse']='Indiquez le numéro et la rue.'; if(!preg_match('/^\d{5}$/',$f['cp'])) $err['cp']='Le code postal comporte 5 chiffres.'; if($f['ville']==='') $err['ville']='Indiquez la ville.'; } }
        if($f['accord']==='') $err['accord']='Cochez cette case pour terminer la simulation.';
        if(!$err) { $ship=$c['physical']&&$f['retour']==='domicile'?4.9:0; $_SESSION['order']=['ref'=>'NP-'.strtoupper(bin2hex(random_bytes(3))),'prenom'=>$f['prenom'],'nom'=>$f['nom'],'cart'=>$c,'ship'=>$ship,'total'=>$c['total']+$ship,'dropShops'=>array_values(array_intersect_key($shops,array_flip($c['drops']))),'shop'=>$f['retour']==='boutique'?($shops[$f['boutique']]??null):null]; $_SESSION['cart']=[]; unset($_SESSION['who']); go('/commande/confirmation'); } }
    show('checkout/checkout.tpl',['title'=>($err?'Erreur : ':'').'Commande | Latente','who'=>$who,'f'=>$f,'err'=>$err,'shops'=>$shops,'ship'=>4.9],$err?422:200); break;
case $path==='/commande/confirmation': if(empty($_SESSION['order'])) go('/'); show('checkout/order-confirmation.tpl',['title'=>'Commande enregistrée | Latente','order'=>$_SESSION['order']]); break;
// Recherche : elle se déplie dans le menu. Seul le contenu déplié est servi ici ; l'ancienne adresse mène au Shop, recherche ouverte.
case $path==='/recherche': go('/shop?'.http_build_query(['s'=>mb_substr($str('s',$_GET),0,80)]));
case $path==='/recherche/resultats': $q=mb_substr($str('s',$_GET),0,80); $sm->assign(['q'=>$q,'found'=>$q===''?[]:$cat->find(['q'=>$q])]); header('Content-Type: text/html; charset=utf-8'); header('Cache-Control: no-store'); $sm->display('_partials/search-results.tpl'); break;
case $path==='/content/tarifs': 
    show('cms/tarifs.tpl',['title'=>'Tarifs | Latente','papers'=>Prints::FORMATS,'unit'=>Lab::UNIT,'lab'=>['scan'=>Lab::SCAN,'prints'=>Lab::PRINTS,'process'=>Lab::PROCESS],'packs'=>Lab::PACKS]); break;
case $path==='/content/boutiques': show('cms/boutiques.tpl',['title'=>'Boutiques | Latente','shops'=>$shops]); break;
case $path==='/content/aide': show('cms/aide.tpl',['title'=>'Aide | Latente']); break;
case $path==='/content/credits': show('cms/credits.tpl',['title'=>'Crédits photo | Latente']); break;
case $path==='/content/cookies': show('cms/cookies.tpl',['title'=>'Cookies | Latente']); break;
case $path==='/connexion/mot-de-passe': show('errors/message.tpl',['title'=>'Mot de passe oublié | Latente','heading'=>'Mot de passe oublié','message'=>'Cette étape arrivera avec l’espace client. En attendant, vous pouvez commander en tant qu’invité.']); break;
case $path==='/content/prototype': show('cms/prototype.tpl',['title'=>'À propos du prototype | Latente']); break;
case (bool)preg_match('#^/(\d+)-([a-z-]+)$#',$path,$m) && isset(Catalog::GROUPS[(int)$m[1]]):
    $gid=(int)$m[1]; $g=Catalog::GROUPS[$gid]; $f=['group'=>$gid]; foreach(['type','process','iso','sort'] as $k) $f[$k]=$str($k,$_GET);
    if(!isset($g['types'][$f['type']])) $f['type']=''; if(!isset(Catalog::LOOK[$f['process']])) $f['process']=''; if(!isset(Catalog::LIGHT[$f['iso']])) $f['iso']=''; if(!isset(Catalog::SORT[$f['sort']])) $f['sort']='';
    if($f['type']==='film-instantane') $f['process']=$f['iso']=''; // ni procédé ni sensibilité : le parcours sans JavaScript les envoie quand même
    show('catalog/category.tpl',['title'=>($f['type']?$g['types'][$f['type']]:$g['name']).' | Latente','group'=>$gid,'g'=>$g,'f'=>$f,'products'=>$cat->find($f),'facets'=>$cat->facets($f,"/$gid-{$g['slug']}")]); break;
case (bool)preg_match('#^/[a-z-]+/(\d+)-[a-z0-9-]+\.html$#',$path,$m) && ($p=$cat->get((int)$m[1])):
    if($p['cat']==='ateliers') go('/parcours-ateliers?date='.$p['id']);
    if($p['url']!==$path){ header('Location: '.$p['url'],true,301); exit; }
    $dev=in_array($p['cat'],['135','120','jetable'])&&isset(Lab::PROCESS[$p['process']])?'/parcours-argentique?format='.$p['cat'].'&process='.$p['process']:'';
    // Compléments utiles d'un côté, alternatives de la même famille de l'autre
    $mix=['135'=>[14629,22276],'120'=>[22278,7833],'110'=>[22277],'film-instantane'=>[21979,22279],'plan-film'=>[7847,7842],'super-8'=>[22492],'jetable'=>[22276],'compact'=>[2209,2326,7549],'appareil-instantane'=>[7365,7359,22277],'papier'=>[7847,7714],'chimie'=>[2326,7833],'piles'=>[14507,2209],'albums'=>[103,22163],'livres'=>[2318,22279],'cartes-cadeaux'=>[103,21979],'numerisation'=>[7181,22276],'retirages'=>[22276,22278]][$p['cat']]??[];
    if($p['kind']==='instantcam'&&str_contains($p['name'],'Instax')) $mix=[2836,22277]; if($p['cat']==='film-instantane'&&str_contains($p['name'],'Instax')) $mix=[7010,22279];
    $with=$cat->many(array_diff($mix,[$p['id']])); $var=$cat->variants($p); $seen=array_merge([$p['id']],array_column($with,'id'),array_column($var['items']??[],'id'));
    $near=array_values(array_filter($cat->find(['type'=>$p['cat']]),fn($x)=>!in_array($x['id'],$seen)));
    usort($near,fn($a,$b)=>[$a['process']!==$p['process'],abs($a['iso']-$p['iso'])]<=>[$b['process']!==$p['process'],abs($b['iso']-$p['iso'])]); $near=array_slice($near,0,4);
    // Vraies photos montrant le rendu : seulement quand le procédé correspond
    $ph=Catalog::photos(); $kind=$p['process']==='bw'||str_contains($p['name'],'B&W')?'bw':$p['process']; $see=match(true) { $p['cat']==='numerisation'=>['neg','pos'], in_array($p['cat'],['papier','retirages'])=>['labo3','labo1'], $p['cat']==='chimie'=>['labo1','labo3'], $p['cat']==='compact'=>['gold1','portra1'], $p['cat']==='appareil-instantane'=>['instax'], $p['cat']==='film-instantane'=>$kind==='bw'?[]:['instax'], $kind==='c41'=>['gold1','portra1'], $kind==='bw'&&$p['cat']!=='super-8'=>['labo3'], default=>[] };
    show('catalog/product.tpl',['title'=>$p['name'].' | Latente','p'=>$p,'group'=>$p['group'],'dev'=>$dev,'with'=>$with,'near'=>$near,'variants'=>$var,'ship'=>4.9,'scenes'=>array_map(fn($k)=>$ph[$k],$see)]); break;
default: show('errors/404.tpl',['title'=>'Page introuvable | Latente'],404);
}
