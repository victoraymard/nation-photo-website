<?php
declare(strict_types=1);
error_reporting(E_ALL & ~E_DEPRECATED);
$root = dirname(__DIR__);
$path = rawurldecode(parse_url($_SERVER['REQUEST_URI'], PHP_URL_PATH) ?: '/');

// Fichiers du thème (liste fermée d'extensions, jamais hors du dossier assets)
if (str_starts_with($path, '/themes/latente/assets/')) {
    $base = realpath("$root/themes/latente/assets"); $f = realpath($root.$path);
    $types = ['css'=>'text/css','js'=>'text/javascript','woff2'=>'font/woff2','svg'=>'image/svg+xml'];
    $ext = pathinfo($path, PATHINFO_EXTENSION);
    if ($f && str_starts_with($f, $base.'/') && isset($types[$ext])) { header('Content-Type: '.$types[$ext].'; charset=utf-8'); header('Cache-Control: no-cache'); readfile($f); return; }
    http_response_code(404); return;
}
require "$root/vendor/smarty/libs/Smarty.class.php"; require "$root/src/Catalog.php"; require "$root/src/Lab.php";
date_default_timezone_set('Europe/Paris');
session_name('latente'); session_start(['cookie_httponly'=>true,'cookie_samesite'=>'Lax']);
$_SESSION['token'] ??= bin2hex(random_bytes(16)); $_SESSION['cart'] ??= [];
$cat = new Catalog("$root/data/products.json");
$sm = new Smarty\Smarty(); $sm->setTemplateDir("$root/themes/latente/templates")->setCompileDir("$root/var/compile"); $sm->setEscapeHtml(true);
$sm->registerPlugin('modifier', 'eur', fn($n)=>number_format((float)$n, fmod((float)$n,1.0)==0.0?0:2, ',', "\u{202F}")."\u{00A0}€");

function cart(Catalog $c): array {
    $l=[]; $t=0; $n=0; $films=0;
    foreach ($_SESSION['cart'] as $k=>$i) {
        if ($i['type']==='lab') { $o=$i['options']; $u=Lab::price($o); $row=['key'=>$k,'type'=>'lab','name'=>'Développement, '.mb_strtolower(Lab::FORMATS[$o['format']][0]),'options'=>$o,'lines'=>Lab::lines($o),'unit'=>$u,'qty'=>$o['qty'],'kind'=>Lab::FORMATS[$o['format']][1],'tone'=>Lab::FORMATS[$o['format']][2],'cut'=>Lab::CUT[$o['cut']][0]]; $films+=$o['qty']; }
        else { $p=$c->get($i['id']); if(!$p) continue; $row=['key'=>$k,'type'=>'product','name'=>$p['name'],'p'=>$p,'unit'=>$p['price'],'qty'=>$i['qty'],'kind'=>$p['kind'],'tone'=>$p['tone']]; }
        $row['total']=$row['unit']*$row['qty']; $t+=$row['total']; $n+=$row['qty']; $l[]=$row;
    }
    $buy=array_filter($l,fn($r)=>$r['type']==='product'&&in_array($r['p']['cat'],['135','120','jetable']));
    return ['lines'=>$l,'total'=>$t,'count'=>$n,'films'=>$films,'parcels'=>(int)ceil($films/4),'suggestLab'=>$buy&&!$films,'physical'=>(bool)array_filter($l,fn($r)=>$r['type']==='lab'||!$r['p']['digital'])];
}
function show(string $tpl, array $v=[], int $code=200): void { global $sm,$cat,$path; http_response_code($code);
    $flash=$_SESSION['flash']??null; unset($_SESSION['flash']);
    $sm->assign($v+['title'=>'Latente','cart'=>cart($cat),'token'=>$_SESSION['token'],'path'=>$path,'groups'=>Catalog::GROUPS,'flash'=>$flash,'checked'=>Catalog::CHECKED,'group'=>null,'q'=>'']);
    header('Content-Type: text/html; charset=utf-8'); header("Content-Security-Policy: default-src 'self'; style-src 'self' 'unsafe-inline'; frame-ancestors 'self'"); $sm->display($tpl); }
function go(string $u): never { header("Location: $u",true,303); exit; }
$str=fn(string $k,array $a)=>is_string($a[$k]??null)?trim($a[$k]):'';

