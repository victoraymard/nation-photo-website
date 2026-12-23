<!doctype html>
<html lang="fr">
<head>
<meta charset="utf-8"><meta name="viewport" content="width=device-width, initial-scale=1">
<title>{$title}</title>
<meta name="description" content="Prototype de boutique et labo photo argentique : développement, numérisation, tirages, pellicules et appareils.">
<meta name="robots" content="noindex"><meta name="theme-color" content="#12281f">
<link rel="icon" href="/themes/latente/assets/logo.svg" type="image/svg+xml">
<link rel="preload" href="/themes/latente/assets/fonts/archivo.woff2" as="font" type="font/woff2" crossorigin>
<link rel="stylesheet" href="/themes/latente/assets/css/theme.css">
<script src="/themes/latente/assets/js/theme.js" defer></script>
</head>
<body class="{block name='body_class'}{/block}">
<a class="skip" href="#contenu">Aller au contenu</a>
{include file='_partials/header.tpl'}
<main id="contenu" tabindex="-1">
{if $flash}<div class="wrap"><p class="flash" role="status">{$flash}</p></div>{/if}
{block name='content'}{/block}
</main>
{include file='_partials/footer.tpl'}
</body></html>
