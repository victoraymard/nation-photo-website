<?php
/** Ateliers : contenu et contraintes relevés sur les fiches publiques le 23/12/2026. */
final class Workshops
{
    public const PLACE='39 rue des Lombards, 75001 Paris'; public const MAX=4;
    public const TYPES=[
        'dev'=>['Développer son noir et blanc','bottle','Votre film, de la cuve aux images','2 h 30',6,'Votre film noir et blanc exposé',['19h'=>'19 h à 21 h 30']],
        'tirage'=>['Tirer sa première photo','print','L’agrandisseur, les bains, la lumière rouge','2 h',8,'Rien, les négatifs sont fournis',['19h'=>'19 h à 21 h']],
        'contact'=>['Créer sa planche contact','sheet','Lire et choisir ses images','2 h 30',6,'Deux ou trois films noir et blanc développés',['19h'=>'19 h à 21 h 30']]];
    public const AFTER=['emporter'=>['Je repars avec mon film','Vos négatifs, le soir même'],'scan'=>['Je laisse mon film au labo','Scan compris, images dès le lendemain']];
    public static function type(array $p): string { return $p['name']===self::TYPES['dev'][0]?'dev':($p['name']===self::TYPES['tirage'][0]?'tirage':'contact'); }
    public static function clean(array $in, Catalog $c): ?array { $s=fn($k)=>is_string($in[$k]??null)?$in[$k]:''; $p=$c->get((int)$s('date')); if(!$p||$p['cat']!=='ateliers'||$p['date']<date('Y-m-d')) return null;
        $t=self::type($p); return ['id'=>$p['id'],'type'=>$t,'slot'=>isset(self::TYPES[$t][6][$s('slot')])?$s('slot'):'19h','after'=>$t==='dev'?(isset(self::AFTER[$s('after')])?$s('after'):'emporter'):'','qty'=>max(1,min(self::MAX,(int)$s('places')))]; }
    public static function details(array $o, array $p): array { $d=[mb_convert_case(mb_substr($p['dateText'],0,1),MB_CASE_UPPER).mb_substr($p['dateText'],1),self::TYPES[$o['type']][6][$o['slot']],self::PLACE]; if($o['after']) $d[]=self::AFTER[$o['after']][0].($o['after']==='scan'?', scan compris':''); return $d; }
}