$post=$_SERVER['REQUEST_METHOD']==='POST';
if ($post && !hash_equals($_SESSION['token'],$str('token',$_POST))) { show('errors/message.tpl',['title'=>'Session expirée','heading'=>'Votre session a expiré','message'=>'Revenez en arrière, rechargez la page et recommencez.'],403); return; }

// --- Panier
if ($post && $path==='/panier/ajouter') { $p=$cat->get((int)$str('id',$_POST)); if(!$p) go('/panier'); $k='p'.$p['id'];
    $q=max(1,min(20,(int)$str('qty',$_POST))); $_SESSION['cart'][$k]=['type'=>'product','id'=>$p['id'],'qty'=>min(20,($_SESSION['cart'][$k]['qty']??0)+$q)];
    $_SESSION['flash']="{$p['name']} est dans votre panier."; go('/panier'); }
if ($post && $path==='/panier/labo') { $o=Lab::clean($_POST); $k=$str('key',$_POST); if(!isset($_SESSION['cart'][$k])||$_SESSION['cart'][$k]['type']!=='lab') $k='l'.bin2hex(random_bytes(3));
    $_SESSION['cart'][$k]=['type'=>'lab','options'=>$o]; $_SESSION['flash']='Votre pochette de développement est dans le panier.'; go('/panier'); }
if ($post && $path==='/panier/modifier') { $k=$str('key',$_POST); if(isset($_SESSION['cart'][$k])) { $q=(int)$str('qty',$_POST);
    if($str('action',$_POST)==='supprimer'||$q<1) { unset($_SESSION['cart'][$k]); $_SESSION['flash']='Article retiré du panier.'; }
    else { $q=min(20,$q); if($_SESSION['cart'][$k]['type']==='lab') $_SESSION['cart'][$k]['options']['qty']=$q; else $_SESSION['cart'][$k]['qty']=$q; $_SESSION['flash']='Quantité mise à jour.'; } } go('/panier'); }

