<?php
// Assemble data/products.json : sélection éditoriale + faits (prix, lien) relevés sur le site de référence.
$refs = json_decode(file_get_contents(__DIR__.'/../data/references-source.json'), true);
// id|catégorie|nom|illustration|teinte|iso|procédé|détail
$rows = <<<'T'
7284|135|Fujicolor 200|canister|green|200|c41|36 poses
22359|135|Lucky Color 200|canister|red|200|c41|36 poses
22512|135|Kodak Ektacolor Pro 400|canister|violet|400|c41|36 poses
2209|135|Kodak ColorPlus 200|canister|sun|200|c41|36 poses
2406|135|Kodak Portra 800|canister|pink|800|c41|36 poses
22120|135|Harman Red 125|canister|red|125|c41|36 poses
2326|135|Ilford HP5+ 400|canister|ink|400|bw|36 poses
2318|135|Kodak Tri-X 400|canister|stone|400|bw|36 poses
2830|135|Ilford Pan F Plus 50|canister|sky|50|bw|36 poses
2218|135|Ilford Delta 3200|canister|ink|3200|bw|36 poses
2427|120|Kodak Portra 400|roll|violet|400|c41|Moyen format
14609|120|Kodak Gold 200|roll|sun|200|c41|Moyen format
2022|120|Kodak Ektar 100|roll|red|100|c41|Moyen format
7322|120|CineStill 800T|roll|sky|800|c41|Moyen format
2410|120|Ilford HP5+ 400|roll|ink|400|bw|Moyen format
495|120|Fomapan 400|roll|stone|400|bw|Moyen format
2417|120|Ilford Delta 3200|roll|ink|3200|bw|Moyen format
7170|110|Lomography Color Tiger 200|cart110|sun|200|c41|24 poses
7172|110|Lomography Orca 100|cart110|ink|100|bw|24 poses
22247|110|LomoChrome Color '92 400|cart110|green|400|c41|24 poses
7825|110|LomoChrome Purple XR 100-400|cart110|violet||c41|24 poses
7171|110|Lobster Redscale 200|cart110|red|200|c41|24 poses
7365|film-instantane|Polaroid Color i-Type|instant|sky||instant|Pour appareils i-Type
7359|film-instantane|Polaroid Color 600|instant|red||instant|Pour appareils 600
7360|film-instantane|Polaroid B&W 600|instant|stone||instant|Pour appareils 600
7363|film-instantane|Polaroid Color SX-70|instant|sun||instant|Pour appareils SX-70
2836|film-instantane|Fuji Instax Mini, lot de 2|instant|pink||instant|Pour Instax Mini
7511|film-instantane|Fuji Instax Square, lot de 2|instant|green||instant|Pour Instax Square
7908|plan-film|Fomapan 100, 4×5 pouces|sheet|stone|100|bw|25 feuilles
7240|plan-film|Ilford HP5+, 4×5 pouces|sheet|ink|400|bw|25 feuilles
7233|plan-film|Kodak Ektar 100, 4×5 pouces|sheet|red|100|c41|10 feuilles
7239|plan-film|Kodak Portra 160, 4×5 pouces|sheet|pink|160|c41|10 feuilles
22510|plan-film|Kodak Ektacolor Pro 400, 4×5 pouces|sheet|violet|400|c41|10 feuilles
12202|super-8|Kodak Vision3 50D|super8|sun|50|ecn2|Lumière du jour
12200|super-8|Kodak Vision3 200T|super8|green|200|ecn2|Lumière tungstène
12203|super-8|Kodak Vision3 500T|super8|sky|500|ecn2|Lumière tungstène
12204|super-8|Kodak Tri-X 200D/160T|super8|stone|200|bw|Inversible noir et blanc
12205|super-8|Kodak Ektachrome 100D|super8|violet|100|e6|Inversible couleur
21960|compact|Pentax 17|compact|ink|||Demi-format 35 mm
22419|compact|Kodak Snapic A1, crème|compact|sun|||35 mm
22558|compact|Kodak EC35, rose|compact|pink|||35 mm
14556|compact|Reto Ultra Wide & Slim, bleu|compact|sky|||35 mm, objectif 22 mm
14507|compact|Kodak M35, jaune|compact|sun|||35 mm
14629|compact|Kodak Ektar H35, sauge|compact|green|||Demi-format 35 mm
7778|compact|Lomo LC-Wide|compact|ink|||35 mm grand-angle
103|jetable|Kodak FunSaver|disposable|sun|800|c41|39 poses
22240|jetable|Nation Photo FlashOut 400|disposable|red|400|c41|27 poses
7646|jetable|Kodak Daylight|disposable|sky||c41|39 poses
7199|jetable|Kodak Ultra Sport étanche|disposable|green||c41|27 poses
7164|jetable|Ilford HP5+|disposable|ink|400|bw|27 poses
22044|jetable|GT Photo|disposable|violet|||27 poses
21979|appareil-instantane|Polaroid Now 2, rouge|instantcam|red|||Films i-Type et 600
21978|appareil-instantane|Polaroid Now 2, bleu|instantcam|sky|||Films i-Type et 600
22153|appareil-instantane|Polaroid Flip, blanc|instantcam|stone|||Appareil instantané
21918|appareil-instantane|Polaroid I-2, noir|instantcam|ink|||Appareil instantané
14650|appareil-instantane|Polaroid Go, rouge|instantcam|red|||Petit format
7010|appareil-instantane|Fuji Instax Mini 25|instantcam|ink|||Films Instax Mini
7833|papier|Ilford MGRC Deluxe 13×18 brillant|paper|sky|||25 feuilles
7834|papier|Ilford MGRC Deluxe 18×24 brillant|paper|sky|||25 feuilles
7839|papier|Ilford MGRC Deluxe 20×25 satiné|paper|pink|||25 feuilles
7842|papier|Ilford MGRC Deluxe 24×30 perlé|paper|green|||10 feuilles
22415|papier|Ilford Multigrade Art 300, 25×30|paper|stone|||30 feuilles
7847|chimie|Kit de démarrage Ilford & Paterson|bottle|red|||Coffret complet
7715|chimie|Ilford Simplicity, révélateur|bottle|sun|||60 ml
7719|chimie|Ilford Simplicity, bain d'arrêt|bottle|pink|||30 ml
7714|chimie|Ilford Simplicity, fixateur|bottle|green|||100 ml
7718|chimie|Ilford Simplicity, agent mouillant|bottle|sky|||25 ml
14597|chimie|Ilford Ilfotec DD-X|bottle|violet|||1 litre
14494|chimie|Kodak, révélateur papier|bottle|sun|||Pour 3,8 litres
7549|piles|Panasonic CR123A|battery|sky|||Lithium
7550|piles|Panasonic CR2|battery|green|||Lithium
7508|piles|Panasonic 2CR5|battery|ink|||Lithium
7782|piles|Varta V76PX / SR44|battery|sun|||Oxyde d'argent
7780|piles|Varta CR2032|battery|red|||Lithium
14569|piles|Varta V28PX / 4SR44|battery|stone|||Oxyde d'argent
22276|albums|Album Kodak kraft|album|sun|||Album photo
22277|albums|Album Kodak vert|album|green|||Album photo
22278|albums|Album Kodak bleu|album|sky|||Album photo
22279|albums|Album Kodak noir|album|ink|||Album photo
22163|livres|Yearbook 2025|book|red|||Nation Photo
22507|livres|Flowers|book|pink|||Teresa Freitas
22492|livres|Early Work|book|stone|||Stephen Shore
22486|livres|Kodachrome|book|sun|||Luigi Ghirri
22490|livres|Ravens|book|ink|||Masahisa Fukase
22170|livres|Impressionism|book|green|||Jonathan Bertin
39|numerisation|Négatif à la vue, lecture|scan|sky|||Par image, JPEG
40|numerisation|Diapositive à la vue, lecture|scan|sun|||Par image, JPEG
21948|numerisation|Bande de négatifs|scan|green|||4 ou 6 vues
22125|numerisation|Bande entière non coupée|scan|pink|||Pellicule complète
7288|numerisation|Scan HD 30 Mo, brut|scan|stone|||Par image
7759|numerisation|Scan HD 50 Mo, brut|scan|violet|||Par image
7523|numerisation|Scan HD 100 Mo, brut|scan|ink|||Par image
10911|numerisation|Scan HD 100 Mo, corrigé|scan|red|||Dépoussiérage complet
7181|retirages|Retirage 10×15|print|sky|||Depuis un négatif
7182|retirages|Agrandissement 13×19|print|green|||Depuis un négatif
7213|retirages|Agrandissement 15×23|print|sun|||Depuis un négatif
7214|retirages|Agrandissement 20×30|print|pink|||Depuis un négatif
7215|retirages|Agrandissement 30×45|print|violet|||Depuis un négatif
7236|retirages|Planche contact 20×30|print|ink|||Toute la pellicule
22573|ateliers|Développer son noir et blanc|workshop|ink||2027-01-05|2 h 30
22571|ateliers|Tirer sa première photo|workshop|red||2027-01-12|2 h
22574|ateliers|Développer son noir et blanc|workshop|ink||2027-01-19|2 h 30
22572|ateliers|Tirer sa première photo|workshop|red||2027-01-26|2 h
22575|ateliers|Développer son noir et blanc|workshop|ink||2027-02-02|2 h 30
22577|ateliers|Tirer sa première photo|workshop|red||2027-02-09|2 h
22036|cartes-cadeaux|Carte cadeau 20 €|gift|sky|||À offrir
22037|cartes-cadeaux|Carte cadeau 50 €|gift|pink|||À offrir
22038|cartes-cadeaux|Carte cadeau 75 €|gift|green|||À offrir
22039|cartes-cadeaux|Carte cadeau 100 €|gift|sun|||À offrir
22040|cartes-cadeaux|Carte cadeau 150 €|gift|violet|||À offrir
22041|cartes-cadeaux|Carte cadeau 200 €|gift|red|||À offrir
T;
$tarifs = 'https://www.nationphoto.com/en/content/15-our-prices';
$prints = [['Tirage standard 10×15',.6,'sky'],['Tirage standard 13×19',1,'green'],['Tirage standard 20×30',4,'sun'],['Affiche 40×60, papier Lustre',15,'pink'],['Affiche 60×90, papier Lustre',30,'red'],['Fine Art 20×30, papier Hahnemühle',7.5,'stone'],['Fine Art 40×60, papier Hahnemühle',30,'violet']];
$slug = fn($s)=>trim(preg_replace('/[^a-z0-9]+/','-',strtolower(iconv('UTF-8','ASCII//TRANSLIT//IGNORE',str_replace(['×','é','è','ê','ô','à','É'],['x','e','e','e','o','a','e'],$s)))),'-');
$out=[];
foreach (explode("\n",$rows) as $r) {
  [$id,$cat,$name,$kind,$tone,$iso,$proc,$detail]=explode('|',$r);
  $src=$refs[$id] ?? exit("Référence absente : $id\n");
  if ($src['price']<=0 || !str_starts_with($src['url'],'https://www.nationphoto.com/')) exit("Donnée invalide : $id\n");
  $w=$cat==='ateliers';
  $out[$id]=['id'=>(int)$id,'cat'=>$cat,'name'=>$name,'kind'=>$kind,'tone'=>$tone,'iso'=>(int)$iso,'process'=>$w?'':$proc,'date'=>$w?$proc:'','detail'=>$detail,'price'=>$src['price'],'source'=>$src['url'],'slug'=>$slug($name),'digital'=>in_array($cat,['ateliers','cartes-cadeaux'])];
}
foreach ($prints as $i=>[$n,$p,$t]) { $id=90001+$i; $out[$id]=['id'=>$id,'cat'=>'tirages','name'=>$n,'kind'=>'print','tone'=>$t,'iso'=>0,'process'=>'','date'=>'','detail'=>'Depuis vos fichiers','price'=>$p,'source'=>$tarifs,'slug'=>$slug($n),'digital'=>false]; }
file_put_contents(__DIR__.'/../data/products.json',json_encode($out,JSON_PRETTY_PRINT|JSON_UNESCAPED_UNICODE|JSON_UNESCAPED_SLASHES));
$n=array_count_values(array_column($out,'cat')); echo count($out)," références\n"; foreach($n as $k=>$v) echo "  $k : $v\n";
