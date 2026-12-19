{ pkgs ? import <nixpkgs> {} }:

pkgs.mkShell {
  packages = with pkgs; [
    # ── C / C++ ──────────────────────────────────────────
    gcc              # gcc, g++ (já inclui binutils: as, ld, objdump)
    gnumake
    cmake
    ninja
    pkg-config
    clang-tools      # clangd, clang-format, clang-tidy
    bear             # gera compile_commands.json para o clangd
    ccache

    # ── Assembly ─────────────────────────────────────────
    nasm             # sintaxe Intel
    binutils         # as (sintaxe AT&T), ld, objdump, readelf, nm

    # ── Python ───────────────────────────────────────────
    (python3.withPackages (ps: with ps; [
      pip
      virtualenv
      pytest
      black
      ruff
    ]))

    # ── Bash ─────────────────────────────────────────────
    bash
    shellcheck       # linter
    shfmt            # formatador
    bats             # testes para scripts

    # ── Geral ────────────────────────────────────────────
    git
    gnumake
  ]
  # Depuradores que só funcionam bem em Linux
  ++ lib.optionals stdenv.isLinux [
    gdb
    valgrind
    strace
    ltrace
  ];

  # Evita avisos/erros do FORTIFY_SOURCE ao compilar com -O0 (útil para debug)
  hardeningDisable = [ "fortify" ];

  shellHook = ''
    clear
    echo "Ambiente C/C++/Python/Bash/Asm carregado"
    echo "  gcc:     $(gcc --version | head -n1)"
    echo "  python:  $(python --version)"
    echo "  nasm:    $(nasm --version)"
  '';
}
