{* Série unique : tracé gris arrondi de 6, fond blanc, un seul aplat (--t). Dessins originaux dans l'esprit des pictos Nation Photo. *}
{$iso = $iso|default:0}
<svg class="ill ill--{$kind}" viewBox="0 0 200 200" aria-hidden="true" focusable="false"><g fill="#fff" stroke="var(--trait)" stroke-width="6" stroke-linejoin="round" stroke-linecap="round">
{if $kind == 'canister'}
<path d="M132 58h46v94h-46z"/><path d="M144 72v68M166 72v68" stroke-dasharray="5 13"/><rect x="74" y="20" width="34" height="24" rx="4"/><rect x="44" y="42" width="94" height="136" rx="9"/>
{if $iso}<path d="M47 82h88v52H47z" fill="var(--t)"/><text x="91" y="121">{$iso}</text>{else}<path d="M60 58h20v104H60z" fill="var(--t)" stroke="none"/>{/if}
{elseif $kind == 'roll'}
<rect x="58" y="20" width="84" height="20" rx="6"/><rect x="58" y="160" width="84" height="20" rx="6"/><path d="M66 40h68v120H66z"/><path d="M66 76h68v50H66z" fill="var(--t)"/>{if $iso}<text x="100" y="112" class="s">{$iso}</text>{/if}
{elseif $kind == 'cart110'}
<path d="M42 58h36v14h44V58h36a20 20 0 0 1 20 20v44a20 20 0 0 1-20 20H42a20 20 0 0 1-20-20V78a20 20 0 0 1 20-20z"/><path d="M68 84h64v40H68z" fill="var(--t)"/>{if $iso}<text x="100" y="113" class="xs">{$iso}</text>{/if}<path d="M45 92v16M155 92v16"/>
{elseif $kind == 'cart126'}
<path d="M38 40h38v18h48V40h38a16 16 0 0 1 16 16v88a16 16 0 0 1-16 16h-38v-14H76v14H38a16 16 0 0 1-16-16V56a16 16 0 0 1 16-16z"/><path d="M72 74h56v56H72z" fill="var(--t)"/><path d="M46 84v34M154 84v34"/>
{elseif $kind == 'sun'}
<circle cx="100" cy="100" r="36" fill="var(--t)"/><path d="M100 24v20M100 156v20M24 100h20M156 100h20M46 46l15 15M139 139l15 15M154 46l-15 15M61 139l-15 15"/>
{elseif $kind == 'cloud'}
<circle cx="78" cy="78" r="28" fill="var(--t)"/><path d="M78 20v14M20 78h14M37 37l10 10M119 37l-10 10"/><path d="M70 164a27 27 0 0 1-2-54 36 36 0 0 1 69-8 31 31 0 0 1 9 62z"/>
{elseif $kind == 'moon'}
<path d="M118 32a70 70 0 1 0 50 98 58 58 0 0 1-50-98z" fill="var(--t)"/><path d="M152 44v24M140 56h24M176 88v12M170 94h12"/>
{elseif $kind == 'sunmoon'}
<circle cx="66" cy="66" r="24" fill="var(--t)"/><path d="M66 16v12M16 66h12M31 31l8 8M101 31l-8 8M31 101l8-8"/><path d="M142 92a44 44 0 1 0 36 62 38 38 0 0 1-36-62z" fill="var(--t)"/><path d="M168 32 32 176" stroke-dasharray="1 14"/>
{elseif $kind == 'instant'}
<g transform="rotate(-9 90 100)"><path d="M34 40h92v114H34z"/></g><g transform="rotate(6 118 104)"><path d="M70 46h94v116H70z"/><path d="M82 58h70v68H82z" fill="var(--t)"/><path d="m84 124 24-28 18 18 10-9 14 19"/></g>
{elseif $kind == 'sheet'}
<path d="M50 30h88l14 14v126H50z"/><path d="M64 60h74v56H64z" fill="var(--t)"/>{if $iso}<text x="101" y="100" class="s">{$iso}</text>{/if}<path d="M64 136h74M64 152h44"/>
{elseif $kind == 'super8'}
<path d="M46 34h96a16 16 0 0 1 16 16v100a16 16 0 0 1-16 16H46a12 12 0 0 1-12-12V46a12 12 0 0 1 12-12z"/><circle cx="96" cy="100" r="46" fill="var(--t)"/>{if $iso}<text x="96" y="111" class="s">{$iso}</text>{/if}<path d="M158 82h12v36h-12"/>
{elseif $kind == 'compact'}
<path d="m60 58 8-18h42l8 18"/><rect x="20" y="58" width="160" height="104" rx="16"/><circle cx="98" cy="112" r="35"/><circle cx="98" cy="112" r="17" fill="var(--t)"/><path d="M144 80h16M38 80h14"/>
{elseif $kind == 'disposable'}
<path d="M20 52h160v104H20z"/><path d="M20 52h30v104H20z" fill="var(--t)"/><rect x="128" y="66" width="38" height="24" rx="3"/><path d="M78 74h24"/><circle cx="98" cy="118" r="23"/><circle cx="98" cy="118" r="7" fill="var(--t)"/>
{elseif $kind == 'instantcam'}
<path d="M56 34h88a14 14 0 0 1 14 12l14 62v42a12 12 0 0 1-12 12H40a12 12 0 0 1-12-12v-42l14-62a14 14 0 0 1 14-12z"/><path d="M29 110h142"/><circle cx="100" cy="76" r="26"/><circle cx="100" cy="76" r="10" fill="var(--t)"/><path d="M58 134h84v44H58z"/><path d="M72 146h56v16H72z" fill="var(--t)" stroke="none"/>
{elseif $kind == 'paper'}
<path d="M56 28h106v132"/><path d="M38 42h106v132H38z"/><path d="M54 58h74v52H54z" fill="var(--t)"/><path d="M54 130h74M54 150h40"/>
{elseif $kind == 'bottle'}
<rect x="82" y="20" width="36" height="22" rx="4"/><path d="M86 42v16q-28 8-28 34v74a12 12 0 0 0 12 12h60a12 12 0 0 0 12-12V92q0-26-28-34V42z"/><path d="M58 98h84v46H58z" fill="var(--t)"/><path d="M76 114h48M76 130h28"/>
{elseif $kind == 'battery'}
<path d="M84 24h32v16H84z"/><rect x="58" y="40" width="84" height="138" rx="10"/><path d="M58 50a10 10 0 0 1 10-10h64a10 10 0 0 1 10 10v36H58z" fill="var(--t)"/><path d="M100 52v24M88 64h24M106 102l-20 32h24l-10 28"/>
{elseif $kind == 'album' || $kind == 'book'}
<path d="M42 26h104a12 12 0 0 1 12 12v124a12 12 0 0 1-12 12H42z"/><path d="M42 26h20v148H42z" fill="var(--t)"/>{if $kind == 'album'}<path d="M82 60h56v48H82z"/><path d="m84 106 18-20 14 14 8-7 12 13"/>{else}<path d="M84 62h50M84 82h50M84 102h28"/>{/if}
{elseif $kind == 'scan'}
<path d="M24 58h152v84H24z"/><path d="M38 72h126M38 128h126" stroke-dasharray="5 13"/><path d="M74 86h52v28H74z" fill="var(--t)" stroke="none"/><path d="M100 34v132"/>
{elseif $kind == 'print'}
<path d="M26 46h148v108H26z"/><path d="M42 62h116v76H42z" fill="var(--t)"/><path d="m44 136 34-40 26 28 16-14 34 26"/><circle cx="130" cy="84" r="8"/>
{elseif $kind == 'workshop'}
<path d="M58 30h70v92H58z"/><path d="M72 44h42v44H72z" fill="var(--t)" stroke="none"/><path d="M22 122h156l-14 48H36z"/><path d="M146 34 128 122"/><path d="M52 146h96"/>
{elseif $kind == 'gift'}
<rect x="22" y="50" width="156" height="104" rx="12"/><path d="M22 84h156v28H22z" fill="var(--t)"/><path d="M44 134h50"/>
{elseif $kind == 'post'}
<rect x="22" y="48" width="156" height="108" rx="8"/><path d="m24 54 76 58 76-58"/><path d="M132 126h28v14h-28z" fill="var(--t)" stroke="none"/>
{elseif $kind == 'store'}
<path d="M36 92v80h128V92"/><path d="M36 34h128l16 44H20z" fill="var(--t)"/><path d="M20 78q0 20 20 20t20-20q0 20 20 20t20-20q0 20 20 20t20-20q0 20 20 20t20-20"/><path d="M54 118h40v30H54zM114 172v-54h32v54"/>
{/if}
</g></svg>
