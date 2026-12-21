# ⚔️ TwinGear v2.5.0 — MoP 5.4.8 Character Analyzer, 34-Spec Interactive Guide & Raid Scanner

**TwinGear v2.5.0** is an all-in-one PvE and PvP gear auditor, interactive 34-spec class/BiS guide, real-time stat advisor, raid and battleground scanner, mouseover tooltip enhancer, and account roster tracker built for **TwinStar WoW (Mists of Pandaria 5.4.8 — Helios & Persés)**.

It calculates authentic Level 90 combat rating conversions, dynamic racial and raid buff adjustments, specialization stat priorities, and peer-to-peer (P2P) stat synchronization.

---

## ✨ What's New in v2.5.0

- **⚔️ Complete 34-Spec How to Play (PvP) Guides & 268 One-Click Macros (`PvPGuide.lua`):** Full Season 15 Prideful Arena & RBG stat priorities, gems, enchants, talents, glyphs, burst rotations, and defensive tips for every class and spec.
- **🛡 New PvP Arena & RBG Tactics Book (`OpenPvPTactics`):** Complete reference for all **15 Diminishing Returns (DR) categories**, strategies for **all 10 Rated Battleground maps**, and key enemy burst/defensive cooldown tables.
- **🐉 New SoO Raid Tactics Book (All 6 Difficulties — 84 Variants):** Covers all **14 Siege of Orgrimmar bosses** across **LFR, Flex (with live raid size scaling), 10N, 25N, 10HC, and 25HC**, plus a smart single-line **`Post to /raid`** callout with exact `BL` timings.
- **💾 One-Click `Save to /macro` with Matching Spell Icons (392 Total Macros):** Saves both PvE (124) and PvP (268) macros directly into your in-game `/macro` UI with proper icons.
- **📌 Collapsible Mini-Bars (`SoO Tactics` & `PvP Tactics`):** Roll up either tactics window into a compact `201x20` bar with saved screen positions and right-click position lock.
- **🛡 Tank & Healer Gemming Strategy (25HC Progression vs. 10HC Farm):** Detailed explanations across all 11 tank and healer specs on when and why to swap gems between survivability/mana sustain and maximum throughput.
- **🔧 Window Strata & Performance Polish:** Fixed frame layering so Blizzard windows (Spellbook, Bags, Queue popups) always open cleanly on top, and kept idle combat CPU usage at `0.00 ms`.

### Previous Release Highlights (v2.4.0)

- **📚 New `Guides & Tools` Hub & `How to Play (PvE)` Window:** Open the module launcher from the top bar, jump back to your character with **`My Spec`**, or return via **`< Guides`**.
- **📖 Complete 34-Spec Interactive Guides (204 Chapters):** Covers DPS, Tank, and Healer roles across all 11 classes with 6 dedicated tabs per specialization.
- **⚡ 130 One-Click Copy-Paste Macro Boxes:** Click any interactive macro box and press `Ctrl+C` to copy ready-made mouseover, focus, or cancelaura macros.
- **👑 534+ Siege of Orgrimmar BiS & Alternative Items:** Every item has its own dedicated row with live hover tooltips, upgrade levels, boss drop sources, and chat linking.
- **📌 Stable Mini-Bar Anchor:** Keeps the compact bar (`SetMiniMode`) locked in place when expanding or collapsing the main frame.
- **🖱️ Window Controls & Position Lock:** Double-click the header to toggle window size, right-click to lock screen position, and right-click the grip to scale to **145%**.
- **🛡️ Accurate PvP Gear Audit & 34-Spec PvP Tab (`PvP.lua`):** Tracks live PvP Power, Resilience, soft caps, and Arena/RBG weights while ignoring Gladiator transmogs.
- **🏆 Personal Raid & Challenge Mode Stats:** Logs per-character boss kills, Challenge Mode medals, and best times across a clean 5-tab layout.
- **💬 Smart Mouseover Tooltips & P2P Sync:** Hover over any player to inspect their specialization, equipped item level, and live synced stats.

---

---

## 🧠 Smart Stats, Breakpoints, Interactive Guides & Live Gearing Advice

### 1. Authentic MoP 5.4.8 Stat & Breakpoint Engine (`Stats.lua`, `SpecGuide.lua` & `Tooltips.lua`)

TwinGear calculates exact Level 90 rating conversions from your gear, reforges, gems, enchants, racials, and raid buffs:

