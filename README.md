# ⚔️ TwinGear v2.3.4 — MoP 5.4.8 Character Analyzer, 34-Spec Guide & Raid Scanner

**TwinGear v2.3.4** is an all-in-one PvE and PvP gear auditor, real-time stat advisor, raid and battleground scanner, mouseover tooltip enhancer, and account roster tracker built for **TwinStar WoW (Mists of Pandaria 5.4.8 — Helios & Persés)**.

It calculates authentic Level 90 combat rating conversions, dynamic racial and raid buff adjustments, specialization stat priorities, and peer-to-peer (P2P) stat synchronization.

---

## ✨ What's New in v2.3.4

- **📌 Persistent Mini-Bar (200×20 px):** Starts cleanly in a compact bar showing your name, equipped iLvl, and spec while saving its screen position across reloads and logins.
- **🖱️ Window Controls & Position Lock:** Double-click the bar or header to expand or collapse the window directly beneath it, right-click the bar to lock or unlock its position, and right-click the resize grip to maximize to 145%.
- **📖 Complete 34-Spec How to Play Guides:** Hovering over **Sec. Priority** reveals accurate SoO BiS gems, enchants, consumables, openers, single-target and AoE rotations, and talent-aware tips for every specialization.
- **🛡️ Accurate PvP Gear Audit:** Ignores Gladiator transmogs and socketed PvP gems when counting equipped PvP items.
- **🏆 Personal Raid & Challenge Mode Stats:** Tracks strictly per-character raid kills, medals, and best times alongside 5-tab navigation (**PvE**, **PvP**, **Equipment**, **Group Scan**, **Alts & Currencies**).

- **⚔️ Dedicated 34-Spec PvP Tab (`PvP.lua`):** Tracks live PvP Power, PvP Resilience, Hit/Expertise soft caps, and spell hit caps across all 11 classes and 34 specializations.
- **🏟️ Arena & RBG Priorities + Guide Tooltips:** Displays side-by-side stat priorities for Arena and RBG, recommended gems/enchants, and interactive hover tooltips explaining cap differences.
- **🛡️ PvP Gear & Rating Audit:** Checks equipped PvP items, CC Break / Proc trinkets, BG food/flasks, Arena/RBG ratings, and Honor/Conquest points.
- **💬 Smart Mouseover Tooltips & P2P Sync:** Hover over players to view their specialization, equipped iLvl, and live synced stats.
- **🎨 Clean 5-Tab Interface:** Easy switching between **PvE**, **PvP**, **Equipment**, **Group Scan**, and **Alts & Currencies**, plus automatic update notices.
- **🔧 Core Data, Localization & Bindings Update:** Refined MoP 5.4.8 stat formulas, class guides, rotation tables, PvP tables, translations, and keybindings (`MoPData.lua`, `SpecGuide.lua`, `SpecTooltips.lua`, `Stats.lua`, `PvP.lua`, `Locales.lua`, `Bindings.xml`).

---

## 🧠 Smart Stats, Breakpoints, Tooltips & Live Gearing Advice

### 1. Authentic MoP 5.4.8 Stat & Breakpoint Engine (`Stats.lua`, `SpecGuide.lua` & `SpecTooltips.lua`)
TwinGear calculates exact Level 90 rating conversions from your gear, reforges, gems, enchants, racials, and raid buffs:
* **Dynamic Hit & Expertise Caps:**
  * **PvE:** Tracks `7.50%` (`2,550` rating) Melee/Ranged Hit, `15.00%` (`5,100` rating) Caster Spell Hit, and `7.50%` / `15.00%` Expertise caps, automatically adjusting for **Draenei (`+1%` Hit)**, **Weapon Expertise Racials** (*Human*, *Dwarf*, *Orc*, *Gnome*, *Troll*), and **Spirit/Expertise-to-Hit** caster conversions.
  * **PvP:** Tracks `3.00%` (`1,020` rating) Melee/Ranged Hit & Expertise soft caps and `6.00%` (`2,040` rating) Caster Spell Hit so you never waste secondary stats on overcapped ratings in Arenas or RBGs.
