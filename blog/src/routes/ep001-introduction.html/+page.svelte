<script>
	import hero      from './hero.png';
	import isolated  from './isolated.png';
	import shared    from './shared.png';
	import ownership from './ownership.png';
	import templates from './templates.png';
	import variants  from './variants.png';
</script>

<p class="dateline">Unpublished draft · Nawa Man</p>
<h1 id="ep001-introduction">[TITLE PLACEHOLDER]</h1>
<p class="subtitle">Isolated and repeatable development environments — for you, your team, and the AI on it.</p>

<figure class="hero">
	<img src={hero} alt="Your computer on the left, the project's booth in the middle, and every teammate running the same booth on the right" />
	<figcaption>One project, one booth — on your machine and on everyone else's.</figcaption>
</figure>

<p>
	This is <a href="https://codingbooth.io">CodingBooth</a>. CodingBooth creates
	<strong>isolated</strong> and <strong>repeatable</strong> development environments called
	<em>booths</em>. You put a booth in your project, and from then on the project carries its own
	environment with it.
</p>
<p class="video-aside">
	Prefer to watch? Here's the same introduction as a
	<a href="https://www.youtube.com/TODO-YOUTUBE-URL" target="_blank" rel="noopener">90-second video</a>.
</p>

<h2>Isolated</h2>
<p>
	A booth is isolated so you can have <strong>the exact toolchains your project needs</strong>,
	independent of your host and of your other projects. Your computer may have Python 3.14; this
	project's booth can have Python 3.11 and Kotlin, and neither one notices the other. Each project
	gets its own booth, so you can work on several at once without conflicts.
</p>
<p>
	It is isolated the other way too: <strong>whatever changes inside the booth doesn't interfere
	with the rest of your system</strong>. Install an experimental tool, try a risky upgrade, let an
	agent run whatever it wants — the blast radius ends at the booth. Your host stays clean.
</p>

<figure>
	<img src={isolated} alt="The host has Java and Python 3.14; the booth has Python 3.11 and Kotlin, highlighted as separate from the host" />
	<figcaption>The host keeps its tools; the booth keeps the project's.</figcaption>
</figure>

<h2>Repeatable</h2>
<p>
	A booth is repeatable because <strong>it is created by following a defined spec</strong> — plain
	text that lives in the project's <code>.booth/</code> folder, right next to your code and under
	version control with it.
</p>
<pre><code># .booth/Boothfile
setup python
setup kotlin</code></pre>
<p>
	Because the booth is built from that spec, you get <strong>the same environment tomorrow, the day
	after, and next week</strong>. Nothing accumulates and nothing drifts. When the environment needs
	to change, the spec changes, and that change is reviewed like any other commit.
</p>

<h2>Shared With the Whole Team</h2>
<p>
	The spec travels with the repo, so repeatable also means <strong>others on your team get the same
	environment too</strong>. Clone the repo, run the booth, and you're at parity with everyone else —
	same tools, same versions, same defaults.
</p>
<pre><code>git clone &lt;repo&gt; &amp;&amp; cd &lt;repo&gt; &amp;&amp; ./booth</code></pre>
<p>
	That includes <strong>the new hire trying to onboard</strong>, who no longer spends their first
	day installing toolchains from a wiki page. And it includes <strong>the AI one</strong>: a coding
	agent working in the same booth sees the same tools you do, and is fenced in by the same
	isolation.
</p>

<figure>
	<img src={shared} alt="The project's spec in the shared repository; each teammate, and each machine, gets an identical booth from it" />
	<figcaption>Push the spec once — every teammate gets the same booth.</figcaption>
</figure>

<h2>Designed With Developers in Mind</h2>

<h3>Your files stay yours</h3>
<p>
	CodingBooth handles your project so you <strong>don't need to worry about file ownership and
	permissions</strong>. The project folder is mounted into the booth, and the booth runs as your
	host user — so anything you create or build inside is owned by you outside. No root-owned
	leftovers, no <code>sudo chown</code> afterwards.
</p>

<figure>
	<img src={ownership} alt="The project folder on the host is mounted into the booth, owned by the same user on both sides" />
	<figcaption>Same files, same owner — inside the booth and out.</figcaption>
</figure>

