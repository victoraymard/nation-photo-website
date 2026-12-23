<?php
final class Catalog
{
    public const CHECKED = '23 décembre 2026';
    public const GROUPS = [
        10 => ['slug'=>'pellicules','name'=>'Pellicules','intro'=>'Commencez par le format de votre appareil, puis par la lumière que vous aurez.','types'=>['135'=>'35 mm (135)','120'=>'Moyen format (120)','110'=>'Format 110','film-instantane'=>'Film instantané','plan-film'=>'Plan-film 4×5','super-8'=>'Super 8']],
        20 => ['slug'=>'appareils','name'=>'Appareils','intro'=>'Du jetable pour un week-end au compact que vous garderez dix ans.','types'=>['compact'=>'Compacts','jetable'=>'Jetables','appareil-instantane'=>'Instantanés']],
        30 => ['slug'=>'tirages-services','name'=>'Tirages et services','intro'=>'Pour les films déjà développés, les fichiers à imprimer et les envies d’apprendre.','types'=>['numerisation'=>'Numérisation','retirages'=>'Retirages','tirages'=>'Tirages numériques','ateliers'=>'Ateliers','cartes-cadeaux'=>'Cartes cadeaux']],
        40 => ['slug'=>'labo-maison','name'=>'Labo maison','intro'=>'Le papier, la chimie et les petites pièces qui manquent toujours au mauvais moment.','types'=>['papier'=>'Papier','chimie'=>'Chimie','piles'=>'Piles','albums'=>'Albums','livres'=>'Livres']],
    ];
    public const PROCESS = ['c41'=>'Couleur (C-41)','bw'=>'Noir et blanc','e6'=>'Diapositive (E-6)','ecn2'=>'Cinéma (ECN-2)','instant'=>'Instantané'];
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
    public function __construct(string $file){ $this->all=json_decode(file_get_contents($file),true); foreach($this->all as &$p){ $p['group']=self::groupOf($p['cat']); $g=self::GROUPS[$p['group']]; $p['type']=$g['types'][$p['cat']]; $p['url']="/{$g['slug']}/{$p['id']}-{$p['slug']}.html"; $p['processName']=self::PROCESS[$p['process']]??''; $p['about']=self::ABOUT[$p['kind']]; if($p['date']) $p['dateText']=self::date($p['date']); } }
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
            if(!empty($f['iso'])){ [$a,$b]=['bas'=>[1,199],'moyen'=>[200,400],'haut'=>[401,9999]][$f['iso']]??[0,9999]; if($p['iso']<$a||$p['iso']>$b) return false; }
            if($p['date']&&$p['date']<date('Y-m-d')) return false;
            if(!empty($f['q'])){ $h=self::fold($p['name'].' '.$p['type'].' '.$p['detail'].' '.$p['processName'].' '.$p['id']); foreach(preg_split('/\s+/',self::fold($f['q'])) as $w) if($w!==''&&!str_contains($h,$w)) return false; }
            return true; });
        $s=$f['sort']??''; if($s==='prix') uasort($r,fn($a,$b)=>$a['price']<=>$b['price']); if($s==='prix-desc') uasort($r,fn($a,$b)=>$b['price']<=>$a['price']);
        return array_values($r); }
    private static function fold(string $s): string { return mb_strtolower(preg_replace('/\p{Mn}/u','',Normalizer::normalize($s,Normalizer::FORM_D))); }
}
