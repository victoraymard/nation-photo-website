<?php
declare(strict_types=1);

/** Sessions : sur disque en local, dans Redis dès qu'une adresse est fournie (en ligne, le disque n'est ni gardé ni partagé). */
final class Sessions
{
    /** Durée de vie d'un panier sans visite, en secondes. */
    public const TTL = 14400;

    public static function start(): bool
    {
        $url = getenv('REDIS_URL') ?: getenv('KV_URL') ?: '';
        if ($url !== '') {
            $path = self::path($url);
            if ($path === null || !extension_loaded('redis')) { error_log('Sessions : adresse Redis invalide ou extension redis absente.'); return false; }
            ini_set('session.save_handler', 'redis'); ini_set('session.save_path', $path); ini_set('session.gc_maxlifetime', (string)self::TTL);
            // Deux requêtes simultanées du même visiteur ne doivent pas s'écraser
            ini_set('redis.session.locking_enabled', '1'); ini_set('redis.session.lock_expire', '30'); ini_set('redis.session.lock_wait_time', '50000'); ini_set('redis.session.lock_retries', '100');
            // Les avertissements de PHP sur les sessions contiennent l'adresse Redis, mot de passe compris : ils ne vont jamais au journal
            set_error_handler(function (int $n, string $m): bool { if (!preg_match('/session|redis/i', $m)) return false; error_log('Sessions : Redis ne répond pas correctement.'); return true; });
            register_shutdown_function(fn() => session_status() === PHP_SESSION_ACTIVE && session_write_close());
        } elseif (getenv('VERCEL')) error_log('Sessions : REDIS_URL absente, les paniers peuvent se perdre.');
        session_name('latente');
        try { return session_start(['use_strict_mode'=>true,'cookie_httponly'=>true,'cookie_samesite'=>'Lax','cookie_secure'=>self::https()]); }
        catch (Throwable $e) { error_log('Sessions : '.$e::class); return false; } // jamais le message : il peut contenir l'adresse
    }

    /** Vercel termine le HTTPS avant le conteneur et l'indique dans un en-tête. */
    public static function https(): bool { return ($_SERVER['HTTP_X_FORWARDED_PROTO'] ?? '') === 'https' || !in_array($_SERVER['HTTPS'] ?? '', ['', 'off'], true); }

    /** redis://utilisateur:motdepasse@hote:port/base (rediss:// pour TLS) vers le format attendu par l'extension. */
    private static function path(string $url): ?string
    {
        $u = parse_url($url); if (!is_array($u) || empty($u['host']) || !in_array($u['scheme'] ?? '', ['redis', 'rediss'], true)) return null;
        $q = ['prefix'=>'np:session:', 'timeout'=>'1', 'read_timeout'=>'1', 'database'=>(string)(int)ltrim($u['path'] ?? '', '/')];
        if (($u['pass'] ?? '') !== '') $q['auth'] = array_values(array_filter([rawurldecode($u['user'] ?? ''), rawurldecode($u['pass'])], fn($x)=>$x!==''));
        return ($u['scheme']==='rediss'?'tls':'tcp').'://'.$u['host'].':'.($u['port'] ?? 6379).'?'.http_build_query($q);
    }
}
