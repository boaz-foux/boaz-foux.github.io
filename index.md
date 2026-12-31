---
layout: default
---

<section id="home" class="cyber-panel p-7 sm:p-10 md:p-14 cyber-clip">
    <div class="relative mb-6 ml-auto w-fit sm:absolute sm:top-0 sm:right-0 sm:mb-0 bg-cyber-cyan text-cyber-black font-orbitron text-[11px] font-black px-3.5 py-1.5 uppercase tracking-widest flex items-center gap-2">
        <span class="status-dot" aria-hidden="true"></span>
        <span>Status: Online</span>
    </div>
    <div class="flex flex-col md:flex-row items-center gap-8 md:gap-10">
        <div class="relative group avatar-reticle shrink-0">
            <div class="absolute -inset-1.5 bg-gradient-to-br from-cyber-cyan via-cyber-purple to-cyber-pink rounded-full blur-md opacity-45 group-hover:opacity-85 transition duration-300"></div>
            <img src="{{ '/assets/in-profile.jpeg' | relative_url }}" alt="Boaz Foux" class="relative w-36 h-36 md:w-44 md:h-44 rounded-full object-cover border-2 border-cyber-cyan/90">
        </div>
        <div class="text-center md:text-left space-y-4">
            <div class="space-y-2">
                <p class="font-mono text-xs text-cyber-cyan/80 uppercase tracking-[0.22em]">// node_profile :: active</p>
                <h1 class="font-orbitron text-4xl sm:text-5xl md:text-6xl font-black tracking-tight text-white uppercase italic leading-none">
                    <span class="glitch-heading" data-text="BOAZ FOUX">Boaz <span class="text-cyber-cyan">Foux</span></span>
                </h1>
                <p class="font-orbitron text-sm sm:text-lg text-cyber-pink font-semibold uppercase tracking-wider">
                    Senior Software Engineer <span class="text-slate-500">//</span> Full-Stack &amp; Infrastructure
                </p>
            </div>
            <p class="text-slate-300 text-base sm:text-lg max-w-xl leading-relaxed">
                Passionate about building scalable client-side infrastructure, browser performance optimization, and intelligent web platforms.
            </p>
            <div class="flex flex-wrap justify-center md:justify-start gap-3 pt-1">
                <a href="#experience" data-text="View Experience" class="glitch-link cyber-btn cyber-btn-primary font-orbitron text-xs sm:text-sm font-bold px-5 py-2.5 tracking-wider uppercase cyber-clip-sm">
                    View Experience
                </a>
                <a href="#contact" data-text="Initiate_Contact" class="glitch-link cyber-btn cyber-btn-secondary font-orbitron text-xs sm:text-sm font-bold px-5 py-2.5 tracking-wider uppercase cyber-clip-sm">
                    Initiate_Contact
                </a>
            </div>
        </div>
    </div>
</section>

<section id="summary" class="cyber-panel border-l-4 border-l-cyber-pink p-7 sm:p-9 cyber-clip">
    <h2 class="font-orbitron text-xl sm:text-2xl font-bold text-cyber-cyan uppercase tracking-wider mb-4 flex items-center gap-2.5">
        <span class="text-cyber-pink font-mono">//</span>
        <span>01. Professional Summary</span>
    </h2>
    <p class="text-slate-200 text-lg sm:text-xl leading-relaxed max-w-3xl">
        Experienced web developer with a strong proficiency in JavaScript/TypeScript and a passion for creating simple yet intelligent infrastructure designs. Proven track record of delivering innovative solutions across complex runtime environments, optimizing performance, and driving measurable engineering growth.
    </p>
</section>