* **Haste Breakpoints & Crit Caps:** Calculates exact Haste rating thresholds for extra DoT/HoT ticks and GCD reductions (factoring in **Goblin `+1%` Haste** and the **5% Raid Haste aura**), plus **Shatter** soft caps for *Frost Mages*.
* **Actionable Color-Coded Advice & How to Play Guides:** Every stat and cap is highlighted in **Green** (optimal/capped), **Yellow** (near cap), or **Red** (under/overcapped), while hovering over **Sec. Priority** reveals complete MoP 5.4.8 openers, single-target/AoE rotations, and talent-aware tips.

### 2. Smart Mouseover Tooltips & Zero-Blame P2P Sync (`TwinGear.lua` & `Sync.lua`)
* **Instant Mouseover Tooltips (`/tg tooltip`):** Hover your cursor over any player to immediately see their active **Specialization & Role**, true **Equipped Item Level**, **PvE/PvP Readiness** (missing gems/enchants, PvP gear count, tier set status), and **Live P2P Synced Data** (exact stats, raid progression, and Challenge Mode medals).
* **Dual Inspection Modes (`Exact Stats` vs. `Gear Audit`):**
  * **Exact Stats:** Uses hidden addon channels (`GUILD`, `RAID`, `PARTY`, `BATTLEGROUND`, `WHISPER`) to share 100% accurate character sheet percentages and active buffs between TwinGear users.
  * **Gear Audit (Universal Fallback):** Works seamlessly even on players who **do not** have TwinGear installed ( only with limitations, if the player does not have the addon ) — auditing their gear, item upgrades, tier bonuses, and missing enhancements without lag or inspect locks.

---
## ⚔️ Complete 11-Class & 34-Specialization Coverage (PvE & PvP)

TwinGear includes dedicated stat priorities, cap formulas, breakpoint thresholds, complete **How to Play** rotation guides (Opener, Single-Target, AoE/Cleave & Key Mechanics), and tailored **Arena (2v2/3v3)** vs. **BG/RBG** gearing advice for every single class and specialization in *Mists of Pandaria 5.4.8*:

| **Class** | **Specializations Covered (34 Total)** | **Key PvE & PvP Breakpoints / Priorities Tracked** |
|---|---|---|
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

## 📋 Complete Tab-by-Tab Guide

1. **📌 Compact Mini-Bar:** Shows your name, equipped iLvl, and spec at a glance. **Left Double-Click** expands/collapses the full analyzer window; **Right-Click** locks or unlocks its screen position.
2. **📊 PvE:** Primary and secondary stats, tank avoidance, interactive 3D character preview, and color-coded spec priorities with full **How to Play** tooltips.
3. **⚔️ PvP:** Live PvP Power, PvP Resilience, 3% Hit/Exp caps, Arena and RBG stat weights, and hover tooltips explaining rating caps.
4. **🛡️ Equipment:** Full 16-slot gear check with item upgrades, tier sets, legendary cloak, meta gem, and missing enchants or sockets.
5. **👥 Group Scan:** Fast 5–40 man raid and battleground scanner showing roles, specs, flask/food buffs, and gear readiness.
6. **🌟 Alts & Currencies:** Account overview for up to 50 characters tracking item levels, currencies, bonus rolls, weekly world bosses, and raid lockouts.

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

- **Key Bindings:** Configurable in-game via `Esc → Key Bindings → TwinGear 2.3.4`.
- **Quick Inspect:** Right-click any player name in chat or unit frames and select **TwinGear Inspect**, or click the integrated button on your Character (`C`) and Inspect frames.

---

## 📥 Download & Installation (Windows, Linux & macOS)

1. Go to [**Releases**](https://github.com/Bulbasaur-TwinStar/TwinGear/releases/tag/v2.3.4) and download **`TwinGear.zip`** (`v2.3.4`).
2. Extract the archive so you have a single folder named **`TwinGear`** (containing `TwinGear.toc`, `PvP.lua`, `SpecGuide.lua`, `SpecTooltips.lua`, `Textures/`, etc.).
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
<img width="1208" height="845" alt="5" src="https://github.com/user-attachments/assets/310a1f97-62fa-4697-9b37-186db13fb5cc" />

