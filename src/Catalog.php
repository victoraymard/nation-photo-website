<?php
final class Catalog
{
    public const CHECKED = '23 décembre 2026';
    public const GROUPS = [
        10 => ['slug'=>'pellicules','name'=>'Pellicules','intro'=>'Choisissez d’abord le format de votre appareil.','types'=>['135'=>'35 mm (135)','120'=>'Moyen format (120)','110'=>'Format 110','film-instantane'=>'Film instantané','plan-film'=>'Plan-film 4×5','super-8'=>'Super 8']],
        20 => ['slug'=>'appareils','name'=>'Appareils','intro'=>'Jetables, compacts et instantanés.','types'=>['compact'=>'Compacts','jetable'=>'Jetables','appareil-instantane'=>'Instantanés']],
        40 => ['slug'=>'accessoires','name'=>'Accessoires','intro'=>'Papier, chimie, piles, albums et livres : le nécessaire autour de la photo.','types'=>['papier'=>'Papier','chimie'=>'Chimie','piles'=>'Piles','albums'=>'Albums','livres'=>'Livres']],
        50 => ['slug'=>'ateliers','name'=>'Ateliers','intro'=>'Développer un film ou tirer sa première photo, en petit groupe.','types'=>['ateliers'=>'Ateliers']],
        60 => ['slug'=>'cartes-cadeaux','name'=>'Cartes cadeaux','intro'=>'Vous choisissez le montant, l’autre choisit ses photos.','types'=>['cartes-cadeaux'=>'Cartes cadeaux']],
        30 => ['slug'=>'negatifs-developpes','name'=>'Négatifs déjà développés','intro'=>'Numériser ou retirer des images à partir de films déjà développés.','types'=>['numerisation'=>'Numérisation','retirages'=>'Retirages']],
    ];
    public const PROCESS = ['c41'=>'Couleur (C-41)','bw'=>'Noir et blanc','e6'=>'Diapositive (E-6)','ecn2'=>'Cinéma (ECN-2)','instant'=>'Instantané'];
    /** Mots courts pour les cards et les filtres. */
    public const SHORT = ['135'=>'35 mm','120'=>'120','110'=>'110','super-8'=>'Super 8'];
    public const LOOK = ['c41'=>'Couleur','bw'=>'Noir et blanc','e6'=>'Diapositive','ecn2'=>'Cinéma'];
    public const LIGHT = ['bas'=>['Plein soleil','moins de 200 ISO',1,199],'moyen'=>['Polyvalent','200 à 400 ISO',200,400],'haut'=>['Soir et intérieur','plus de 400 ISO',401,9999]];
    public const SORT = [''=>'Notre sélection','prix'=>'Prix croissant','prix-desc'=>'Prix décroissant'];
    private const LIGHT_TIP = ['bas'=>'Dehors, par beau temps. À l’intérieur, prévoyez un trépied ou un flash.','moyen'=>'Dehors par tous les temps, et près d’une fenêtre. Le soir, ajoutez un flash.','haut'=>'Concerts, soirées, intérieurs. En plein soleil, vérifiez que votre appareil a une vitesse assez rapide.'];
    private const FITS = ['135'=>'Appareils 35 mm, reflex et compacts','120'=>'Appareils moyen format','110'=>'Appareils de poche 110','plan-film'=>'Chambres 4×5 pouces','super-8'=>'Caméras Super 8'];
    private const ABOUT = [
        'canister'=>'Une cartouche 35 mm, le format de la plupart des reflex et des compacts. Chargez-la à l’ombre, notez la sensibilité sur l’appareil et gardez la boîte : elle dit quel développement demander.',
        'roll'=>'Un rouleau 120 pour appareils moyen format. Le nombre de vues dépend de votre appareil : plus l’image est grande, moins il y en a. Une fois terminé, collez bien la languette avant l’envoi.',
        'cart110'=>'Une petite cassette 110 qui se glisse d’un geste dans les appareils de poche. Rien à enrouler, rien à rembobiner.',
        'instant'=>'Un film qui se développe tout seul, dans la main. Vérifiez la famille de votre appareil avant d’acheter : les cartouches ne sont pas interchangeables.',
        'sheet'=>'Des feuilles pour chambre grand format, à charger une par une dans le noir complet.',
        'super8'=>'Une cartouche de film cinéma Super 8. Pensez au développement dès l’achat : il dépend du type de film.',
        'compact'=>'Un appareil qui tient dans une poche et ne demande pas de cours. Ajoutez une pellicule, et une pile si le modèle en prend une.',
        'disposable'=>'Le film est déjà dedans. Prenez vos photos, puis envoyez l’appareil entier : le labo se charge de l’ouvrir.',
        'instantcam'=>'La photo sort de l’appareil et apparaît sous vos yeux. Pensez à prendre au moins une cartouche de film.',
        'paper'=>'Du papier sensible pour tirer sous agrandisseur. À n’ouvrir que sous une lumière inactinique.',
        'bottle'=>'De quoi développer chez vous. Travaillez dans une pièce aérée, avec des gants, et suivez les dilutions du fabricant.',
        'battery'=>'La pile qu’on cherche toujours la veille du départ. Comparez la référence avec celle inscrite dans le logement de votre appareil.',
        'album'=>'Un album pour que les tirages sortent enfin de leur pochette.','book'=>'Un livre de photographie, à regarder lentement.',
        'scan'=>'Pour les films déjà développés. Glissez vos négatifs dans une pochette propre et indiquez les vues à numériser.',
        'print'=>'Un tirage papier à partir de vos images. Choisissez la quantité : une par image à imprimer.',
        'workshop'=>'Un atelier en petit groupe, les mains dans les bacs. Aucun matériel à apporter.',
        'gift'=>'À utiliser sur les pellicules, les appareils ou le développement. Vous choisissez le montant, l’autre choisit ses photos.'];
    private array $all;
    public function __construct(string $file){ $this->all=json_decode(file_get_contents($file),true); $ph=self::photos(); foreach($this->all as &$p){ $p['photos']=array_values(array_filter([$ph[$p['id'].'-1']??null,$ph[$p['id'].'-2']??null])); $p['group']=self::groupOf($p['cat']); $g=self::GROUPS[$p['group']]; $p['type']=$g['types'][$p['cat']]; $p['url']="/{$g['slug']}/{$p['id']}-{$p['slug']}.html"; $p['processName']=self::PROCESS[$p['process']]??''; $p['about']=str_replace(' :',"\u{00A0}:",self::ABOUT[$p['kind']]); if($p['date']) $p['dateText']=self::date($p['date']); $p+=self::describe($p); } }
    /** Ce qu'on compare d'un coup d'œil (card) et ce qu'on vérifie avant d'acheter (fiche). */
    private static function describe(array $p): array {
        $light=''; if($p['iso']&&!in_array($p['cat'],['jetable','super-8'])) foreach(self::LIGHT as $k=>$l) if($p['iso']>=$l[2]&&$p['iso']<=$l[3]) $light=$k;
        $look=self::LOOK[$p['process']]??''; $short=self::SHORT[$p['cat']]??'';
        $line=$short?$short.', '.mb_strtolower(mb_substr($p['detail'],0,1)).mb_substr($p['detail'],1):$p['detail'];
        $traits=array_filter([$look&&!str_contains(mb_strtolower($p['detail']),mb_strtolower($look))?$look:'',$light?self::LIGHT[$light][0]:'']);
        $specs=array_filter(['Compatible avec'=>self::FITS[$p['cat']]??'','Rendu'=>$p['processName'],'Sensibilité'=>$p['iso']?$p['iso'].' ISO':'','Lumière'=>$light?self::LIGHT_TIP[$light]:'','Contenu'=>$p['detail']]);
        if(isset($specs['Contenu'])&&!preg_match('/^\d.*(poses|feuilles|ml|litre)/u',$p['detail'])) { unset($specs['Contenu']); if($p['cat']!=='120') $specs['Détail']=$p['detail']; }
        return ['line'=>$line,'traits'=>mb_strtolower(implode(', ',$traits))?mb_strtoupper(mb_substr(implode(', ',$traits),0,1)).mb_strtolower(mb_substr(implode(', ',$traits),1)):'','specs'=>['Type'=>$p['type']]+$specs]; }
    /** Même article dans un autre format, une autre couleur ou un autre montant. */
    public function variants(array $p): array {
        [$title,$key]=match(true) { $p['group']===10&&$p['iso']>0=>['Format',fn($x)=>$x['iso'].'|'.$x['process'].'|'.trim(str_replace([', 4×5 pouces',(string)$x['iso']],'',$x['name']))],
            $p['group']===20&&str_contains($p['name'],', ')=>['Couleur',fn($x)=>strstr($x['name'],', ',true)], $p['cat']==='albums'=>['Couleur',fn($x)=>'album'], $p['cat']==='cartes-cadeaux'=>['Montant',fn($x)=>'carte'], default=>['',null] };
        if(!$key) return []; $me=$key($p); $r=[];
        foreach($this->all as $x) if($x['group']===$p['group']&&($p['group']===10||$x['cat']===$p['cat'])&&$key($x)===$me) {
            $l=match($title) { 'Format'=>$x['cat']==='plan-film'?'Plan-film 4×5':self::SHORT[$x['cat']]??$x['type'], 'Montant'=>trim(str_replace('Carte cadeau','',$x['name'])), default=>$x['cat']==='albums'?trim(str_replace('Album Kodak','',$x['name'])):trim(substr(strstr($x['name'],', '),2)) };
            $r[]=['id'=>$x['id'],'label'=>mb_strtoupper(mb_substr($l,0,1)).mb_substr($l,1),'price'=>$x['price'],'url'=>$x['url']]; }
        return count($r)>1?['title'=>$title,'items'=>$r]:[]; }
    /** Filtres utiles seulement : une option sans résultat, ou un filtre à une seule option, n'apparaît pas. */
    public function facets(array $f, string $base): array {
        $url=function(array $c) use($f,$base){ $q=http_build_query(array_filter(array_diff_key(array_merge($f,$c),['group'=>1]),fn($v)=>$v!=='')); return $base.($q?'?'.$q:''); };
        $r=['types'=>[],'pops'=>[],'clear'=>$url(['process'=>'','iso'=>'']),'active'=>$f['process']!==''||$f['iso']!==''];
        foreach([''=>'Tout']+self::GROUPS[$f['group']]['types'] as $k=>$n) { $k=(string)$k; $keep=$this->find(array_merge($f,['type'=>$k])); $r['types'][]=['name'=>$n,'url'=>$url(['type'=>$k]+($keep?[]:['process'=>'','iso'=>''])),'on'=>$f['type']===$k]; }
        foreach(['process'=>['Rendu','Tous les rendus',array_map(fn($n)=>[$n,''],self::LOOK)],'iso'=>['Lumière','Toutes les lumières',self::LIGHT]] as $k=>[$label,$all,$set]) { $o=[];
            foreach($set as $v=>$x) if($n=count($this->find(array_merge($f,[$k=>$v])))) $o[]=['name'=>$x[0],'hint'=>$x[1],'n'=>$n,'url'=>$url([$k=>$v]),'on'=>$f[$k]===$v];
            if(count($o)>1||$f[$k]!=='') $r['pops'][]=['label'=>$label,'value'=>$f[$k]!==''?$set[$f[$k]][0]:'','options'=>array_merge([['name'=>$all,'hint'=>'','n'=>0,'url'=>$url([$k=>'']),'on'=>$f[$k]==='']],$o)]; }
        foreach(self::SORT as $k=>$n) $r['sort'][]=['name'=>$n,'hint'=>'','n'=>0,'url'=>$url(['sort'=>$k]),'on'=>$f['sort']===$k];
        return $r; }
    /** Photos libres de droits, avec auteur et licence (data/photos.json). */
    public static function photos(): array { static $x=null; return $x??=json_decode(file_get_contents(dirname(__DIR__).'/data/photos.json'),true); }
    public static function groupOf(string $cat): int { foreach(self::GROUPS as $i=>$g) if(isset($g['types'][$cat])) return $i; return 10; }
    public static function date(string $d): string { return (new IntlDateFormatter('fr_FR',IntlDateFormatter::FULL,IntlDateFormatter::NONE))->format(new DateTime($d)); }
    public function get(int $id): ?array { return $this->all[$id]??null; }
    public function many(array $ids): array { return array_values(array_filter(array_map(fn($i)=>$this->get($i),$ids))); }
    /** @return array<int,array> */
    public function find(array $f): array {
        $r=array_filter($this->all,function($p) use($f){
            if(!empty($f['group'])&&$p['group']!==$f['group']) return false;
            if(!empty($f['type'])&&$p['cat']!==$f['type']) return false;
            if(!empty($f['process'])&&$p['process']!==$f['process']) return false;
            if(!empty($f['iso'])){ [,,$a,$b]=self::LIGHT[$f['iso']]??['','',0,9999]; if($p['iso']<$a||$p['iso']>$b) return false; }
            if($p['date']&&$p['date']<date('Y-m-d')) return false;
            if(!empty($f['q'])){ $h=self::fold($p['name'].' '.$p['type'].' '.$p['detail'].' '.$p['processName'].' '.$p['id']); foreach(preg_split('/\s+/',self::fold($f['q'])) as $w) if($w!==''&&!str_contains($h,$w)) return false; }
            return true; });
        $s=$f['sort']??''; if($s==='prix') uasort($r,fn($a,$b)=>$a['price']<=>$b['price']); if($s==='prix-desc') uasort($r,fn($a,$b)=>$b['price']<=>$a['price']);
        return array_values($r); }
    private static function fold(string $s): string { return mb_strtolower(preg_replace('/\p{Mn}/u','',Normalizer::normalize($s,Normalizer::FORM_D))); }
}
