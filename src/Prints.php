<?php
/** Tirages depuis fichiers numériques, prix publics relevés le 23/12/2026. */
final class Prints
{
    public const TYPES=['classique'=>['Tirage classique','Pour l’album ou à offrir'],'fineart'=>['Fine Art','Papier Hahnemühle'],'poster'=>['Poster','Papier Kodak Lustre'],'calendrier'=>['Calendrier','Une photo, toute l’année'],'pelemele'=>['Pêle-mêle','Plusieurs photos, un tirage']];
    public const FORMATS=['classique'=>['10x15'=>.6,'13x19'=>1,'15x23'=>1.5,'20x30'=>4,'30x45'=>6.9,'10x10'=>.6,'13x13'=>1,'15x15'=>1.5,'20x20'=>4,'30x30'=>6.9],'fineart'=>['20x30'=>7.5,'30x45'=>19,'40x60'=>30,'50x75'=>55,'60x90'=>75],'poster'=>['20x60'=>10,'40x60'=>15,'50x75'=>25,'45x90'=>30,'60x90'=>30],'calendrier'=>['20x30'=>4,'30x45'=>6.9],'pelemele'=>['20x30'=>4,'30x45'=>6.9]];
    public static function label(string $f): string { return str_replace('x','×',$f); }
    public static function clean(array $in): ?array { [$t,$f]=array_pad(explode(':',is_string($in['format']??'')?($in['format']??''):''),2,''); if(!isset(self::FORMATS[$t][$f])) return null;
        return ['type'=>$t,'format'=>$f,'finish'=>($in['finish']??'')==='mat'?'mat':'brillant','margin'=>($in['margin']??'')==='avec'?'avec':'sans','qty'=>max(1,min(500,(int)($in['qty']??1))),'photos'=>max(0,min(500,(int)($in['photos']??0)))]; }
    public static function discount(array $o): float { return $o['type']!=='classique'?0:($o['qty']>100?.3:($o['qty']>60?.2:($o['qty']>30?.1:0))); }
    public static function unit(array $o): float { return self::FORMATS[$o['type']][$o['format']]*(1-self::discount($o)); }
    public static function details(array $o): array { $paper=['fineart'=>'Papier Hahnemühle','poster'=>'Papier Kodak Lustre'][$o['type']]??($o['finish']==='mat'?'Finition mate':'Finition brillante'); $d=[$paper,$o['margin']==='avec'?'Avec marge blanche':'Sans marge']; if($n=$o['photos']??0) $d[]=$n.($n>1?' photos choisies':' photo choisie'); if($x=self::discount($o)) $d[]='Remise quantité '.($x*100).' %'; return $d; }
}