<section id="experience" class="space-y-8">
    <div class="border-b border-cyber-cyan/25 pb-4 flex flex-col sm:flex-row sm:items-end justify-between gap-2">
        <h2 class="font-orbitron text-2xl sm:text-3xl font-extrabold text-cyber-cyan uppercase tracking-wider flex items-center gap-2.5">
            <span class="text-cyber-pink font-mono">//</span>
            <span>02. Work Experience</span>
        </h2>
        <span class="font-mono text-xs text-slate-400 uppercase tracking-widest">sys.log // career_timeline</span>
    </div>

    <div class="experience-timeline space-y-6">
        <div class="timeline-node timeline-node-active cyber-panel cyber-panel-interactive p-6 md:p-8 cyber-clip space-y-5">
            <div class="flex flex-col md:flex-row md:items-start justify-between gap-3 border-b border-white/10 pb-4">
                <div>
                    <p class="font-mono text-[11px] text-cyber-pink uppercase tracking-widest mb-1">Current Role</p>
                    <h3 class="font-orbitron text-xl sm:text-2xl font-bold text-white">Senior Software Engineer</h3>
                    <p class="text-cyber-pink font-orbitron font-semibold text-base sm:text-lg">Taboola</p>
                </div>
                <span class="font-mono text-xs text-cyber-cyan bg-cyber-cyan/10 border border-cyber-cyan/35 px-3 py-1.5 w-fit shrink-0">
                    March 2022 - Present
                </span>
            </div>

            <div class="grid grid-cols-1 sm:grid-cols-3 gap-3">
                <div class="bg-cyber-black/60 border border-cyber-cyan/20 px-4 py-3 cyber-clip-sm">
                    <p class="font-orbitron text-lg font-extrabold text-cyber-cyan">Up to -15%</p>
                    <p class="font-mono text-[11px] text-slate-400 uppercase tracking-wider">CPA Reduction</p>
                </div>
                <div class="bg-cyber-black/60 border border-cyber-cyan/20 px-4 py-3 cyber-clip-sm">
                    <p class="font-orbitron text-lg font-extrabold text-white">180,000</p>
                    <p class="font-mono text-[11px] text-slate-400 uppercase tracking-wider">Publishers / Partners</p>
                </div>
                <div class="bg-cyber-black/60 border border-cyber-pink/25 px-4 py-3 cyber-clip-sm">
                    <p class="font-orbitron text-lg font-extrabold text-cyber-pink">2 Products</p>
                    <p class="font-mono text-[11px] text-slate-400 uppercase tracking-wider">Built from Zero</p>
                </div>
            </div>

            <ul class="space-y-2.5 text-slate-300">
                <li class="flex items-start gap-3">
                    <span class="text-cyber-pink font-mono font-bold mt-0.5">&gt;</span>
                    <span>Implemented new technologies into core systems, enhancing performance and reducing CPA by up to 15% across 180,000 publishers/partners.</span>
                </li>
                <li class="flex items-start gap-3">
                    <span class="text-cyber-pink font-mono font-bold mt-0.5">&gt;</span>
                    <span>Conceptualized and built infrastructure for 2 new products, enabling Taboola to penetrate new markets.</span>
                </li>
                <li class="flex items-start gap-3">
                    <span class="text-cyber-pink font-mono font-bold mt-0.5">&gt;</span>
                    <span>Specialized in 3rd party scripts supporting Taboola's global client base.</span>
                </li>
            </ul>
        </div>

        <div class="timeline-node cyber-panel cyber-panel-interactive p-6 md:p-8 cyber-clip space-y-6">
            <div class="flex flex-col md:flex-row md:items-start justify-between gap-3 border-b border-white/10 pb-4">
                <div>
                    <h3 class="font-orbitron text-xl sm:text-2xl font-bold text-white">Senior Software Engineer &amp; Tech Lead</h3>
                    <p class="text-cyber-pink font-orbitron font-semibold text-base sm:text-lg">Tikal Code Value</p>
                </div>
                <span class="font-mono text-xs text-cyber-cyan bg-cyber-cyan/10 border border-cyber-cyan/35 px-3 py-1.5 w-fit shrink-0">
                    March 2016 - March 2022
                </span>
            </div>

            <p class="text-xs font-mono text-slate-400 uppercase tracking-widest">
                // Expand consulting engagements (9):
            </p>

            <div class="space-y-2.5">
                <details class="engagement-item group overflow-hidden">
                    <summary class="flex flex-col items-start gap-1 sm:flex-row sm:justify-between sm:items-center p-4 cursor-pointer hover:bg-cyber-cyan/5 transition-colors">
                        <span class="font-orbitron text-sm sm:text-base font-bold text-cyber-cyan flex items-center gap-3 min-w-0 text-left">
                            <span class="arrow-icon" aria-hidden="true"></span> LivePerson
                        </span>
                        <span class="text-xs text-slate-400 font-mono">Herzliya [2021 - 2022]</span>
                    </summary>
                    <div class="px-4 pb-4 pt-3 text-sm sm:text-base text-slate-300 border-t border-white/10 space-y-1.5">
                        <p>&bull; Built and maintained conversational AI agent workspace.</p>
                        <p>&bull; Developed a "puppeteer-core" based proxy, streamlining debugging processes and accelerating development.</p>
                    </div>
                </details>

                <details class="engagement-item group overflow-hidden">
                    <summary class="flex flex-col items-start gap-1 sm:flex-row sm:justify-between sm:items-center p-4 cursor-pointer hover:bg-cyber-cyan/5 transition-colors">
                        <span class="font-orbitron text-sm sm:text-base font-bold text-cyber-cyan flex items-center gap-3 min-w-0 text-left">
                            <span class="arrow-icon" aria-hidden="true"></span> Screenovate Technologies (Acquired by Intel)
                        </span>
                        <span class="text-xs text-slate-400 font-mono">Ra'anana [2020 - 2021]</span>
                    </summary>
                    <div class="px-4 pb-4 pt-3 text-sm sm:text-base text-slate-300 border-t border-white/10 space-y-1.5">
                        <p>&bull; Developed customized applications facilitating communication between mobile phones and desktop apps.</p>
                        <p>&bull; Specialized in web development using React/Redux, Vanilla JavaScript, and native webview/browser APIs.</p>
                    </div>
                </details>

                <details class="engagement-item group overflow-hidden">
                    <summary class="flex flex-col items-start gap-1 sm:flex-row sm:justify-between sm:items-center p-4 cursor-pointer hover:bg-cyber-cyan/5 transition-colors">
                        <span class="font-orbitron text-sm sm:text-base font-bold text-cyber-cyan flex items-center gap-3 min-w-0 text-left">
                            <span class="arrow-icon" aria-hidden="true"></span> Indoor Robotics
                        </span>
                        <span class="text-xs text-slate-400 font-mono">Tel-Aviv [2020]</span>
                    </summary>
                    <div class="px-4 pb-4 pt-3 text-sm sm:text-base text-slate-300 border-t border-white/10 space-y-1.5">
                        <p>&bull; Developed and maintained web interfaces and REST servers for a robotics platform.</p>
                        <p>&bull; Leveraged Vue.js, Node.js, ROS, CircleCI, and AWS for seamless integration.</p>
                    </div>
                </details>

                <details class="engagement-item group overflow-hidden">
                    <summary class="flex flex-col items-start gap-1 sm:flex-row sm:justify-between sm:items-center p-4 cursor-pointer hover:bg-cyber-cyan/5 transition-colors">
                        <span class="font-orbitron text-sm sm:text-base font-bold text-cyber-cyan flex items-center gap-3 min-w-0 text-left">
                            <span class="arrow-icon" aria-hidden="true"></span> Anodot
                        </span>
                        <span class="text-xs text-slate-400 font-mono">Remote [2020]</span>
                    </summary>
                    <div class="px-4 pb-4 pt-3 text-sm sm:text-base text-slate-300 border-t border-white/10">
                        <p>&bull; Integrated system services with a new d3 topology map POC using React Redux and Express.</p>
                    </div>
                </details>

                <details class="engagement-item group overflow-hidden">
                    <summary class="flex flex-col items-start gap-1 sm:flex-row sm:justify-between sm:items-center p-4 cursor-pointer hover:bg-cyber-cyan/5 transition-colors">
                        <span class="font-orbitron text-sm sm:text-base font-bold text-cyber-cyan flex items-center gap-3 min-w-0 text-left">
                            <span class="arrow-icon" aria-hidden="true"></span> Source Defense
                        </span>
                        <span class="text-xs text-slate-400 font-mono">Rosh Haayin [2019 - 2020]</span>
                    </summary>
                    <div class="px-4 pb-4 pt-3 text-sm sm:text-base text-slate-300 border-t border-white/10">
                        <p>&bull; Designed and developed analytics infrastructure and contributed to web security solutions.</p>
                    </div>
                </details>

                <details class="engagement-item group overflow-hidden">
                    <summary class="flex flex-col items-start gap-1 sm:flex-row sm:justify-between sm:items-center p-4 cursor-pointer hover:bg-cyber-cyan/5 transition-colors">
                        <span class="font-orbitron text-sm sm:text-base font-bold text-cyber-cyan flex items-center gap-3 min-w-0 text-left">
                            <span class="arrow-icon" aria-hidden="true"></span> NEX
                        </span>
                        <span class="text-xs text-slate-400 font-mono">Tel-Aviv [2018 - 2019]</span>
                    </summary>
                    <div class="px-4 pb-4 pt-3 text-sm sm:text-base text-slate-300 border-t border-white/10">
                        <p>&bull; Developed features and maintained NASDAQ BrokerTec's admin platform.</p>
                    </div>
                </details>

                <details class="engagement-item group overflow-hidden">
                    <summary class="flex flex-col items-start gap-1 sm:flex-row sm:justify-between sm:items-center p-4 cursor-pointer hover:bg-cyber-cyan/5 transition-colors">
                        <span class="font-orbitron text-sm sm:text-base font-bold text-cyber-cyan flex items-center gap-3 min-w-0 text-left">
                            <span class="arrow-icon" aria-hidden="true"></span> Namogoo
                        </span>
                        <span class="text-xs text-slate-400 font-mono">Tel-Aviv [2018]</span>
                    </summary>
                    <div class="px-4 pb-4 pt-3 text-sm sm:text-base text-slate-300 border-t border-white/10 space-y-1.5">
                        <p>&bull; Initiated and developed a centralized UI library for company sites, ensuring a unified look and accelerating development.</p>
                        <p>&bull; Built and maintained web interfaces and Jenkins integration scripts.</p>
                    </div>
                </details>

                <details class="engagement-item group overflow-hidden">
                    <summary class="flex flex-col items-start gap-1 sm:flex-row sm:justify-between sm:items-center p-4 cursor-pointer hover:bg-cyber-cyan/5 transition-colors">
                        <span class="font-orbitron text-sm sm:text-base font-bold text-cyber-cyan flex items-center gap-3 min-w-0 text-left">
                            <span class="arrow-icon" aria-hidden="true"></span> E8 Storage (Acquired by Amazon)
                        </span>
                        <span class="text-xs text-slate-400 font-mono">Tel-Aviv [2016 - 2018]</span>
                    </summary>
                    <div class="px-4 pb-4 pt-3 text-sm sm:text-base text-slate-300 border-t border-white/10">
                        <p>&bull; Led the development of the UI, RESTful API, and infrastructure of NVMe storage controllers.</p>
                    </div>
                </details>

                <details class="engagement-item group overflow-hidden">
                    <summary class="flex flex-col items-start gap-1 sm:flex-row sm:justify-between sm:items-center p-4 cursor-pointer hover:bg-cyber-cyan/5 transition-colors">
                        <span class="font-orbitron text-sm sm:text-base font-bold text-cyber-cyan flex items-center gap-3 min-w-0 text-left">
                            <span class="arrow-icon" aria-hidden="true"></span> Shellanoo Group
                        </span>
                        <span class="text-xs text-slate-400 font-mono">Herzliya [2016]</span>
                    </summary>
                    <div class="px-4 pb-4 pt-3 text-sm sm:text-base text-slate-300 border-t border-white/10">
                        <p>&bull; Constructed and maintained a portfolio of search engine websites using React and Redux.</p>
                    </div>
                </details>
            </div>
        </div>

        <div class="timeline-node grid grid-cols-1 md:grid-cols-2 gap-6">
            <div class="cyber-panel cyber-panel-interactive p-6 cyber-clip flex flex-col gap-2">
                <div class="flex items-start justify-between gap-2">
                    <div>
                        <h3 class="font-orbitron text-lg font-bold text-white">Software Engineer</h3>
                        <p class="text-cyber-pink font-orbitron text-sm font-semibold">Montiera</p>
                    </div>
                </div>
                <p class="text-xs text-cyber-cyan font-mono">June 2015 - February 2016</p>
                <p class="text-sm sm:text-base text-slate-300 mt-1">Developed company tools, web services, smart installers, and Chrome extensions for web adtech platforms.</p>
            </div>
            <div class="cyber-panel cyber-panel-interactive p-6 cyber-clip flex flex-col gap-2">
                <div class="flex items-start justify-between gap-2">
                    <div>
                        <h3 class="font-orbitron text-lg font-bold text-white">NOC</h3>
                        <p class="text-cyber-pink font-orbitron text-sm font-semibold">TeleMessage</p>
                    </div>
                </div>
                <p class="text-xs text-cyber-cyan font-mono">July 2011 - July 2012</p>
            </div>
            <div class="cyber-panel cyber-panel-interactive p-6 cyber-clip md:col-span-2 flex flex-col gap-2">
                <div>
                    <h3 class="font-orbitron text-lg font-bold text-white">Paratroopers Sergeant</h3>
                    <p class="text-cyber-pink font-orbitron text-sm font-semibold">Israel Defence Force</p>
                </div>
                <p class="text-xs text-cyber-cyan font-mono">March 2004 - February 2007</p>
                <p class="text-sm sm:text-base text-slate-300 mt-1">Managed the Finance Division, overseeing financial reports and services.</p>
            </div>
        </div>
    </div>
