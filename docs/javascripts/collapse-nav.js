// Collapse all navigation sections except the active one on initial load
// Users can still manually expand/collapse sections by clicking
document.addEventListener('DOMContentLoaded', function() {
  const sections = document.querySelectorAll('.sumi-nav-section');
  sections.forEach(function(section) {
    if (!section.classList.contains('is-active')) {
      const details = section.querySelector('details');
      if (details && details.hasAttribute('open')) {
        // Store original state and close it
        details.dataset.wasOpen = 'true';
        details.removeAttribute('open');
      }
    }
  });
});
