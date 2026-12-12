# Setup

- [Setup](#setup)
  - [Before you start](#before-you-start)
    - [Scope](#scope)
  - [How to install Arch Linux](#how-to-install-arch-linux)
  - [Bootstrap](#bootstrap)

---

## Before you start

This guide will assist you in setting up your Linux environment based on **Arch Linux** or any Arch-based distribution.

> Arch Linux is my distribution of choice for several key reasons:
>
> - Its minimalist approach allows me to customize the system exactly to my needs, without any unnecessary bloat.
> - The rolling release model ensures I always have access to the latest software updates.
> - The documentation is excellent and very helpful.
> - Installing and maintaining Arch is a more hands-on experience than many other distributions.
>
> Learn more about ["The Arch Way"](https://wiki.archlinux.org/title/Arch_terminology#The_Arch_Way) and how it defines the Arch philosophy!

### Scope

These dotfiles set up my whole desktop environment: the compositor and everything around it, the shell, the command-line tools and my apps.

The base system (network, audio, Bluetooth) is left to the installer. The dotfiles only fill the gaps: a login screen when none is installed, and a few tools where the desktop shell falls short.

## How to install Arch Linux

Whichever way you install it, create a user account with administrator (sudo) rights: the bootstrap script runs as that user, not as root.

### Vanilla Arch Linux

> As we all know, installing Arch Linux can feel like a rite of passage… if that passage involves a maze and a few panic attacks, especially for newbies.
>
> But fear not! With a magical installer, you can now skip the hair-pulling, headache-inducing parts and get straight to the fun stuff!

Follow the **archinstall** documentation to install Arch Linux on your computer: <https://wiki.archlinux.org/title/Archinstall>.

In archinstall, add your user and mark it as **superuser**.

### Arch-based distributions

> Want Arch without the manual install? Arch-based distributions ship a graphical installer and sensible defaults, and keep pacman and the AUR.

Any of them works, for example [CachyOS](https://wiki.cachyos.org/) or [EndeavourOS](https://discovery.endeavouros.com/). Follow its official installation guide.

## Bootstrap

After a fresh install of your Arch Linux flavor, you can kick off the entire installation process with a single command.

This script updates your system, installs chezmoi and pulls down your dotfiles. chezmoi asks a few questions about you and your setup, then installs the AUR helper and your entire stack of applications, enables the login screen and sets Fish as your default shell (sudo asks for your password once, and paru asks you to confirm the installation).

Log in as your user and run the following command to download and execute the script:

```sh
sh -c "$(curl -fsSL https://raw.githubusercontent.com/VouDoo/dotfiles/main/rice-my-arch.sh)"
```

Once it's done, reboot. At the login screen, choose the Umbriel session and log in to your new desktop.

If you enabled the agents feature, run `atuin setup` once so Atuin records the commands Claude Code and Pi run and they can search your history.