- **Dynamic Hit & Expertise Caps:**
  - **PvE:** Tracks `7.50%` (`2,550` rating) Melee/Ranged Hit, `15.00%` (`5,100` rating) Caster Spell Hit, and `7.50%` / `15.00%` Expertise caps, automatically adjusting for **Draenei (`+1%` Hit)**, **Weapon Expertise Racials** (*Human*, *Dwarf*, *Orc*, *Gnome*, *Troll*), and **Spirit/Expertise-to-Hit** caster conversions.
  - **PvP:** Tracks `3.00%` (`1,020` rating) Melee/Ranged Hit & Expertise soft caps and `6.00%` (`2,040` rating) Caster Spell Hit so you never waste secondary stats on overcapped ratings in Arenas or RBGs.
- **Haste Breakpoints & Crit Caps:** Calculates exact Haste rating thresholds for extra DoT/HoT ticks and GCD reductions (factoring in **Goblin `+1%` Haste** and the **5% Raid Haste aura**), plus **Shatter** soft caps for *Frost Mages*.
- **Actionable Color-Coded Advice & `Guides & Tools` Hub:** Every stat and cap is highlighted in **Green** (optimal/capped), **Yellow** (near cap), or **Red** (under/overcapped), while clicking **`Guides & Tools`** in the top bar opens the full **34-Spec Interactive Guide** (Stats, Talents, Opener/Rotation, AoE/Cleave, click-to-copy Macros, and Siege of Orgrimmar BiS Gear with live hover item tooltips).

### 2. Smart Mouseover Tooltips & Zero-Blame P2P Sync (`TwinGear.lua` & `Sync.lua`)

- **Instant Mouseover Tooltips (`/tg tooltip`):** Hover your cursor over any player to immediately see their active **Specialization & Role**, true **Equipped Item Level**, **PvE/PvP Readiness** (missing gems/enchants, PvP gear count, tier set status), and **Live P2P Synced Data** (exact stats, raid progression, and Challenge Mode medals).
- **Dual Inspection Modes (`Exact Stats` vs. `Gear Audit`):**
  - **Exact Stats:** Uses hidden addon channels (`GUILD`, `RAID`, `PARTY`, `BATTLEGROUND`, `WHISPER`) to share 100% accurate character sheet percentages and active buffs between TwinGear users.
  - **Gear Audit (Universal Fallback):** Works seamlessly even on players who **do not** have TwinGear installed (only with limitations, if the player does not have the addon) — auditing their gear, item upgrades, tier bonuses, and missing enhancements without lag or inspect locks.

---
---

## ⚔️ Complete 11-Class & 34-Specialization Coverage (PvE & PvP)

TwinGear includes dedicated stat priorities, cap formulas, breakpoint thresholds, complete **6-tab interactive `How to Play (PvE)` guides** (Stats/Gems/Profs, Talents/Glyphs, Opener/Rotation, AoE/Cleave, CDs/Procs/Click-to-Copy Macros, and Siege of Orgrimmar BiS Gear with hover item tooltips), and tailored **Arena (2v2/3v3)** vs. **BG/RBG** gearing advice for every single class and specialization in *Mists of Pandaria 5.4.8*:

