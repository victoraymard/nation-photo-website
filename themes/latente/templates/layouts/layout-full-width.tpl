<!doctype html>
<html lang="fr">
<head>
<meta charset="utf-8"><meta name="viewport" content="width=device-width, initial-scale=1">
<title>{$title}</title>
<meta name="description" content="Prototype de boutique et labo photo argentique : développement, numérisation, tirages, pellicules et appareils.">
<meta name="robots" content="noindex"><meta name="theme-color" content="{$brand.ink}">
{if !empty($brand.icon_png)}<link rel="icon" href="{$brand.icon_png}" sizes="32x32" type="image/png">
{/if}<link rel="icon" href="{$brand.icon|default:"/themes/latente/assets/logo.svg"}"{if empty($brand.icon) || substr($brand.icon, -4) == '.svg'} sizes="any" type="image/svg+xml"{/if}>
{if !empty($brand.icon_touch)}<link rel="apple-touch-icon" href="{$brand.icon_touch}">
{/if}<link rel="preload" href="/themes/latente/assets/fonts/archivo.woff2" as="font" type="font/woff2" crossorigin>
<link rel="preload" href="/themes/latente/assets/fonts/poppins-800.woff2" as="font" type="font/woff2" crossorigin>
<link rel="stylesheet" href="/themes/latente/assets/css/theme.css">
<style>:root{ldelim}--brand:{$brand.accent};--brand-d:{$brand.accent_dark};--ink:{$brand.ink}{rdelim}</style>
<script src="/themes/latente/assets/js/theme.js" defer></script>
</head>
<body class="{block name='body_class'}{/block}">
<a class="skip" href="#contenu">Aller au contenu</a>
{if !$consent.asked && $path != '/content/cookies'}{include file='_partials/consent.tpl'}{/if}
{block name='header'}{include file='_partials/header.tpl'}{/block}
<main id="contenu" tabindex="-1">
{if $flash}<div class="wrap"><p class="flash" role="status">{$flash}</p></div>{/if}
{block name='content'}{/block}
</main>
{block name='footer'}{include file='_partials/footer.tpl'}{include file='_partials/chat.tpl'}{include file='_partials/added.tpl'}{/block}
</body></html>
