{* Illustrations originales, une par famille. --t : teinte, --ts : teinte sombre, --tt : texte sur teinte *}
{$iso = $iso|default:0}{$ground = ['compact'=>164,'disposable'=>162,'scan'=>152,'print'=>159,'gift'=>159,'cart110'=>140]}
<svg class="ill ill--{$kind}" viewBox="0 0 200 200" aria-hidden="true" focusable="false">
<ellipse cx="100" cy="{$ground[$kind]|default:176}" rx="66" ry="7" fill="#12281f" opacity=".13"/>
{if $kind == 'canister'}
<path d="M138 58h42v108h-42z" fill="#4a3a34"/><path d="M146 66v92M172 66v92" stroke="#cfe3ec" stroke-width="7" stroke-dasharray="6 7"/>
<rect x="76" y="20" width="26" height="22" rx="3" fill="#1c2421"/><rect x="42" y="38" width="96" height="14" rx="5" fill="#2b3531"/><rect x="42" y="162" width="96" height="14" rx="5" fill="#2b3531"/>
<rect x="46" y="50" width="88" height="114" fill="var(--t)"/><path d="M46 122h88v42H46z" fill="var(--ts)"/><path d="M46 50h13v114H46z" fill="#fff" opacity=".24"/><path d="M120 50h14v114h-14z" fill="#000" opacity=".16"/>
{if $iso}<text x="90" y="100" text-anchor="middle" class="ill__n" fill="var(--tt)"{if $iso > 999} font-size="29"{/if}>{$iso}</text>{else}<circle cx="90" cy="88" r="15" fill="var(--tt)"/>{/if}
{elseif $kind == 'roll'}
<rect x="60" y="22" width="80" height="13" rx="5" fill="#1c2421"/><rect x="60" y="163" width="80" height="13" rx="5" fill="#1c2421"/><path d="M66 34h68v130H66z" fill="var(--t)"/><path d="M66 118h68v20H66z" fill="#fff"/><path d="M66 34h11v130H66z" fill="#fff" opacity=".25"/><path d="M121 34h13v130h-13z" fill="#000" opacity=".16"/><path d="M134 50h18l8 10v78l-8 10h-18z" fill="var(--ts)"/>
{if $iso}<text x="99" y="92" text-anchor="middle" class="ill__n" font-size="30" fill="var(--tt)">{$iso}</text>{/if}
{elseif $kind == 'cart110'}
<path d="M34 64h50v72H34a8 8 0 0 1-8-8V72a8 8 0 0 1 8-8z" fill="#1c2421"/><path d="M116 64h50a8 8 0 0 1 8 8v56a8 8 0 0 1-8 8h-50z" fill="#1c2421"/><path d="M72 58h56v66H72z" fill="var(--t)"/><path d="M72 58h56v14H72z" fill="var(--ts)"/>{if $iso}<text x="100" y="106" text-anchor="middle" class="ill__n" font-size="26" fill="var(--tt)">{$iso}</text>{else}<circle cx="100" cy="98" r="10" fill="var(--tt)"/>{/if}<circle cx="46" cy="100" r="10" fill="#4b5a53"/><circle cx="154" cy="100" r="10" fill="#4b5a53"/>
{elseif $kind == 'instant'}
<g transform="rotate(-9 90 100)"><path d="M36 42h92v112H36z" fill="#fff" stroke="#b8c8c0" stroke-width="2"/><path d="M45 51h74v72H45z" fill="var(--ts)"/></g><g transform="rotate(7 118 104)"><path d="M72 48h92v112H72z" fill="#fff" stroke="#b8c8c0" stroke-width="2"/><path d="M81 57h74v72H81z" fill="var(--t)"/><circle cx="132" cy="80" r="10" fill="#fff" opacity=".85"/><path d="m81 129 28-32 18 18 12-10 16 24z" fill="var(--ts)"/></g>
{elseif $kind == 'sheet'}
<g transform="rotate(-6 100 100)"><path d="M44 40h92v122H44z" fill="var(--ts)"/></g><path d="M58 34h92l8 8v124H58z" fill="var(--t)"/><path d="M66 44h76v100H66z" fill="#fff" opacity=".22"/><path d="M150 34v8h8z" fill="#1c2421"/>{if $iso}<text x="106" y="106" text-anchor="middle" class="ill__n" font-size="32" fill="var(--tt)">{$iso}</text>{/if}
{elseif $kind == 'super8'}
<path d="M42 36h104a16 16 0 0 1 16 16v108a12 12 0 0 1-12 12H42a8 8 0 0 1-8-8V44a8 8 0 0 1 8-8z" fill="#1c2421"/><circle cx="96" cy="102" r="50" fill="var(--t)"/><circle cx="96" cy="102" r="50" fill="none" stroke="var(--ts)" stroke-width="8"/>{if $iso}<text x="96" y="113" text-anchor="middle" class="ill__n" font-size="32" fill="var(--tt)">{$iso}</text>{/if}<path d="M154 78h14v48h-14z" fill="#6b4a3c"/>
{elseif $kind == 'compact'}
<path d="M58 46h46l6 16H52z" fill="#2b3531"/><circle cx="142" cy="55" r="9" fill="var(--red)"/><rect x="20" y="58" width="160" height="104" rx="15" fill="var(--t)"/><path d="M20 96h160v44H20z" fill="var(--ts)"/><rect x="74" y="68" width="36" height="20" rx="4" fill="#1c2421"/><rect x="80" y="73" width="24" height="10" rx="2" fill="#bfdceb"/><rect x="132" y="68" width="36" height="20" rx="4" fill="#fff"/><path d="M138 68v20M146 68v20M154 68v20M162 68v20" stroke="#b8c8c0" stroke-width="2"/><circle cx="92" cy="122" r="33" fill="#1c2421"/><circle cx="92" cy="122" r="23" fill="#4b5a53"/><circle cx="92" cy="122" r="13" fill="#0d1613"/><circle cx="87" cy="117" r="4" fill="#fff"/>
{elseif $kind == 'disposable'}
<path d="M30 48h18v12H30z" fill="#1c2421"/><path d="M18 58h164v102H18z" fill="var(--t)"/><path d="M18 58h52l-26 102H18z" fill="var(--ts)"/><path d="M70 58h112v14H66z" fill="#fff" opacity=".55"/><rect x="134" y="76" width="38" height="28" rx="3" fill="#fff"/><path d="M134 85h38M134 95h38" stroke="#b8c8c0" stroke-width="2"/><rect x="84" y="66" width="30" height="18" rx="2" fill="#1c2421"/><circle cx="99" cy="122" r="25" fill="#1c2421"/><circle cx="99" cy="122" r="12" fill="#4b5a53"/><circle cx="96" cy="119" r="4" fill="#fff"/><path d="M160 160v-14h22v14z" fill="#1c2421"/>
{elseif $kind == 'instantcam'}
<path d="M46 52q4-16 20-16h68q16 0 20 16l10 58H36z" fill="var(--t)"/><path d="M28 108h144v44a12 12 0 0 1-12 12H40a12 12 0 0 1-12-12z" fill="var(--ts)"/><rect x="48" y="138" width="104" height="9" rx="3" fill="#0d1613"/><path d="M58 145h84v28H58z" fill="#fff" stroke="#b8c8c0"/><circle cx="100" cy="84" r="31" fill="#1c2421"/><circle cx="100" cy="84" r="19" fill="#4b5a53"/><circle cx="100" cy="84" r="10" fill="#0d1613"/><rect x="138" y="46" width="14" height="18" rx="3" fill="#bfdceb"/><circle cx="50" cy="122" r="7" fill="#fff"/>
{elseif $kind == 'paper'}
<path d="M46 32h112v136H46z" fill="var(--ts)"/><path d="M38 40h112v132H38z" fill="var(--t)"/><path d="M50 54h88v62H50z" fill="#fff"/><path d="m50 116 30-34 20 20 14-12 24 26z" fill="#1c2421"/><path d="M50 130h56M50 142h38" stroke="var(--tt)" stroke-width="6"/>
{elseif $kind == 'bottle'}
<rect x="82" y="20" width="36" height="22" rx="4" fill="#1c2421"/><path d="M84 42h32v12q26 8 26 34v76a10 10 0 0 1-10 10H68a10 10 0 0 1-10-10V88q0-26 26-34z" fill="#5a4038"/><path d="M58 94h84v54H58z" fill="var(--t)"/><path d="M70 110h44M70 124h60M70 136h30" stroke="var(--tt)" stroke-width="6"/><path d="M58 88q0-18 12-28v112a10 10 0 0 1-12-8z" fill="#fff" opacity=".18"/>
{elseif $kind == 'battery'}
<rect x="84" y="26" width="32" height="16" rx="4" fill="#8fa39a"/><rect x="58" y="38" width="84" height="136" rx="9" fill="#1c2421"/><path d="M58 38h84v46H58z" fill="var(--t)"/><path d="M100 50v22M89 61h22" stroke="var(--tt)" stroke-width="7"/><path d="M106 98 82 134h16l-5 26 26-38h-17z" fill="var(--t)"/><path d="M66 38h11v136H66z" fill="#fff" opacity=".18"/>
{elseif $kind == 'album' || $kind == 'book'}
<path d="M50 34h110v138H50z" fill="#fff" stroke="#b8c8c0" stroke-width="2"/><path d="M42 28h110v138H42z" fill="var(--t)"/><path d="M42 28h18v138H42z" fill="var(--ts)"/>{if $kind == 'album'}<path d="M78 58h56v44H78z" fill="#fff"/><path d="m78 102 20-22 12 12 8-7 16 17z" fill="var(--ts)"/>{else}<circle cx="106" cy="82" r="25" fill="var(--tt)"/><path d="M76 132h58M76 144h36" stroke="var(--tt)" stroke-width="5"/>{/if}
{elseif $kind == 'scan'}
<rect x="22" y="56" width="156" height="92" rx="6" fill="#4a3a34"/><path d="M28 66h144M28 138h144" stroke="#eef7fb" stroke-width="8" stroke-dasharray="8 8"/><path d="M34 78h40v48H34zM126 78h40v48h-40z" fill="#a4623c"/><path d="M78 70h44v64H78z" fill="var(--t)"/><circle cx="110" cy="88" r="6" fill="#fff"/><path d="m78 134 18-24 12 12 14-10v22z" fill="var(--ts)"/><path d="M100 36v132" stroke="var(--red)" stroke-width="4"/>
{elseif $kind == 'print'}
<path d="M28 48h144v108H28z" fill="#fff" stroke="#b8c8c0" stroke-width="2"/><path d="M38 58h124v88H38z" fill="var(--t)"/><circle cx="130" cy="82" r="12" fill="#fff" opacity=".9"/><path d="m38 146 42-54 28 32 18-16 36 38z" fill="var(--ts)"/>
{elseif $kind == 'workshop'}
<path d="M22 128h156l-14 42H36z" fill="var(--t)"/><path d="M32 134h136l-4 12H36z" fill="#bfdceb"/><g transform="rotate(-8 100 90)"><path d="M64 42h70v92H64z" fill="#fff" stroke="#b8c8c0" stroke-width="2"/><path d="M72 50h54v60H72z" fill="#8fa39a"/><path d="m72 110 20-28 14 16 20-14v26z" fill="#1c2421"/></g><path d="m128 30 14 6-24 62-10-3z" fill="var(--ts)"/><path d="m148 38 8 12-42 48-7-8z" fill="var(--ts)"/>
{elseif $kind == 'gift'}
<rect x="22" y="56" width="156" height="100" rx="9" fill="var(--t)"/><path d="M22 122h156v25a9 9 0 0 1-9 9H31a9 9 0 0 1-9-9z" fill="var(--ts)"/><path d="M34 68h132" stroke="#fff" stroke-width="7" stroke-dasharray="8 9"/><circle cx="100" cy="100" r="15" fill="var(--tt)"/>
{/if}
</svg>
