{extends file='layouts/layout-full-width.tpl'}
{block name='content'}<div class="wrap prose"><header class="cat-head"><h1>Aide</h1><p>Les questions qui reviennent avant de poster un film.</p></header>
{foreach $aide as $x}<details{if isset($x.id)} id="{$x.id}"{/if}{if isset($x.open)} open{/if}><summary>{$x.q}</summary><p>{$x.a}{if isset($x.link)} <a href="{$x.link[0]}">{$x.link[1]}</a>{/if}</p></details>
{/foreach}<p class="source">Conditions résumées d’après la <a href="https://www.nationphoto.com/en/content/18-faq" rel="noopener">FAQ de Nation Photo</a>, consultée le {$checked}.</p></div>{/block}
