<?php
/** Boutiques : ouvertes du lundi au samedi dès 10 h (pages publiques relevées le 23/12/2026). */
final class Shops
{
    private const OPEN='10:00';
    public static function hour(string $t): string { [$h,$m]=explode(':',$t); return (int)$h."\u{00A0}h".($m==='00'?'':"\u{00A0}$m"); }
    private static function holiday(DateTimeImmutable $d): bool {
        $e=new DateTimeImmutable($d->format('Y').'-03-21'); $e=$e->modify('+'.easter_days((int)$d->format('Y')).' days');
        return in_array($d->format('m-d'),['01-01','05-01','05-08','07-14','08-15','11-01','11-11','12-25'])||in_array($d->format('Y-m-d'),array_map(fn($n)=>$e->modify("+$n days")->format('Y-m-d'),[1,39,50])); }
    private static function works(DateTimeImmutable $d): bool { return $d->format('N')!=='7'&&!self::holiday($d); }
    private static function next(DateTimeImmutable $now): string {
        $d=$now; if(!self::works($d)||$d->format('H:i')>=self::OPEN) do { $d=$d->modify('+1 day'); } while(!self::works($d));
        $n=(int)$now->setTime(0,0)->diff($d->setTime(0,0))->days; $day=$n===0?'aujourd’hui':($n===1?'demain':['','lundi','mardi','mercredi','jeudi','vendredi','samedi'][(int)$d->format('N')]);
        return $day.' à '.self::hour(self::OPEN); }
    public static function load(string $file, ?DateTimeImmutable $now=null): array {
        $now??=new DateTimeImmutable(); $t=$now->format('H:i'); $r=json_decode(file_get_contents($file),true);
        foreach($r as &$s) { $s['hours']=self::hour(self::OPEN).' à '.self::hour($s['close']); $s['open']=self::works($now)&&$t>=self::OPEN&&$t<$s['close'];
            $s['status']=$s['open']?'Ouvert, ferme à '.self::hour($s['close']):'Fermé, ouvre '.self::next($now); $s['tel']='+33'.substr(str_replace(' ','',$s['phone']),1); }
        return $r; }
    /** Phrase unique du bandeau. */
    public static function summary(array $shops): string {
        $o=array_filter($shops,fn($s)=>$s['open']);
        if(count($o)===count($shops)) return 'Boutiques ouvertes jusqu’à '.self::hour('19:30').' à Paris et '.self::hour('19:00').' à Lyon';
        if($o) return 'Boutiques de Paris ouvertes jusqu’à '.self::hour('19:30');
        return 'Boutiques fermées, réouverture'.substr(reset($shops)['status'],strlen('Fermé, ouvre')); }
}