| **Class** | **Specializations Covered (34 Total)** | **Key PvE & PvP Breakpoints / Priorities Tracked** |
| :--- | :--- | :--- |
| **Death Knight** | Blood, Frost (2H / DW), Unholy | 7.5% PvE / 3% PvP Hit & Expertise caps (15% PvE Expertise hard cap for Blood Tank), Rune regeneration Haste scaling, Mastery vs. Crit weights, Blood avoidance & Mastery shields |
| **Druid** | Balance, Feral, Guardian, Restoration | 15% PvE / 6% PvP Spell Hit cap (Balance/Resto CC), Eclipse & DoT Haste breakpoints (`3,706` w/ 4T14 / `5,273` / `10,289`), Resto Rejuv/Efflo tick caps (`3,043` / `6,652` / `13,163`), Feral bleed Mastery, Guardian RBG Flag Carrier survivability |
| **Hunter** | Beast Mastery, Marksmanship, Survival | 7.5% PvE / 3% PvP Ranged Hit & Expertise caps, Focus regeneration Haste thresholds, Crit vs. Mastery burst weights for Arenas & RBGs |
| **Mage** | Arcane, Fire, Frost | 15% PvE / 6% PvP Spell Hit cap, Frost Shatter Crit Soft Cap (`24%` unbuffed), Fire Combustion & DoT Haste breakpoints (`3,056` / `8,882`), Arena control vs. RBG AoE cleave weights |
| **Monk** | Brewmaster, Mistweaver, Windwalker | 7.5% PvE / 3% PvP Melee Hit & Expertise caps, Brewmaster Shuffle/Energy Haste & RBG Flag Carrier builds, Mistweaver Renewing Mist Haste breakpoints (`3,145` / `6,141` / `9,158`), Windwalker Tigereye Brew Crit vs. Mastery |
| **Paladin** | Holy, Protection, Retribution | 7.5% PvE / 3% PvP Hit & Expertise caps (15% PvE Expertise hard cap for Prot), Sanctity of Battle Haste scaling, Holy Eternal Flame Haste breakpoint (`3,506` / `7,170`) & Mastery weights, Prot RBG Flag Carrier survivability |
| **Priest** | Discipline, Holy, Shadow | 15% PvE / 6% PvP Spell Hit cap (Shadow/CC), Shadow VT/DP Haste breakpoints (`8,085` / `10,124` / `14,873`), Disc Spirit/Crit/Mastery Atonement & Spirit Shell weights, Holy Renew tick cap (`4,721`) |
| **Rogue** | Assassination, Combat, Subtlety | 7.5% PvE / 3% PvP Hit & Expertise caps, Energy regeneration Haste weights (Combat), Mastery poison/finisher scaling (Assa/Sub), Sub Arena burst & control priorities |
| **Shaman** | Elemental, Enhancement, Restoration | 15% PvE / 6% PvP Spell Hit cap (Ele/CC), Enhancement 7.5% PvE / 3% PvP Dual-Wield Hit & Expertise caps, Elemental Flame Shock Haste breakpoints (`8,882` / `13,163`), Resto Riptide/Healing Rain Haste breakpoints (`3,764` / `7,613` / `11,227`) |
| **Warlock** | Affliction, Demonology, Destruction | 15% PvE / 6% PvP Spell Hit cap, Affliction Agony/Corruption/UA Haste breakpoints (`4,717` / `6,637` / `9,778` / `13,737`), Demo Doom Haste breakpoint (`8,064`), Destro Mastery Chaos Bolt scaling |
| **Warrior** | Arms, Fury, Protection | 7.5% PvE / 3% PvP Hit & Expertise caps (15% PvE Expertise hard cap for Prot), Crit Enrage scaling, Arms Arena/RBG cleave Crit vs. Mastery, Prot Shield Block/Barrier & RBG Flag Carrier survivability |

---

## 📋 Complete Tab-by-Tab & Hub Guide

1. **📌 Compact Mini-Bar:** Shows your name, equipped iLvl, and spec at a glance. **Left Double-Click** expands/collapses the full analyzer window; **Right-Click** locks or unlocks its screen position.
2. **📚 `Guides & Tools` Hub (Top Bar):** Opens the interactive guide launcher featuring **`How to Play (PvE)`** (all 34 specs with 6 dedicated tabs, click-to-copy macros, and Siege of Orgrimmar BiS Gear with hover item tooltips) and a dedicated slot for upcoming **`How to Play (PvP)`** and raid utilities.
3. **📊 PvE:** Primary and secondary stats, tank avoidance, interactive 3D character preview, and color-coded spec priorities linking straight to `[Guides & Tools] > How to Play (PvE)`.
4. **⚔️ PvP:** Live PvP Power, PvP Resilience, 3%/6% Hit/Exp caps, Arena and RBG stat weights, and hover tooltips explaining rating caps.
5. **🛡️ Equipment:** Full 16-slot gear check with item upgrades, tier sets, legendary cloak, meta gem, and missing enchants or sockets.
6. **👥 Group Scan:** Fast 5–40 man raid and battleground scanner showing roles, specs, flask/food buffs, and gear readiness.
7. **🌟 Alts & Currencies:** Account overview for up to 50 characters tracking item levels, currencies, bonus rolls, weekly world bosses, and raid lockouts.

---

## 🎮 Slash Commands, Mouse Controls & Keybindings

| Command / Control | Action |
| :--- | :--- |
| `/tg` or `/twingear` | Toggle the TwinGear mini-bar / main window |
| `/tg scan` | Start a full Party / Raid / BG scan |
| `/tg tooltip` | Toggle mouseover iLvl & specialization tooltips |
| `/tg minimap` | Toggle the minimap button |
| `/tg reset` | Reset window position, lock state, and scale to default |
| `/tgclearalts` | Clear all saved alt characters (or use the `Clear Alts` button in UI) |
| **Left Double-Click (Bar / Header)** | Smoothly expand or collapse the full analyzer window |
| **Right-Click (Bar / Header)** | Lock or unlock the window's screen position |
| **Right-Click (Bottom-Right Grip)** | Instantly maximize the window to **145%** |

- **Key Bindings:** Configurable in-game via `Esc → Key Bindings → TwinGear 2.5.0`.
- **Quick Inspect:** Right-click any player name in chat or unit frames and select **TwinGear Inspect**, or click the integrated button on your Character (`C`) and Inspect frames.

---

## 📥 Download & Installation (Windows, Linux & macOS)

