{ pkgs ? import <nixpkgs> {} }:

pkgs.mkShell {
  buildInputs = [
    pkgs.gnumake
    pkgs.biber
    (pkgs.texlive.combine {
      inherit (pkgs.texlive)
        scheme-medium
        koma-script
        biblatex
        biber
        mathtools
        bm
        algorithms
        algorithmicx
        listings
        booktabs
        subcaption
        cleveref
        latexmk;
    })
  ];
}
