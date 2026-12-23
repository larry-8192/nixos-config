{ pkgs ? import <nixpkgs> { } }:

let
  python = pkgs.python3.withPackages (ps: with ps; [ pip pytest pyelftools ]);
  # Cross-compiler "bare metal": fornece i686-elf-gcc, i686-elf-ld etc.
  cross = pkgs.pkgsCross.i686-embedded.buildPackages;
in
pkgs.mkShell {
  # Desativa proteções do compilador que atrapalham código de kernel
  hardeningDisable = [ "all" ];

  packages = (with pkgs; [
    # C, C++ e Assembly
    gcc gnumake cmake meson ninja pkg-config
    nasm clang-tools bear

    # Depuração e análise
    gdb valgrind strace ltrace man-pages man-pages-posix

    # Python
    python

    # Ferramentas GNU para compilar toolchain, kernel e pacotes
    autoconf automake libtool bison flex gawk gnum4 texinfo gettext
    bc perl rsync wget cpio xz zstd unzip kmod

    # Emulação, imagens de disco e ISOs
    qemu grub2 xorriso mtools dosfstools e2fsprogs parted util-linux
    squashfsTools
  ]) ++ [
    cross.binutils
    cross.gcc
  ];

  # Bibliotecas e headers (kernel Linux, menuconfig etc.)
  buildInputs = with pkgs; [ ncurses openssl elfutils zlib ];

  shellHook = ''
    clear
    echo "Ambiente gerado"
  '';
}
