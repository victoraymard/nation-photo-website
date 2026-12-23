<?php
/** Règles de prix du labo, d'après la grille publique relevée le 23/12/2026 (1 unité = 8 €). */
final class Lab
{
    public const UNIT=8;
    public const FORMATS=['135'=>['Pellicule 35 mm','canister','sun','La petite cartouche avec une languette'],'120'=>['Pellicule 120','roll','violet','Le rouleau de papier, sans boîtier'],'jetable'=>['Appareil jetable','disposable','red','Envoyez-le entier, sans l’ouvrir']];
    public const PROCESS=['c41'=>['Couleur','C-41 sur la boîte. Le cas le plus courant.',1],'bw'=>['Noir et blanc','Films argentiques classiques. Un film noir et blanc marqué C-41 se range dans Couleur.',1],'e6'=>['Diapositive','E-6 sur la boîte. Images positives à projeter.',2],'ecn2'=>['Cinéma','ECN-2 sur la boîte.',1]];
    public const SCAN=['standard'=>['Standard','Pour l’écran, les messages et les petits tirages.',1],'hd'=>['HD','Pour recadrer, retoucher et imprimer plus grand.',2],'expert'=>['Sur mesure','Vous choisissez le scanner avec le labo. Pour une série ou une exposition.',3],'aucun'=>['Pas de scan','Vous récupérez seulement vos négatifs.',0]];
    public const PRINTS=['aucun'=>['Pas de tirage','Vous pourrez en commander plus tard, image par image.',0],'lecture'=>['Tirages de lecture','Toute la pellicule en petit, pour choisir.',1],'10x15'=>['10×15','Le format des albums et des frigos.',2],'13x19'=>['13×19','Plus grand, à encadrer ou à offrir.',3]];
    public const SPEED=['standard'=>['Standard','4 jours ouvrés au labo'],'express'=>['Express','48 h au labo']];
    public const CUT=['bandes'=>['En bandes de 4 vues','Se range dans un classeur'],'rouleau'=>['En rouleau, non coupé','À couper vous-même']];
    public const PACKS=[10=>70,20=>130,40=>240,80=>440];
    public const DEFAULT=['format'=>'135','process'=>'c41','scan'=>'standard','prints'=>'aucun','speed'=>'standard','cut'=>'bandes','qty'=>1,'note'=>''];
    public static function clean(array $in): array {
        $o=self::DEFAULT; foreach(['format'=>self::FORMATS,'process'=>self::PROCESS,'scan'=>self::SCAN,'prints'=>self::PRINTS,'speed'=>self::SPEED,'cut'=>self::CUT] as $k=>$set) if(isset($in[$k])&&is_string($in[$k])&&isset($set[$in[$k]])) $o[$k]=$in[$k];
        if($o['format']==='jetable'&&!in_array($o['process'],['c41','bw'])) $o['process']='c41';
        $o['qty']=max(1,min(20,(int)($in['qty']??1))); $o['note']=mb_substr(trim(is_string($in['note']??'')?($in['note']??''):''),0,300); return $o; }
    public static function units(array $o): int { $e=$o['process']==='e6'?2:1; $images=$o['scan']!=='aucun'||$o['prints']!=='aucun';
        return self::PROCESS[$o['process']][2]+self::SCAN[$o['scan']][2]+self::PRINTS[$o['prints']][2]+($o['speed']==='express'?$e+($images?$e:0):0); }
    public static function price(array $o): int { return self::units($o)*self::UNIT; }
    public static function lines(array $o): array { $e=$o['process']==='e6'?2:1; $images=$o['scan']!=='aucun'||$o['prints']!=='aucun';
        $l=[['Développement '.mb_strtolower(self::PROCESS[$o['process']][0]),self::PROCESS[$o['process']][2]*8]];
        if($o['scan']!=='aucun') $l[]=['Scan '.($o['scan']==='hd'?'HD':mb_strtolower(self::SCAN[$o['scan']][0])),self::SCAN[$o['scan']][2]*8];
        if($o['prints']!=='aucun') $l[]=[$o['prints']==='lecture'?'Tirages de lecture':'Tirages '.self::PRINTS[$o['prints']][0],self::PRINTS[$o['prints']][2]*8];
        if($o['speed']==='express') $l[]=['Traitement express',($e+($images?$e:0))*8]; return $l; }
}