$shops=json_decode(file_get_contents("$root/data/shops.json"),true);
switch (true) {
case $path==='/':
    show('index.tpl',['title'=>'Latente, labo photo argentique en ligne','formats'=>Lab::FORMATS,'scale'=>$cat->many([2830,2022,7284,22512,2318,2406,2218]),'cameras'=>$cat->many([103,14507,14629,21960]),'workshops'=>array_slice($cat->find(['type'=>'ateliers']),0,3)]); break;
case $path==='/developper':
    $k=$str('modifier',$_GET); $edit=($_SESSION['cart'][$k]['type']??'')==='lab'; $o=$edit?$_SESSION['cart'][$k]['options']:Lab::clean($_GET);
    $rules=['format'=>Lab::FORMATS,'process'=>Lab::PROCESS,'scan'=>Lab::SCAN,'prints'=>Lab::PRINTS];
    show('lab/developper.tpl',['title'=>'Développer mes photos | Latente','o'=>$o,'key'=>$edit?$k:'','lab'=>$rules+['speed'=>Lab::SPEED,'cut'=>Lab::CUT],'lines'=>Lab::lines($o),'unit'=>Lab::price($o),'units'=>Lab::units($o),'rules'=>json_encode($rules,JSON_HEX_TAG|JSON_HEX_AMP|JSON_UNESCAPED_UNICODE),'start'=>isset($_GET['format'])?1:0]); break;
case $path==='/panier': show('checkout/cart.tpl',['title'=>'Panier | Latente']); break;
case $path==='/commande':
    $c=cart($cat); if(!$c['lines']) go('/panier'); $err=[]; $f=['email'=>'','prenom'=>'','nom'=>'','retour'=>'domicile','adresse'=>'','cp'=>'','ville'=>'','boutique'=>'','accord'=>''];
    if ($post) { foreach($f as $k=>$_) $f[$k]=mb_substr($str($k,$_POST),0,200);
        if(!filter_var($f['email'],FILTER_VALIDATE_EMAIL)) $err['email']='Saisissez une adresse e-mail complète, par exemple nom@exemple.fr.';
        if($f['prenom']==='') $err['prenom']='Indiquez votre prénom.'; if($f['nom']==='') $err['nom']='Indiquez votre nom : le labo l’écrit sur votre pochette.';
        if($c['physical']) { if($f['retour']==='boutique'){ if(!isset($shops[$f['boutique']])) $err['boutique']='Choisissez la boutique où récupérer votre commande.'; }
            else { $f['retour']='domicile'; if($f['adresse']==='') $err['adresse']='Indiquez le numéro et la rue.'; if(!preg_match('/^\d{5}$/',$f['cp'])) $err['cp']='Le code postal comporte 5 chiffres.'; if($f['ville']==='') $err['ville']='Indiquez la ville.'; } }
        if($f['accord']==='') $err['accord']='Cochez cette case pour terminer la simulation.';
        if(!$err) { $ship=$c['physical']&&$f['retour']==='domicile'?4.9:0; $_SESSION['order']=['ref'=>'LT-'.strtoupper(bin2hex(random_bytes(3))),'prenom'=>$f['prenom'],'nom'=>$f['nom'],'cart'=>$c,'ship'=>$ship,'total'=>$c['total']+$ship,'shop'=>$f['retour']==='boutique'?($shops[$f['boutique']]??null):null]; $_SESSION['cart']=[]; go('/commande/confirmation'); } }
    show('checkout/checkout.tpl',['title'=>($err?'Erreur : ':'').'Commande | Latente','f'=>$f,'err'=>$err,'shops'=>$shops,'ship'=>4.9],$err?422:200); break;
case $path==='/commande/confirmation': if(empty($_SESSION['order'])) go('/'); show('checkout/order-confirmation.tpl',['title'=>'Commande enregistrée | Latente','order'=>$_SESSION['order']]); break;
case $path==='/recherche': $q=mb_substr($str('s',$_GET),0,80); show('catalog/search.tpl',['title'=>'Recherche | Latente','q'=>$q,'products'=>$q===''?[]:$cat->find(['q'=>$q])]); break;
case $path==='/content/tarifs': show('cms/tarifs.tpl',['title'=>'Tarifs du labo | Latente','lab'=>['scan'=>Lab::SCAN,'prints'=>Lab::PRINTS,'process'=>Lab::PROCESS],'packs'=>Lab::PACKS]); break;
case $path==='/content/boutiques': show('cms/boutiques.tpl',['title'=>'Boutiques | Latente','shops'=>$shops]); break;
case $path==='/content/aide': show('cms/aide.tpl',['title'=>'Aide | Latente']); break;
case $path==='/content/prototype': show('cms/prototype.tpl',['title'=>'À propos du prototype | Latente']); break;
case (bool)preg_match('#^/(\d+)-([a-z-]+)$#',$path,$m) && isset(Catalog::GROUPS[(int)$m[1]]):
    $gid=(int)$m[1]; $g=Catalog::GROUPS[$gid]; $f=['group'=>$gid]; foreach(['type','process','iso','sort'] as $k) $f[$k]=$str($k,$_GET);
    if(!isset($g['types'][$f['type']])) $f['type']='';
    show('catalog/category.tpl',['title'=>($f['type']?$g['types'][$f['type']]:$g['name']).' | Latente','group'=>$gid,'g'=>$g,'f'=>$f,'products'=>$cat->find($f),'processes'=>['c41'=>'Couleur','bw'=>'Noir et blanc','e6'=>'Diapositive','ecn2'=>'Cinéma']]); break;
case (bool)preg_match('#^/[a-z-]+/(\d+)-[a-z0-9-]+\.html$#',$path,$m) && ($p=$cat->get((int)$m[1])):
    if($p['url']!==$path){ header('Location: '.$p['url'],true,301); exit; }
    $dev=in_array($p['cat'],['135','120','jetable'])&&isset(Lab::PROCESS[$p['process']])?'/developper?format='.$p['cat'].'&process='.$p['process']:'';
    $rel=array_slice(array_values(array_filter($cat->find(['type'=>$p['cat']]),fn($x)=>$x['id']!==$p['id'])),0,4);
    show('catalog/product.tpl',['title'=>$p['name'].' | Latente','p'=>$p,'group'=>$p['group'],'dev'=>$dev,'related'=>$rel]); break;
default: show('errors/message.tpl',['title'=>'Page introuvable | Latente','heading'=>'Cette page n’a rien donné','message'=>'L’adresse est peut-être incomplète. Repartez de l’accueil ou cherchez une référence.'],404);
}