</section>

<section id="skills" class="grid grid-cols-1 md:grid-cols-2 gap-6 md:gap-8">
    <div class="cyber-panel cyber-panel-interactive p-7 sm:p-8 cyber-clip space-y-5">
        <h2 class="font-orbitron text-xl sm:text-2xl font-bold text-cyber-cyan uppercase tracking-wider flex items-center gap-2.5">
            <span class="text-cyber-pink font-mono">//</span>
            <span>03. Tech Stack</span>
        </h2>
        <div>
            <p class="text-[11px] font-mono text-slate-400 uppercase tracking-widest mb-2">Languages</p>
            <p class="text-white font-semibold text-base sm:text-lg">JavaScript, TypeScript, English (Fluent), Hebrew (Native)</p>
        </div>
        <div>
            <p class="text-[11px] font-mono text-slate-400 uppercase tracking-widest mb-2.5">Frameworks &amp; Tools</p>
            <div class="flex flex-wrap gap-2">
                <span class="skill-tag bg-cyber-cyan/10 border border-cyber-cyan/30 text-cyber-cyan text-xs font-mono px-3 py-1.5 cyber-clip-sm">React</span>
                <span class="skill-tag bg-cyber-cyan/10 border border-cyber-cyan/30 text-cyber-cyan text-xs font-mono px-3 py-1.5 cyber-clip-sm">Vue.js</span>
                <span class="skill-tag bg-cyber-cyan/10 border border-cyber-cyan/30 text-cyber-cyan text-xs font-mono px-3 py-1.5 cyber-clip-sm">Angular.js</span>
                <span class="skill-tag bg-cyber-cyan/10 border border-cyber-cyan/30 text-cyber-cyan text-xs font-mono px-3 py-1.5 cyber-clip-sm">Node.js</span>
                <span class="skill-tag bg-cyber-cyan/10 border border-cyber-cyan/30 text-cyber-cyan text-xs font-mono px-3 py-1.5 cyber-clip-sm">Service Workers</span>
                <span class="skill-tag bg-cyber-cyan/10 border border-cyber-cyan/30 text-cyber-cyan text-xs font-mono px-3 py-1.5 cyber-clip-sm">Chrome Extensions</span>
                <span class="skill-tag bg-cyber-cyan/10 border border-cyber-cyan/30 text-cyber-cyan text-xs font-mono px-3 py-1.5 cyber-clip-sm">Docker</span>
                <span class="skill-tag bg-cyber-cyan/10 border border-cyber-cyan/30 text-cyber-cyan text-xs font-mono px-3 py-1.5 cyber-clip-sm">AWS</span>
                <span class="skill-tag bg-cyber-cyan/10 border border-cyber-cyan/30 text-cyber-cyan text-xs font-mono px-3 py-1.5 cyber-clip-sm">Grafana</span>
                <span class="skill-tag bg-cyber-cyan/10 border border-cyber-cyan/30 text-cyber-cyan text-xs font-mono px-3 py-1.5 cyber-clip-sm">MongoDB</span>
                <span class="skill-tag bg-cyber-cyan/10 border border-cyber-cyan/30 text-cyber-cyan text-xs font-mono px-3 py-1.5 cyber-clip-sm">Git</span>
                <span class="skill-tag bg-cyber-cyan/10 border border-cyber-cyan/30 text-cyber-cyan text-xs font-mono px-3 py-1.5 cyber-clip-sm">BigQuery</span>
                <span class="skill-tag bg-cyber-cyan/10 border border-cyber-cyan/30 text-cyber-cyan text-xs font-mono px-3 py-1.5 cyber-clip-sm">Kusto</span>
                <span class="skill-tag bg-cyber-cyan/10 border border-cyber-cyan/30 text-cyber-cyan text-xs font-mono px-3 py-1.5 cyber-clip-sm">ELK</span>
                <span class="skill-tag bg-cyber-cyan/10 border border-cyber-cyan/30 text-cyber-cyan text-xs font-mono px-3 py-1.5 cyber-clip-sm">Prometheus</span>
            </div>
        </div>
    </div>

    <div class="cyber-panel cyber-panel-interactive p-7 sm:p-8 cyber-clip flex flex-col justify-between gap-6">
        <div class="space-y-5">
            <h2 class="font-orbitron text-xl sm:text-2xl font-bold text-cyber-cyan uppercase tracking-wider flex items-center gap-2.5">
                <span class="text-cyber-pink font-mono">//</span>
                <span>Education</span>
            </h2>
            <div class="space-y-2">
                <p class="font-mono text-[11px] text-cyber-pink uppercase tracking-widest">Academic Degree</p>
                <h3 class="font-orbitron text-xl font-bold text-white leading-snug">Afeka Tel Aviv Academic College of Engineering</h3>
                <p class="text-cyber-pink font-semibold text-lg">B.Sc. in Software Engineering</p>
                <p class="text-xs text-slate-400 font-mono pt-1">2009 - 2014 // Tel-Aviv</p>
            </div>
        </div>
        <div class="border-t border-white/10 pt-4 flex items-center justify-between font-mono text-[11px] text-slate-500 uppercase tracking-widest">
            <span>Status: Verified</span>
            <span class="text-cyber-cyan/80">[B.SC // SE]</span>
        </div>
    </div>
</section>

<section id="contact" class="cyber-panel cyber-panel-pink p-8 md:p-14 cyber-clip text-center space-y-6">
    <p class="font-mono text-xs text-cyber-pink uppercase tracking-[0.25em]">// open_channel</p>
    <h2 class="font-orbitron text-[1.35rem] sm:text-3xl md:text-4xl font-black text-cyber-cyan uppercase tracking-wide sm:tracking-wider whitespace-nowrap">
        <span class="glitch-heading" data-text="INITIATE_CONTACT">Initiate_Contact</span>
    </h2>
    <p class="text-slate-300 text-base sm:text-lg max-w-lg mx-auto leading-relaxed">
        Reach out for collaboration opportunities, technical inquiries, or consulting engagements.
    </p>
    <div class="flex flex-wrap justify-center gap-4 pt-2">
        <a href="mailto:{{ site.email }}" data-text="Email Me" class="glitch-link cyber-btn cyber-btn-primary font-orbitron text-xs sm:text-sm font-bold px-7 py-3.5 tracking-wider uppercase cyber-clip-sm">
            Email Me
        </a>
        <a href="https://github.com/{{ site.github_username }}" target="_blank" rel="noopener" data-text="GitHub" class="glitch-link cyber-btn cyber-btn-secondary font-orbitron text-xs sm:text-sm font-bold px-7 py-3.5 tracking-wider uppercase cyber-clip-sm">
            GitHub
        </a>
        <a href="https://www.linkedin.com/in/boaz-foux-57060623/" target="_blank" rel="noopener" data-text="LinkedIn" class="glitch-link cyber-btn cyber-btn-secondary font-orbitron text-xs sm:text-sm font-bold px-7 py-3.5 tracking-wider uppercase cyber-clip-sm">
            LinkedIn
        </a>
    </div>
</section>
