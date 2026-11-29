/*
Starting content for a fresh Sak Shoots database, run after the migrations.

Rebuilt from src/pages/Sak_Shoots_Redesign.dc.html (the original design) and the images in
public/. It only fills gaps: it never overwrites anything edited in /admin, so it is safe to
run more than once.

Markup: *asterisks* = orange accent, _underscores_ = italics.
*/

BEGIN;

-- Page text, links and images -------------------------------------------------------------
INSERT INTO public.site_content (key, value) VALUES
  ('brand_logo', to_jsonb('/283150b1-3d59-454d-8f5e-c9239aee950c_rwc_20x0x1413x356x4096.png'::text)),

  ('home_hero_headline', to_jsonb('Spaces, brands & events — seen through a *prime* lens.'::text)),
  ('home_hero_intro', to_jsonb('Bristol-based photographer and videographer for venues, hospitality and creative businesses across the UK.'::text)),
  ('home_hero_image', to_jsonb('/home-hero.webp'::text)),
  ('home_clients', '["Mirari", "Club Ocho", "The Lamb Inn", "Kissaten"]'::jsonb),
  ('home_shoot_heading', to_jsonb('For businesses that _live_ on how they look.'::text)),
  ('home_frames_heading', to_jsonb('Selected _frames_'::text)),
  ('home_approach_quote', to_jsonb('“No zoom. Just primes — so every frame is a *decision*.”'::text)),
  ('home_approach_text', to_jsonb('Josh started in concert pits, learning to read light and movement at speed. That instinct now shapes calm, considered work for venues and brands — images that sell a feeling, not just a room.'::text)),

  ('about_headline', to_jsonb('A curious eye, a *wandering* mind.'::text)),
  ('about_image_caption', to_jsonb('SELF · 50MM · F/2'::text)),
  ('about_body', jsonb_build_array(
    'I’m Josh — a Bristol-based photographer and videographer. I started in concert photography, where you learn fast how light, movement and atmosphere make a picture.',
    'Today I shoot interiors, brands and events for venues and creative businesses across the UK. I work only with prime lenses: a deliberate limit that keeps the work clear, restrained and intentional.',
    'Alongside commissions I keep experimenting — self-directed projects that feed back into every client shoot.'
  )),
  ('about_kit', '[{"title": "35mm", "text": "SPACES"}, {"title": "50mm", "text": "PEOPLE"}, {"title": "85mm", "text": "MOMENTS"}]'::jsonb),

  ('services_headline', to_jsonb('Clear scope. _Considered_ images.'::text)),
  ('services_intro', to_jsonb('Every shoot is quoted to brief. These starting points cover most commissions — commercial licence and edited, web-ready files included.'::text)),
  ('services_steps', jsonb_build_array(
    jsonb_build_object('title', 'Brief', 'text', 'A short call to understand your space, audience and where the images will live.'),
    jsonb_build_object('title', 'Plan', 'text', 'Shot list, timings and light — scouted so the day runs quietly.'),
    jsonb_build_object('title', 'Shoot', 'text', 'Prime lenses, natural light where possible, minimal disruption to your team.'),
    jsonb_build_object('title', 'Deliver', 'text', 'A private gallery of graded images, sized for every channel.')
  )),

  ('contact_headline', to_jsonb('Tell me about the *project*.'::text)),
  ('contact_intro', to_jsonb('I reply within one working day. Prefer email? Write to me directly.'::text)),
  ('contact_thanks', to_jsonb('Your enquiry is in. I’ll be in touch within one working day.'::text)),

  ('cta_eyebrow', to_jsonb('Now booking 2026–27'::text)),
  ('cta_headline', to_jsonb(E'Let’s make\n*something* good.'::text)),
  ('footer_credit', to_jsonb('© 2026 Joshua Shelley-Sak · Bristol, UK'::text)),

  ('link_email', to_jsonb('thesakshoots@gmail.com'::text)),
  ('link_instagram', to_jsonb('https://www.instagram.com/sak.shoots/'::text)),
  ('link_youtube', to_jsonb('https://www.youtube.com/@sakshoots'::text)),
  ('link_prints', to_jsonb('https://sakshoots.square.site/'::text))
  -- link_journal is left out: the design pointed at sakshoots.co.uk/blog and sakshoots.co.uk
  -- returned 404 in November 2026. The nav hides the link while it is empty.
ON CONFLICT (key) DO NOTHING;

