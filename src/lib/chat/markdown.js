const THINK_ICON_SVG =
	'<svg class="think-icon" width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><rect x="4" y="4" width="16" height="16" rx="2"/><rect x="9" y="9" width="6" height="6"/><line x1="9" y1="1" x2="9" y2="4"/><line x1="15" y1="1" x2="15" y2="4"/><line x1="9" y1="20" x2="9" y2="23"/><line x1="15" y1="20" x2="15" y2="23"/><line x1="20" y1="9" x2="23" y2="9"/><line x1="20" y1="14" x2="23" y2="14"/><line x1="1" y1="9" x2="4" y2="9"/><line x1="1" y1="14" x2="4" y2="14"/></svg>';

function escapeHtml(text) {
	return String(text)
		.replace(/&/g, "&amp;")
		.replace(/</g, "&lt;")
		.replace(/>/g, "&gt;")
		.replace(/"/g, "&quot;")
		.replace(/'/g, "&#39;");
}

function sanitizeHref(rawUrl) {
	const trimmed = String(rawUrl || "").trim();
	if (
		trimmed.startsWith("https://") ||
		trimmed.startsWith("http://") ||
		trimmed.startsWith("mailto:") ||
		trimmed.startsWith("/") ||
		trimmed.startsWith("#")
	) {
		return escapeHtml(trimmed);
	}
	return "#";
}

function renderInline(escaped) {
	const codeSlots = [];
	let out = escaped.replace(/`([^`]+)`/g, (_, code) => {
		const idx = codeSlots.length;
		codeSlots.push(`<code>${code}</code>`);
		return `\u0000CODE${idx}\u0000`;
	});

	out = out.replace(/\[([^\]]+)\]\(([^)\s]+)\)/g, (_, label, url) => {
		const safeUrl = sanitizeHref(url);
		return `<a href="${safeUrl}" target="_blank" rel="noopener noreferrer">${label}</a>`;
	});
	out = out.replace(/\*\*([^*]+)\*\*/g, "<strong>$1</strong>");
	out = out.replace(/(^|[^*])\*([^*]+)\*(?!\*)/g, "$1<em>$2</em>");

	return out.replace(/\u0000CODE(\d+)\u0000/g, (_, idx) => codeSlots[Number(idx)] || "");
}

function renderMarkdownBlock(raw) {
	const fenced = [];
	const withoutFences = String(raw).replace(
		/```([a-zA-Z0-9_-]*)\n([\s\S]*?)```/g,
		(_, lang, code) => {
			const idx = fenced.length;
			const cls = lang ? ` class="language-${escapeHtml(lang)}"` : "";
			fenced.push(`<pre><code${cls}>${escapeHtml(code)}</code></pre>`);
			return `\u0000FENCE${idx}\u0000`;
		},
	);

	const lines = escapeHtml(withoutFences).split("\n");
	const html = [];
	let inList = false;

	for (const line of lines) {
		const fenceMatch = line.match(/^\u0000FENCE(\d+)\u0000$/);
		if (fenceMatch) {
			if (inList) {
				html.push("</ul>");
				inList = false;
			}
			html.push(fenced[Number(fenceMatch[1])] || "");
			continue;
		}

		const listMatch = line.match(/^\s*[-*]\s+(.+)$/);
		if (listMatch) {
			if (!inList) {
				html.push("<ul>");
				inList = true;
			}
			html.push(`<li>${renderInline(listMatch[1])}</li>`);
			continue;
		}

		if (inList) {
			html.push("</ul>");
			inList = false;
		}

		const headingMatch = line.match(/^(#{1,4})\s+(.+)$/);
		if (headingMatch) {
			const level = Math.min(headingMatch[1].length + 1, 6);
			html.push(`<h${level}>${renderInline(headingMatch[2])}</h${level}>`);
			continue;
		}

		const quoteMatch = line.match(/^&gt;\s?(.*)$/);
		if (quoteMatch) {
			html.push(`<blockquote>${renderInline(quoteMatch[1])}</blockquote>`);
			continue;
		}

		if (line.trim() === "") {
			continue;
		}
		html.push(`<p>${renderInline(line)}</p>`);
	}

	if (inList) {
		html.push("</ul>");
	}

	return html.join("\n");
}

export async function getMarked() {
	return null;
}

export function renderMarkdownWithThink(rawText) {
	if (!rawText) return "";
	const text = String(rawText);
	const parts = [];
	const closedRe = /<think>([\s\S]*?)<\/think>/g;
	let lastIndex = 0;
	let match;

	while ((match = closedRe.exec(text)) !== null) {
		if (match.index > lastIndex) {
			parts.push(renderMarkdownBlock(text.slice(lastIndex, match.index)));
		}
		const inner = renderMarkdownBlock(match[1]);
		parts.push(
			`<details class="think-block"><summary class="think-summary">${THINK_ICON_SVG}<span class="think-label">Raciocínio Interno (&lt;think&gt;)</span><span class="think-pill">concluído</span></summary><div class="think-content">${inner}</div></details>`,
		);
		lastIndex = closedRe.lastIndex;
	}

	const tail = text.slice(lastIndex);
	const openIdx = tail.indexOf("<think>");
	if (openIdx !== -1) {
		if (openIdx > 0) {
			parts.push(renderMarkdownBlock(tail.slice(0, openIdx)));
		}
		const inner = renderMarkdownBlock(tail.slice(openIdx + "<think>".length));
		parts.push(
			`<details class="think-block" open><summary class="think-summary">${THINK_ICON_SVG}<span class="think-label">Pensando (&lt;think&gt;)...</span><span class="think-pill thinking">em andamento</span></summary><div class="think-content">${inner}</div></details>`,
		);
	} else if (tail) {
		parts.push(renderMarkdownBlock(tail));
	}

	return parts.join("\n");
}
