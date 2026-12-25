---
layout: default
title: Blog
permalink: /blog/
noindex: true
---

<section class="space-y-8">
  <h1 class="font-orbitron text-3xl font-extrabold text-cyber-cyan uppercase tracking-wider flex items-center gap-2.5">
    <span class="text-cyber-pink font-mono">//</span>
    <span>{{ page.title }}</span>
  </h1>
  <ul class="space-y-6">
    {% for post in site.posts %}
      <li class="cyber-panel cyber-panel-interactive p-6 md:p-8 cyber-clip">
        <h2 class="font-orbitron text-xl font-bold">
          <a href="{{ post.url | relative_url }}" data-text="{{ post.title }}" class="glitch-link text-cyber-pink">
            {{ post.title }}
          </a>
        </h2>
        <p class="text-xs text-slate-400 font-mono mt-2">
          <time datetime="{{ post.date | date_to_xmlschema }}">{{ post.date | date: "%B %d, %Y" }}</time>
        </p>
        <div class="text-slate-300 mt-3 leading-relaxed">{{ post.excerpt }}</div>
      </li>
    {% endfor %}
  </ul>
</section>
