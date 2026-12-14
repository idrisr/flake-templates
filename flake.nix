{
  outputs = { self }: {
    templates = {
      latex = {
        path = ./templates/latex;
        description = "A flake you can use to kickstart a latex project";
      };
      arxiv = {
        path = ./templates/arxiv;
        description = "A flake you can use to kickstart building an existing arxiv project";
      };
      haskell = {
        path = ./templates/haskell;
        description = "A flake you can use to kickstart a haskell project";
      };
      basic = {
        path = ./templates/basic;
        description = "A flake you can use to kickstart a bare-bones project";
      };

      python = {
        path = ./templates/python;
        description = "A flake you can use to kickstart a python project";
      };

      lean = {
        path = ./templates/lean;
        description = "A flake you can use to kickstart a lean4 project";
      };

      webpage = {
        path = ./templates/webpage;
        description = "A Markdown notes site with Pandoc, math, and interactive figures";
      };

      qemuvm = {
        path = ./templates/qemuvm;
        description = "A flake you can use to kickstart a qemu project";
      };
    };
  };
}
