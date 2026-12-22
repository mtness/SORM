// Collapse all navigation sections except the active one
document.addEventListener('DOMContentLoaded', function() {
  const sections = document.querySelectorAll('.sumi-nav-section');
  sections.forEach(function(section) {
    if (!section.classList.contains('is-active')) {
      const details = section.querySelector('details');
      if (details) {
        details.removeAttribute('open');
      }
    }
  });
});
