# Play Store listing (draft, tk-555b)

Draft only: nothing is submitted. Free, no monetisation. Closed alpha first;
no production without Al's explicit go. Not served on the website (the subsites
build only takes `docs/site/`).

## App name (30 max)

Rolidecks: Card Launcher

## Short description (80 max)

A rolodex home screen for small phones. Offline, no ads, no account.

## Full description (4000 max)

Rolidecks is a home screen made for small phones like the iKKO Mind One. Instead of a grid of icons, your apps live on a deck of coloured cards that overlap like a rolodex. Flip through the deck, open a card, and its apps sit in a row you scroll sideways.

• Cards are folders: name them, colour them, and put any apps on them
• The front card is the one you use most; flip back for the rest
• Shortcuts other apps add ("add to home screen") land on your deck
• Follows the phone's rotation; the deck fits whatever screen it has
• Built for card-sized screens, and works on any phone with Android 8 or later

Offline, with no ads
Rolidecks has no internet permission, so it can't send anything anywhere. There are no ads, no accounts and no tracking. Your decks are stored on your phone.

Why it asks to see all your apps
A home screen has to list every app you can open so you can put them on your cards and launch them. That's the only thing the list is used for, and it never leaves the phone.

## Category and tags

- Category: **Personalization**
- Tags: Launcher, Home screen, Minimalist

## Contact

- Website: https://stagfoo.com/rolidecks/
- Privacy policy: https://stagfoo.com/rolidecks/privacy
- Email: yo@stagfoo.com

## Data safety

- Does the app collect or share user data? **No.** It has no internet permission.
- Data stored on the device only: deck layout, saved shortcuts, settings. Uninstalling deletes it.

## QUERY_ALL_PACKAGES declaration (Console > App content > Sensitive permissions)

> Rolidecks is a home screen (launcher app): it registers for the HOME intent and is offered in Settings > Default apps > Home app. Its core purpose is to show every launchable app installed on the device and let the user organise them onto cards and open them, which requires the full list of installed packages. The list is used only on the device to display and launch apps, is never stored off the device or transmitted (the app has no internet permission), and is not used for any other purpose.

## Still needed before a Play upload

- **Icon**: the launcher icon is a vector drawable; Play needs a 512×512 PNG. Under the stagfoo-design rule (tk-48a4) it should be the app's pinned mascot rendered in 3D, but Rolidecks has no pinned mascot yet. Al: pin one (3D builder), or say which icon to use.
- **Screenshots**: real ones (portrait, the Mind One's 1080×1240 is fine for Play: ratio under 2:1). Uncommitted README screenshots exist in the main checkout (24 Nov, not this ticket's).
- **Feature graphic** (1024×500): from the Play listing builder once the icon/mascot is settled.
