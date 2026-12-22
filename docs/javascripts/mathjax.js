/**
 * MathJax configuration for ΨORM documentation.
 * Enables KaTeX rendering for inline and display math.
 */
window.MathJax = {
  tex: {
    inlineMath: [
      ['$', '$'],
      ['\\(', '\\)']
    ],
    displayMath: [
      ['$$', '$$'],
      ['\\[', '\\]']
    ],
    processEscapes: true,
    processEnvironments: true
  },
  options: {
    skipHtmlTags: ['script', 'noscript', 'style', 'textarea', 'code'],
    // Enable fast loading for large documents
    load: ['input/tex', 'input/mathjax3', 'output/CommonHTML', 'output/SVG']
  }
};