1. Go to [**Releases**](https://github.com/Bulbasaur-TwinStar/TwinGear/releases/tag/v2.5.0) and download **`TwinGear`** (`v2.5.0`).
2. Extract the archive so you have a single folder named **`TwinGear`** (containing `TwinGear.toc`, `PvP.lua`, `SpecGuide.lua`, `Tooltips.lua`, `Textures/`, etc.).
3. Copy the **`TwinGear`** folder into your `World of Warcraft/Interface/AddOns/` directory.
4. Restart the game or type `/reload` in chat.


---

## 📸 Screenshots

<img width="2335" height="1363" alt="1" src="https://github.com/user-attachments/assets/23104024-542c-4822-88c8-2d1c9150f09e" />
<img width="2353" height="1369" alt="2" src="https://github.com/user-attachments/assets/ab30d906-f659-4249-b745-bcb6155f26ae" />
<img width="2353" height="1367" alt="3" src="https://github.com/user-attachments/assets/1f634d9d-f2ef-4061-8591-199bf13bcb68" />
<img width="2353" height="1367" alt="4" src="https://github.com/user-attachments/assets/8cdc2b3c-86c4-4f54-aa9e-dfc72352f4c6" />
<img width="2509" height="1416" alt="5" src="https://github.com/user-attachments/assets/613c38f8-e325-4a1c-986b-2a172ec702fd" />
<img width="4096" height="2160" alt="6" src="https://github.com/user-attachments/assets/909d4c33-c931-40e2-8f7d-b0ce3ca9bcf4" />
<img width="487" height="253" alt="7" src="https://github.com/user-attachments/assets/0b483770-595c-442f-a9df-2dc60b6e5da1" />
<img width="550" height="216" alt="8" src="https://github.com/user-attachments/assets/40f9fa0a-e4ba-419f-9b1a-54a7719913c3" />
<img width="4096" height="2160" alt="Snímek obrazovky_20261218_145038" src="https://github.com/user-attachments/assets/34ccd8ee-063c-4a8f-aa0f-4e4e28c271be" />
<img width="812" height="300" alt="Snímek obrazovky_20261218_145130" src="https://github.com/user-attachments/assets/617051cf-b606-45dc-9a95-b9becc138e83" />
<img width="813" height="255" alt="Snímek obrazovky_20261218_145253" src="https://github.com/user-attachments/assets/4686c274-aad8-49bb-a16e-43910ba50321" />
<img width="437" height="83" alt="Snímek obrazovky_20261218_145309" src="https://github.com/user-attachments/assets/ad3ed1d6-d47e-4742-b222-6b4fedb3faff" />
<img width="562" height="225" alt="Snímek obrazovky_20261218_145532" src="https://github.com/user-attachments/assets/15104fc1-2104-4a77-a089-f02ca660de42" />
<img width="682" height="242" alt="Snímek obrazovky_20261218_145646" src="https://github.com/user-attachments/assets/fcdb0c3e-3dd4-4d62-ac25-e97fdea1996b" />
<img width="2006" height="1432" alt="1" src="https://github.com/user-attachments/assets/98c89899-1048-4d83-bbde-4cfbdde2a229" />
<img width="2012" height="1432" alt="2" src="https://github.com/user-attachments/assets/19c765c4-d81e-4d03-b837-d02ff4015b22" />
<img width="2012" height="1432" alt="3" src="https://github.com/user-attachments/assets/2ea84b4d-2ec6-4d97-8ef1-5a8ab2df0b24" />
<img width="2503" height="1433" alt="4" src="https://github.com/user-attachments/assets/a8fdca44-386e-4653-9400-24fd862ff24f" />
<img width="1209" height="848" alt="1" src="https://github.com/user-attachments/assets/b688833d-39d3-49b6-b526-ab20f743aa26" />
<img width="2424" height="1434" alt="2" src="https://github.com/user-attachments/assets/8579a21d-79ec-4361-a662-02949abfbfed" />
<img width="2013" height="1434" alt="3" src="https://github.com/user-attachments/assets/16cae9db-76b1-452d-85f0-cf1d03310753" />
<img width="2035" height="1483" alt="4" src="https://github.com/user-attachments/assets/f4fbe151-f1f2-40c9-8240-9e25b99a16b4" />
<img width="2035" height="1483" alt="5" src="https://github.com/user-attachments/assets/990acc65-d927-418b-8d6f-de13289f9127" />
<img width="2035" height="1483" alt="6" src="https://github.com/user-attachments/assets/7e5266d6-db0a-4210-adce-45206a8d19ba" />
<img width="2038" height="1486" alt="7" src="https://github.com/user-attachments/assets/0aacd783-ab46-4a6c-b094-ada3ddb42547" />