<h3>Ready-made setups for almost everything</h3>
<p>
	CodingBooth comes with <strong>tons of ready-to-use setup templates</strong> for languages,
	frameworks, middleware, databases, IDEs and AI tools — over 330 setups, 200 templates and 330
	extensions. Pick them in <code>booth config</code> and it writes the spec for you.
</p>

<figure>
	<img src={templates} alt="The booth config screen listing language templates such as Go and Java, with their extensions" />
	<figcaption><code>booth config</code> — pick what the project needs; the spec is generated for you.</figcaption>
</figure>

<h3>Work the way you prefer</h3>
<p>
	A booth lets you <strong>interact with your code the way you like</strong>, from the terminal all
	the way to a full desktop. The same project can run as a plain shell (<em>base</em>), VS Code in
	the browser (<em>codeserver</em>), Jupyter (<em>notebook</em>), or a complete Linux desktop
	(<em>desktop</em>).
</p>

<figure>
	<img src={variants} alt="The four booth variants: base terminal, codeserver, desktop and notebook" />
	<figcaption>Terminal, browser IDE, notebook or full desktop — your choice.</figcaption>
</figure>

<h2>Try It</h2>
<p>
	Put CodingBooth in your project today — and thank me later.
</p>

<hr />

<h2>Learn More</h2>
<ul class="links">
	<li><a href="https://codingbooth.io">codingbooth.io</a> — the website</li>
	<li><a href="https://codingbooth.io/more.html">Deep dive</a> — more about CodingBooth</li>
	<li><a href="https://github.com/NawaMan/CodingBooth">GitHub</a> — source &amp; issues</li>
</ul>

<nav class="post-nav">
	<span class="nav-prev"></span>
	<a class="nav-home" href="./">↑ back to the blog</a>
	<span class="nav-next"></span>
</nav>

<style>
	.dateline { font-size: 0.9em; opacity: 0.6; margin-bottom: 0.2em; }
	h1 { font-size: 2.5em; margin: 0 0 0.15em; line-height: 1.15; }
	.subtitle { font-size: 1.25em; opacity: 0.85; font-style: italic; margin-top: 0; }
	h2 { margin-top: 1.8em; color: #7fd9ff; }
	h3 { margin-top: 1.4em; opacity: 0.95; }
	p { line-height: 1.6; }
	a { color: #7fd9ff; }
	code { font-family: 'Fira Code', monospace; font-size: 0.9em; }
	em { color: #f0d27f; font-style: italic; }
	strong { color: #f0d27f; }

	figure { margin: 1.8em 0; text-align: center; }
	figure img { max-width: 70%; height: auto; border-radius: 6px; box-shadow: 0 2px 12px rgba(0,0,0,0.35); }
	figure.hero img { max-width: 100%; }
	figcaption { margin-top: 0.5em; font-size: 0.9em; opacity: 0.7; font-style: italic; }

	.video-aside {
		margin: 1.5em 0;
		padding: 0.75rem 1rem;
		border-left: 3px solid #7fd9ff;
		background: rgba(255,255,255,0.04);
		border-radius: 0 4px 4px 0;
		font-size: 0.95em;
		font-style: italic;
	}
	.video-aside a { font-style: normal; }

	pre {
		background: #0e1112;
		border: 1.5px solid #2a3a40;
		border-radius: 10px;
		padding: 1em 1.3em;
		overflow-x: auto;
		margin: 1.2em 0;
	}
	pre code {
		font-family: 'Fira Code', monospace;
		font-size: 0.95em;
		line-height: 1.6;
		color: #cfe9f1;
		white-space: pre;
	}

	hr { border: 0; border-top: 1px solid #2a3a40; margin: 2.5em 0 1.5em; }
	ul.links li { margin: 0.3em 0; }

	.post-nav {
		display: flex;
		justify-content: space-between;
		align-items: baseline;
		gap: 1.5em;
		margin-top: 2.5em;
		padding-top: 1.2em;
		border-top: 1px solid #2a3a40;
		font-size: 0.95em;
	}
	.post-nav .nav-prev { flex: 1; text-align: left; }
	.post-nav .nav-home { flex: 0 0 auto; text-align: center; opacity: 0.8; }
	.post-nav .nav-next { flex: 1; text-align: right; }
</style>
