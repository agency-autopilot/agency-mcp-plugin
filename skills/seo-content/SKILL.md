---
name: seo-content
description: Drafts or optimises a page or blog post on a client's website — WordPress through the Agency Autopilot connector, or any other builder through the assistant's own connector for it — including the SEO title, meta description and JSON-LD schema. Use when asked to write a service page, landing page, location page, blog post, or to "optimise this page", "fix the title tags", "add schema", "add an llms.txt", "rewrite the meta descriptions". Creates drafts and previews every change; publishes only when the person explicitly says to publish.
---

# SEO content on a client's website

## Before writing
1. `list_clients` → the client's `wordpress_site` label.
   - **No WordPress link here?** Check your own tools for a connector to this site or its builder (Webflow, Wix, WordPress.com, a WordPress plugin connector). If one exists, write the content with this skill's rules and make the edit through that connector: show the exact change first, apply it only on the person's yes, then `site_check` the URL to confirm it is live. If none exists, deliver the finished copy, SEO title and description for the person to paste, and mention that connecting the site (dashboard → Websites) or adding their builder's own connector lets you make the edit next time.
   - **Connected both here and through another connector?** Pick one and use it for the whole job.
   The steps below are the WordPress-through-Agency-MCP path.
2. `wp_site_capabilities` once per site: confirms the bridge plugin, so SEO fields and schema can be set.
3. Take the target from the client's keyword map (`keyword_map_get`): the cluster this page should win, its searches and their volumes. No map yet? Build one (`keyword_research`, then `keyword_map_save`) or, for a one-off, use the `keyword-research` brief, or ask for the primary keyword and the page's job (rank for X, convert visitors to calls or form fills).
4. Study the pages that win before you write: `competitor_pages` with the service (add a comparable market with strong winners, e.g. "Fresno, CA" for a shed builder, when the local ones are weak). Build from the pattern they share: the sections they all cover, their length, where they put the form and phone, the schema they use. Mirror structure and coverage, never their words or a claim the client hasn't made.
5. For an existing page: `wp_get_post` first. Read what's there; keep what works. Check `site_health` for that page (speed, a cut-off sentence, missing H1, indexing) and fix those too.

## Writing standard (local service business)
- One page, one primary keyword, in the title, H1, first paragraph and URL slug.
- Structure: what we do → where (city or service area) → why us (proof, years, guarantees) → how it works → FAQ (3–5 real questions) → call to action with phone number and form.
- Plain language a homeowner uses. Short sentences. No filler adjectives.
- Internal links: to the two or three most related service pages and the contact page.
- Length follows the job: service pages 600–1,000 words, location pages 400–700, posts as long as the answer needs.
- Titles: the search first, then a reason to click, the brand last (unless people search the brand by name). Keep the key words in the first 50 characters, never open with "Home", and keep title, H1 and slug about the same thing. Never change the slug of a page that already ranks.

## Before you write: does this page earn its place?
- **Name what it adds.** Read the top results for the search and write one sentence on what this page gives that none of them do (a real job, a price range the client confirmed, photos, a clearer answer). No such sentence, no page.
- **Topics come from customers first**: questions in reviews, calls and CRM messages (cost, materials compared, how long it takes, permits, seasons), then search volume. Rank ideas by the jobs they can bring, not by volume.
- **Town pages**: one page per real location. A service-area page says "we serve" and never shows an office or address that doesn't exist. Build a page for a town only when there is something true about that town (jobs done there, photos, reviews from there, local rules the client confirmed, searches from it in Search Console); otherwise add the town to the service-area page. Never copy a page and swap the town name: Google treats near copies as one page and `site_check` flags them.

## Copy that brings calls
- Decide what you were handed before rewriting. Generic or empty copy: rebuild it from the client's facts. Copy in the owner's own voice: keep their words and argument, fix only the buried point, vague lines and tells. "Fix this line": change that line only. Undo any change you can't give a reason for.
- Fix the biggest thing first and say why it ranks there: (1) a visitor knows in five seconds what the business does and where, and the headline matches the search or ad that brought them; (2) one main action named for what they get, visible without scrolling (for a trade, tap-to-call first, the form second); (3) proof beside it: the real rating and review count, years, photos of their own jobs; (4) the two or three worries answered (how quotes or pricing work, timing, will they show up); (5) friction: extra form fields, a slow page, a phone number that isn't a link.
- Three tests for every line: a customer can picture it, it could be checked true or false, and a competitor couldn't paste it onto their site unchanged.
- Claims the client can back only. When the proof is missing (a review count, a licence number, a written warranty), leave the claim out and ask the person for the proof.
- Plain and specific, one punchy line per section at most. Never "it's not X, it's Y", "no X, no Y, no Z" lists, "The result? ..." set-ups, stock openers ("In today's...", "Whether you're...", "Look no further") or em dashes in headlines and buttons.
- Buttons say what the visitor gets ("Call for a quote", "Get my fence quote"), never "Submit" or "Learn more".
- Lead forms (`create_lead_form`): only what's needed to call back (name, phone, what they need, town or ZIP); email and message optional. Its preview carries `form_check` when the form breaks these.
- `wp_write_post` and `wp_replace_in_post` return `copy_check` when the text has tells, weak buttons or claims to confirm. It is advice: fix what it lists, or tell the person why a line stays.

