{extends file='layouts/layout-full-width.tpl'}
{block name='content'}<div class="wrap"><header class="cat-head"><h1>Blog</h1><p>Des réponses courtes, avant, pendant et après la prise de vue.</p></header><div class="posts posts--index">{foreach $posts as $slug => $x}{include file='_partials/post.tpl'}{/foreach}</div></div>{/block}