-- Portfolio categories --------------------------------------------------------------------
INSERT INTO public.categories (slug, name, lens, blurb, sort_order) VALUES
  ('interiors', 'Interiors', '24MM · 35MM', 'Restaurants, bars, hotels and homes — photographed for launches, rebrands, listings and press.', 0),
  ('food', 'Food & Beverage', '50MM', 'Menus, cocktails and kitchen craft, lit to make people book a table.', 1),
  ('fashion-portraits', 'Fashion & Portraits', '50MM · 85MM', 'Editorial portraits and fashion stories with a quiet, cinematic finish.', 2),
  ('brands', 'Brands', '35MM · 50MM', 'Team, product and campaign imagery for businesses that care how they’re seen.', 3),
  ('music', 'Music', '35MM · 85MM', 'Live events, studio sessions and artist portraits — where it all started.', 4),
  ('travel-street', 'Travel & Street', '35MM', 'Observational work from the road: light, place and passing moments.', 5),
  ('family', 'Family Portraits', '50MM', 'Relaxed, unposed sessions that feel like you on a good day.', 6),
  ('weddings', 'Weddings', '35MM · 85MM', 'Documentary wedding coverage — present, discreet, honest.', 7),
  ('sports', 'Sports', '85MM', 'Speed, grit and the moments either side of the action.', 8),
  ('personal', 'Personal & Experimental', 'ANY PRIME', 'Self-directed work exploring memory, place and perception.', 9)
ON CONFLICT (slug) DO NOTHING;

-- Projects. Featured ones appear on the home page once they have at least one photo. --------
INSERT INTO public.projects (category_id, slug, title, place, brief, lens, year, sort_order, is_featured, featured_tag)
SELECT c.id, v.slug, v.title, v.place, v.brief, v.lens, v.year, v.sort_order, v.is_featured, v.featured_tag
FROM (VALUES
  ('mirari', 'Mirari', 'Cheltenham', 'Restaurant launch — website & press', '35mm f/1.8', '2025', 0, true, 'Interiors'),
  ('club-ocho', 'Club Ocho', 'Cheltenham', 'Interiors for rebrand & website', '24mm / 35mm', '2025', 1, true, 'Interiors'),
  ('lamb-inn', 'The Lamb Inn', 'The Cotswolds', 'Country inn, bar & rooms', '35mm', '2024', 2, true, 'Interiors'),
  ('kissaten', 'Kissaten', 'Portugal', 'Listening bar & Airbnb', '35mm / 50mm', '2024', 3, false, '')
) AS v(slug, title, place, brief, lens, year, sort_order, is_featured, featured_tag)
JOIN public.categories c ON c.slug = 'interiors'
ON CONFLICT (category_id, slug) DO NOTHING;

-- Service tiers ---------------------------------------------------------------------------
INSERT INTO public.service_tiers (title, lens, price, badge, summary, features, is_featured, sort_order)
SELECT v.title, v.lens, v.price, v.badge, v.summary, v.features, v.is_featured, v.sort_order
FROM (VALUES
  ('Interiors & venues', '24–35MM', '£450', '', 'Restaurants, bars, hotels and homes — delivered for web, press and listings.',
    ARRAY['Half-day on location', '25 edited images', 'Web, press & listing formats', 'Delivery within 7 days'], false, 0),
  ('Brand & people', '50MM', '£650', 'MOST BOOKED', 'Team portraits, product and campaign imagery with a cinematic, natural finish.',
    ARRAY['Creative call & shot list', 'Full day, up to 3 setups', '40 edited images', 'Optional short-form video'], true, 1),
  ('Events & music', '35–85MM', '£350', '', 'Launches, live music and celebrations — atmosphere first, always discreet.',
    ARRAY['3 hours coverage', 'Next-day social preview', 'Full gallery in 5 days', 'Weddings quoted separately'], false, 2)
) AS v(title, lens, price, badge, summary, features, is_featured, sort_order)
WHERE NOT EXISTS (SELECT 1 FROM public.service_tiers);

-- Kit photos for the equipment created by the migration ------------------------------------
UPDATE public.equipment e
SET image_url = v.image_url
FROM (VALUES
  ('Fujifilm X10', '/kit-camera-x10.webp'),
  ('16mm F1.4 Fujifilm', '/kit-lens-16mm.webp'),
  ('35mm F2 Fujifilm', '/kit-lens-35mm.webp'),
  ('56mm F1.2 Fujifilm', '/kit-lens-56mm.webp'),
  ('Viltrox Pro 27mm F1.2', '/kit-lens-27mm.webp'),
  ('Laowa 4mm Fisheye', '/kit-lens-4mm.webp'),
  ('8mm Samyang Fisheye', '/kit-lens-8mm.webp')
) AS v(name, image_url)
WHERE e.name = v.name AND e.image_url = '';

-- Hidden drafts for kit that has a photo in public/ but no surviving details. Names come from
-- the filenames: check them in /admin, then make them visible.
INSERT INTO public.equipment (kind, name, image_url, sort_order, is_visible)
SELECT v.kind, v.name, v.image_url, v.sort_order, false
FROM (VALUES
  ('camera', 'Fujifilm X-H2', '/kit-camera-xh2.webp', 1),
  ('camera', 'Fujifilm X-T3', '/kit-camera-xt3.webp', 2),
  ('support', 'MS60C light', '/kit-light-ms60c.webp', 0),
  ('support', 'Softbox', '/kit-light-softbox.webp', 1),
  ('support', 'YN360 light', '/kit-light-yn360.webp', 2)
) AS v(kind, name, image_url, sort_order)
WHERE NOT EXISTS (SELECT 1 FROM public.equipment e WHERE e.image_url = v.image_url OR e.name = v.name);

COMMIT;
