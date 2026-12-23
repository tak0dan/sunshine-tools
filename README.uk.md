[English](README.md) | [Українська](README.uk.md) | [Español](README.es.md) | [Français](README.fr.md)

# sunshine-tools

### TODO :
Попередньо пакувати пакети з AUR з їхнього оригінального джерела й оригінального репозиторію, AUR-first із пріоритетом над sunshineos-repo з версією n-1.
Виправити sunshine-update, завчасно завантажуючи illogical-impulse із репозиторію end4, а не з репозиторію tak0dan.
- Що це за чортівня?:
```
☀ Restore points
  ✔ snapper configured for /
  ✔ snapper-timeline.timer enabled
  ✔ snapper-cleanup.timer enabled
  ✔ grub-btrfsd.service enabled
  ✔ 12 restore point(s) available
  ✔ Snapper limits keep the boot menu short
  ✔ no old restore points
  ✔ 12 restore point(s): within the 20 that are kept
  ✔ automatic snapshot before/after every update (snap-pac)
  ✔ snapshots appear in the GRUB menu

☀ System health checks (garuda-health)
  ✔ no problems found by the other checks

1 problem(s) found
```
і

```

☀ Identity
  ✘ system identity was changed (an update replaced os-release/issue)
ln: failed to create symbolic link ''$'\033''[31m/etc/os-release': No such file or directory
Identity could not be restored
```
^
|__ OS: Sunshine OS x86_64 (Sol) — це давно підтримувана ідентичність і, крім того, типова ГОЛОВНА ідентичність системи. (Виправити перевірку та базу даних ідентичностей).


- sunshine-update ПЕРЕД показом анімації МАЄ виконати злиття пакетів. (!!!)

- Потрібно оновити .patch для dotfiles Hyprland від end4 або перейти на bootstrap, який додасть:
1. Вибір мови.
2. Налаштування типових комбінацій клавіш:
    Кнопка виклику (Enter/Q(типово))  <__. -- Залежність вибору, тож їх можна упакувати в пресети (end4/sun)
    Кнопка закриття (Q/C(типово)) ________|
   Додати АВТОПОВОРОТ? (Для користувачів Lenovo Yoga 9) (якщо виявлено lenovo, ніколи не налаштовувати автоматично)
   Типово вмикає перемикач для кожного вікна та облік використання мов.
   Логотип Fastfetch?:
     Поточний (логотип, який використовує користувач)
     Sun (поточний логотип проєкту)
     SunshineOS (типовий ASCII-логотип SunshineOS_Sol)
     Suns (викликає підменю з пресетами для сонць)

3. Встановити додаткові шпалери? <-- Завантажує репозиторій sunshineos-wallpapers у типовий каталог шпалер
4. Увімкнути генерацію кольорів wallust?
    (Y   /   n)
     ^
     |______Викликає підменю вибору (підтримує множинний вибір):
                     btop
                     spotify (встановлює spicetify, запускає скрипт налаштування)
                     icons

5. Інші зміни, не перелічені тут, мають зберігатися.
6. tap-to-click типово ввімкнено
7. правий клік і правий дотик замінюють дотик двома пальцями для викликів дій ПКМ.