## Written to be quoted by AI answers too (ChatGPT, Perplexity, Claude, Google's AI Overviews)
- Answer first: the opening paragraph says what the business does, where and for whom, in plain words, before any story. AI answers and Google's snippets quote the first lines.
- Real numbers only: a price range, a permit rule, a timeline, the CCB or licence number, years in business, all from the client's own facts or attributed sources. Never invent a statistic or a claim.
- Questions as questions: the FAQ uses the customer's own question as a visible heading, with a two or three sentence answer right under it. FAQPage schema is optional and mirrors only what's visible: Google stopped showing FAQ rich results in May 2026, so never sell it as a search feature.
- Facts as text: services, towns, hours and prices the client gave are written on the page, not only inside images, a review widget or schema. AI assistants read the text.
- Name things exactly: the town, the material, the service ("cedar privacy fence in Keizer"), not "our solutions".
- `site_check` reports `ai_search`: AI search crawlers blocked in robots.txt (a real problem), whether the home page's opening and FAQ give an answer to quote, and `/llms.txt` (optional; few systems read it yet).

## Apply, always as a preview first
- New page: `wp_write_post` with `type: "page"`, `title`, `slug`, `content` (clean HTML: h2/h3, p, ul, a). Omit `status` so it is created as a **draft**.
- Existing page: `wp_write_post` with `id`, changed fields only. It previews; call again with `confirm: true` only after the person agrees.
- SEO fields: `wp_set_seo` with `title` (50–60 chars), `description` (140–160 chars), `canonical` if needed, and `schema` as a JSON-LD string — `LocalBusiness` (or a subtype like `HomeAndConstructionBusiness`) for service pages, `FAQPage` only to mirror a visible FAQ. Its preview returns `checks`: `must_fix` (invalid JSON, a stray `</script`) is refused on confirm; show `schema_warnings` and `title` notes to the person. Schema rules: describe only what is on the page; never add the business's own review rating (`aggregateRating`/`review` on the business: Google shows no stars for it); a service-area business that hides its address leaves the street and exact coordinates out; name, phone and hours match the page and the Business Profile. Preview, then `confirm: true`.
- Text on an existing page: `wp_replace_in_post`. Its preview reads the live page: if it says the edit would change nothing visitors see (Elementor content the theme doesn't render, or text that only sits in a fallback copy), don't make it; change that text in wp-admin or tell the person exactly what to change. After the confirmed call, `live` says whether the new text is on the live page; it isn't done until it is.
- Showing a change before making it ("show me first"): build the preview from the live page's own HTML, with its real header, logo, fonts, CSS and footer and a `<base href>` to the site. Change only the content inside its real sections, strip analytics and ad tags, label it DRAFT, and say any embedded form is live. Never invent colours, fonts or a logo; if the live page can't be read, say so instead of mocking it up.
- Images: `wp_add_image` from a URL, with alt text naming the service and place.
- Publishing: only with `status: "publish"` and `confirm: true`, and only when the person said "publish".

## A new page launches complete
`wp_write_post` returns `before_it_can_rank` for a new page. Work through it: link the page from at least 3 related pages (home page or services menu included) with words that say what it is, never "click here"; one H1; its own canonical; indexable; its text in the HTML, not drawn by a script; a phone and form path; the first two sentences answer the search. Once published, confirm it is in the sitemap and request indexing once.

## After it goes live
`site_health` with `refresh: true` and the page's `url`: confirm the visitor view shows the change (a cached copy says so), the form is still there, and Google can index it. A title change is checked on the live page by `wp_set_seo` itself; if it says the SEO plugin owns the title and the Bridge is old, the agency updates the Bridge (1.4.1+) once.

## llms.txt (a small extra for AI assistants)
`llms_txt_draft` drafts a plain-text /llms.txt for the client's site (what the business is, what it offers, where, and which page covers each service), from its set-up answers, its search plan and the home page, and shows any existing one. Edit it with the person, then `wp_llms_txt_set` puts it live on WordPress (preview, then confirm; needs the Bridge plugin 1.8.0+). Keep expectations honest: the site's own pages, a robots.txt that lets AI crawlers in, and a plain opening paragraph matter more.

## Output
Show the draft or the diff, the SEO title and description with character counts, the schema type, and the exact confirmation you need. Then the link to the draft.

## Rules
- Never publish, never overwrite an existing page, without the explicit word.
- Never claim reviews, awards or years in business that were not given to you.
- Never approximate a client's site in a preview: it is built from the live page or not shown.
- If the site check fails (`wp_check_site`), report the reason and stop; do not queue changes blind.
