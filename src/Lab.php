<?php
/** Règles de prix du labo, d'après la grille publique relevée le 23/12/2026 (1 unité = 8 €). */
final class Lab
{
    public const UNIT=8;
    public const FORMATS=['135'=>['Pellicule 35 mm','canister','sun','La petite cartouche avec une languette'],'120'=>['Pellicule 120','roll','violet','Le rouleau de papier, sans boîtier'],'jetable'=>['Appareil jetable','disposable','red','Donnez-le entier, sans l’ouvrir'],'autre'=>['Autre format','cart110','green','110, 126, 127 ou plan-film']];
    public const DROP=['poste'=>['Par courrier','post','Envoi offert depuis la France'],'boutique'=>['En boutique','store','Quatre adresses à Paris, une à Lyon']];
    public const SHOPS=['nation'=>'Nation','halles'=>'Les Halles','monge'=>'Monge','lamartine'=>'Lamartine','lyon'=>'Lyon'];
    public const OTHER=['110'=>'Cassette 110','126'=>'Cassette 126','127'=>'Pellicule 127','4x5'=>'Plan-film 4×5','8x10'=>'Plan-film 8×10'];
    public const TREAT=['standard'=>'Standard','manuel'=>'Manuel, en cuve (+ 8 €)','pousse'=>'Poussé ou retenu','croise'=>'Croisé','inversible'=>'Inversible noir et blanc'];
    public const SCANNERS=['conseil'=>'Le labo me conseille','imagus'=>'Imagus 1500','sp3000'=>'Fuji Frontier SP3000','hs1800'=>'Noritsu HS-1800','hr500'=>'Kodak HR500','aura'=>'Aura 35 UHD'];
    public const FINISH=['brillant'=>'Brillant','mat'=>'Mat']; public const MARGIN=['sans'=>'Sans marge','avec'=>'Avec marge'];
    public const PROCESS=['c41'=>['Couleur','C-41, le plus courant',1],'bw'=>['Noir et blanc','Sauf s’il est marqué C-41',1],'e6'=>['Diapositive','E-6, images positives',2],'ecn2'=>['Cinéma','ECN-2, film de cinéma',1]];
    public const SCAN=['standard'=>['Standard','Écran et petits tirages',1],'hd'=>['HD','Recadrer, imprimer plus grand',2],'expert'=>['Sur mesure','Vous choisissez le scanner',3],'aucun'=>['Pas de scan','Négatifs seulement',0]];
    public const PRINTS=['aucun'=>['Pas de tirage','À commander plus tard',0],'lecture'=>['Tirages de lecture','En petit, pour choisir',1],'10x15'=>['10×15','Le format des albums',2],'13x19'=>['13×19','À encadrer ou à offrir',3]];
    public const SPEED=['standard'=>['Standard','4 jours ouvrés au labo'],'express'=>['Express','48 h au labo']];
    public const CUT=['bandes'=>['En bandes'],'rouleau'=>['Non coupés'],'aucun'=>['À détruire']];
    /** Préparer le film avant de le confier : un jetable ne s'ouvre jamais. */
    public const PREP=['135'=>['Pellicule 35 mm','Rembobinez entièrement avant d’ouvrir le dos de l’appareil.'],'120'=>['Pellicule 120','Collez bien la languette autour du rouleau.'],'jetable'=>['Appareil jetable','Laissez-le entier. Ne l’ouvrez pas, ne rembobinez rien.'],'autre'=>['Autre format','Laissez le film dans sa cassette ou sa boîte, à l’abri de la lumière.']];
    public const PACKS=[10=>70,20=>130,40=>240,80=>440];
    public const DEFAULT=['drop'=>'poste','shop'=>'nation','format'=>'135','process'=>'c41','scan'=>'standard','prints'=>'aucun','speed'=>'standard','cut'=>'bandes','other'=>'110','treat'=>'standard','scanner'=>'conseil','finish'=>'brillant','margin'=>'sans','qty'=>1,'note'=>''];
    public static function clean(array $in): array {
        $o=self::DEFAULT; foreach(['drop'=>self::DROP,'shop'=>self::SHOPS,'format'=>self::FORMATS,'process'=>self::PROCESS,'scan'=>self::SCAN,'prints'=>self::PRINTS,'speed'=>self::SPEED,'cut'=>self::CUT,'other'=>self::OTHER,'treat'=>self::TREAT,'scanner'=>self::SCANNERS,'finish'=>self::FINISH,'margin'=>self::MARGIN] as $k=>$set) if(isset($in[$k])&&is_string($in[$k])&&isset($set[$in[$k]])) $o[$k]=$in[$k];
        if($o['format']==='jetable'&&!in_array($o['process'],['c41','bw'])) $o['process']='c41';
        $o['qty']=max(1,min(20,(int)($in['qty']??1))); $o['note']=mb_substr(trim(is_string($in['note']??'')?($in['note']??''):''),0,300); return $o; }
    /** L'express 1 h n'existe qu'en boutique, pour le C-41. */
    public static function fast(array $o): bool { return $o['drop']==='boutique'&&$o['process']==='c41'&&$o['treat']==='standard'&&$o['format']!=='autre'; }
    /** Ni négatifs, ni scan, ni tirage : la personne ne recevrait rien. */
    public static function nothing(array $o): bool { return $o['cut']==='aucun'&&$o['scan']==='aucun'&&$o['prints']==='aucun'; }
    /** Quelque chose à remettre ou à poster : un scan seul arrive en ligne. */
    public static function physical(array $o): bool { return $o['cut']!=='aucun'||$o['prints']!=='aucun'; }
    private static function heavy(array $o): bool { return $o['process']==='e6'||$o['treat']==='manuel'; }
    /** Prix public inconnu : le labo confirme avant de développer. */
    public static function quote(array $o): bool { return $o['format']==='autre'||in_array($o['treat'],['pousse','croise','inversible']); }
    public static function price(array $o): int { return $o['format']==='autre'?0:array_sum(array_column(self::lines($o),1)); }
    public static function lines(array $o): array { $q=$o['format']==='autre'; $e=self::heavy($o)?2:1; $images=$o['scan']!=='aucun'||$o['prints']!=='aucun'; $eur=fn($u)=>$q?0:$u*self::UNIT;
        $l=[['Développement '.mb_strtolower(self::PROCESS[$o['process']][0]),$eur($e)]];
        if($o['scan']!=='aucun') $l[]=['Scan '.($o['scan']==='hd'?'HD':mb_strtolower(self::SCAN[$o['scan']][0])),$eur(self::SCAN[$o['scan']][2])];
        if($o['prints']!=='aucun') $l[]=[$o['prints']==='lecture'?'Tirages de lecture':'Tirages '.self::PRINTS[$o['prints']][0],$eur(self::PRINTS[$o['prints']][2])];
        if($o['speed']==='express') $l[]=['Express '.(self::fast($o)?'1 h':'48 h'),$eur($e+($images?$e:0))]; return $l; }
    public static function details(array $o): array { $d=[$o['drop']==='boutique'?'Dépôt en boutique, '.self::SHOPS[$o['shop']]:'Envoi par courrier']; if($o['treat']!=='standard') $d[]='Traitement '.['manuel'=>'manuel','pousse'=>'poussé ou retenu','croise'=>'croisé','inversible'=>'inversible'][$o['treat']];
        if($o['scan']==='expert') $d[]='Scanner : '.self::SCANNERS[$o['scanner']]; if($o['prints']!=='aucun') $d[]=self::FINISH[$o['finish']].', '.mb_strtolower(self::MARGIN[$o['margin']]);
        $d[]=['bandes'=>'Négatifs rendus en bandes','rouleau'=>'Négatifs rendus non coupés','aucun'=>'Négatifs détruits par le labo'][$o['cut']]; if($o['note']!=='') $d[]='Note : '.$o['note']; return $d; }
}