Інструменти [Sunshine OS](https://github.com/tak0dan/SunshineOS), розташовані точно так, як вони встановлюються (`usr/local/bin/...`).
Кожна система Sunshine OS отримує їх через `sunshine-toolsync`, який першим запускає `sunshine-update`: інструмент ремонту, виправлений сьогодні, працює на
кожній встановленій системі завтра, без нового ISO і без очікування пакета.

| Інструмент | Що робить |
|------|--------------|
| `sunshine-update` | оновлює систему, AUR, Flatpak (і Nix на Sirius); ранжує дзеркала; спершу завантажує найновіші інструменти |
| `sunshine-doctor` | перевіряє ідентичність, менеджер пакетів, завантаження, диск, служби, знімки; `--fix` виправляє те, що безпечно; `--json` перелічує кожну знахідку із серйозністю (critical/high/low/info, sunshine-health злито); `--before-update` — те, що засіб оновлення виконує першим (код 3 лише для critical) |
| `sunshine-rescue` | з **live-сесії**: знаходить встановлену систему (LUKS, btrfs `@`), монтує її та ремонтує базу даних пакетів, ядро, initramfs, GRUB, fstab; скидає паролі; fsck; chroot |
| `sunshine-fix-pacman` | ремонтує pacman: блокування, keyring, дзеркала, бази даних, помічник AUR |
| `sunshine-fix` | одну ділянку за раз (`network audio display gpu storage`) і пресети ремонту (`keyring reset-audio reinstall-native fullfix reset-snapper`): кожен виводить свій план і потребує `--yes` або введеного «yes»; `reset-snapper` потребує власного слова |
| `sunshine-interventions` | виправлення перед оновленням для відомих поломок; файли надходять із підписаним релізом інструментів, виконуються раз після точки відновлення, лише коли їх перелічує підписаний маніфест (`run`, `list`, `--dry-run`); формат — у `usr/share/sunshine/interventions.d/README` |
| `sunshine-conflicts` | заздалегідь переглядає конфлікти `pacman -Su` і відповідає лише на пари з підписаного `pacman-replaces.tsv` (`--ask 4`); невідома пара ніколи не отримує відповіді |
| `sunshine-support` | звіт підтримки з прихованими даними; `--forum` виводить блок ```, `--upload` надсилає його на `support_paste_url` (https, типово жодного) після попереднього перегляду та введеного «yes» |
| `sunshine-downgrade` | повертається до старішої версії одного пакета: спочатку кеш, потім Arch Linux Archive (підпис перевіряється), спершу точка відновлення |
| `sunshine-boot-repair` | ремонт GRUB і initramfs у запущеній системі |
| `sunshine-kernel` | кілька ядер поруч (linux, lts, zen, hardened, CachyOS ...), запис за замовчуванням, видалення |
| `sunshine-performance` | один перемикач для zram, sysctl, планувальників вводу-виводу, earlyoom, ananicy, TRIM, журналу; `bench` показує числа |
| `sunshine-gaming` | графічний стек для виявленого GPU, Steam, Proton, Lutris, Gamemode, MangoHud, Gamescope, налаштування |
| `sunshine-desktops` | встановлення KDE, GNOME, Xfce, Cinnamon, MATE, Budgie, LXQt, COSMIC, i3, Sway, Hyprland, niri, Openbox, Qtile, bspwm, Awesome поряд із Plasma |
| `sunshine-sddm-theme` | вибирає тему входу Sunshine SDDM у drop-in, не чіпає автовхід/сесії, `undo` повертає стару |
| `sunshine-welcome`, `sunshine-apps` | графічні точки входу |

Точки відновлення (`sunshine-snapshot`) і toolbox (`sunshine-toolbox`) — окремі пакети в `[sunshine]`, а не файли цього репозиторію.
Цей репозиторій генерується: змінюйте цей текст у `docs/TOOLS-README.md` репозиторію Sunshine OS.

## Як працює реліз

`tools/publish-tools.sh` у репозиторії Sunshine OS збирає файли, пише `manifest.json` (версія + SHA-256 і режим кожного файлу)
і підписує маніфест та архів (`--build`, з каталогом ключів як параметром); `--publish` замінює ресурси релізу
`tools-2026d`. `sunshine-toolsync update` завантажує маніфест, перевіряє підпис за допомогою `repo-keys` відносно ключів, яким ця система довіряє
зараз (піни пакета `sunshine-keyring` і прийняті заяви про ключі), і встановлює файл
лише якщо його SHA-256 збігається з підписаним маніфестом **і** його шлях — один зі шляхів Sunshine. Змінені файли резервуються
(`/var/lib/sunshine/tools-backup`), тож `sunshine-toolsync rollback` повертає попередні.

Конвертувати будь-яку систему Arch: додайте репозиторій `[sunshine]` із [sunshineos-repo](https://github.com/tak0dan/sunshineos-repo), встановіть `sunshine-base`
(або виконайте `sunshine-converge`), а далі `sunshine-update` підтримує інструменти актуальними.

`sunshine-converge --convert` також вибирає тему входу Sunshine SDDM, у drop-in у `/etc/sddm.conf.d/`, що містить лише
`[Theme] Current=sunshine`. Автовхід, каталог сесій і всі інші параметри входу не чіпаються. Якщо було обрано іншу тему,
її файл спершу копіюється до `<file>.pre-sunshine`. Скасуйте зміну командою `sudo sunshine-sddm-theme undo` (або видаліть
`/etc/sddm.conf.d/zz-sunshine-theme.conf`); стара тема повертається разом із копією.

Попередній реліз `tools` залишається як є, для систем, які ще довіряють попередньому ключу; вони переходять через оновлення пакета.

## Ліцензія

Код: GPL-3.0-or-later ([текст](https://github.com/tak0dan/SunshineOS/blob/main/LICENSE)). Сторонні матеріали зберігають власні примітки.

## Звіти про роботу

Кожна дія з цими інструментами фіксується в [WORK_REPORTS.md](https://github.com/tak0dan/SunshineOS/blob/main/docs/WORK_REPORTS.md), і нові звіти пишуться там.
Кожен звіт — це заголовок `[Device]-[git local name]-[email]-[user]-[date]-[task]-[commit message]:`, за яким ідуть докладний опис, тести, результати, залежності, наступні кроки (якщо є) та додаткові примітки.
