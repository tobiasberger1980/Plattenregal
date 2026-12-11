-- Neue Genre-Einteilung: einmal im Supabase-SQL-Editor ausführen.
-- 1. Alte Bezeichnungen umbenennen
update public.records set genre = 'Elektro' where genre = 'Elektronik';
update public.records set genre = 'Jazz & Soul' where genre = 'Soul & Funk';
update public.records set genre = 'Jazz & Soul' where genre = 'Jazz';
update public.records set genre = 'Rock' where genre = 'Blues';
update public.records set genre = 'Folk & Liedermacher' where genre = 'Folk & Country';
update public.records set genre = 'Folk & Liedermacher' where genre = 'Liedermacher';
update public.records set genre = 'Pop' where genre = 'Schlager';
update public.records set genre = 'Sonstiges' where genre = 'Weltmusik';
-- 2. Platten neu zuordnen
update public.records set genre = 'Pop' where id in ('abba-abba', 'annenmaykantereit-alles-nix-konkretes', 'best-of-italo-hits', 'biffy-clyro-ellipsis', 'blink-182-greatest-hits', 'bloodhound-gang-show-us-your-hits', 'bts-arirang', 'cheap-trick-authorized-greatest-hits', 'christina-aguilera-christina-aguilera', 'fleetwood-mac-greatest-hits', 'foo-fighters-sonic-highways', 'lenny-kravitz-greatest-hits', 'michael-jackson-number-ones', 'michael-jackson-thriller-amiga', 'nilsson-duit-on-mon-dei', 'nirvana-nevermind', 'nothing-but-thieves-broken-machine', 'phoenix-wolfgang-amadeus-phoenix', 'queen-amiga', 'queen-greatest-hits', 'rhcp-greatest-hits', 'robbie-williams-christmas-present', 'stray-kids-this-and-that', 'sum-41-all-killer-no-filler', 'supertramp-breakfast-in-america', 'tears-for-fears-rule-the-world', 'the-killers-hot-fuss', 'paul-mccartney-wings-amiga');
update public.records set genre = 'Rock' where id in ('beatles-abbey-road', 'beatles-live-at-the-bbc', 'jimi-hendrix-amiga', 'led-zeppelin-iv', 'pink-floyd-dark-side-of-the-moon', 'redbone-already-here', 'shakin-stevens-jetzt-kommt-shaky');
update public.records set genre = 'Metal' where id in ('electric-callboy-tanzneid', 'electric-callboy-tekkno', 'limp-bizkit-chocolate-starfish', 'metallica-black-album');
update public.records set genre = 'Jazz & Soul' where id in ('jamiroquai-high-times', 'jimmy-castor-bunch-its-just-begun');
update public.records set genre = 'Folk & Liedermacher' where id in ('cat-stevens-izitso', 'simon-garfunkel-greatest-hits', 'mumford-sons-sigh-no-more', 'tom-paxton-something-in-my-life');
