<ul class="hours">{foreach $shops as $s}<li><strong>{$s.name}</strong><span>{$s.hours}</span><span class="state{if $s.open} state--on{/if}">{$s.status}</span></li>{/foreach}</ul>
