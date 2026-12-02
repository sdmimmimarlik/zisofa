/* ==========================================================================
   ZISOFA.COM - Çekirdek Arayüz ve Güvenlik Zırhı
   SDMIM Standartları: Görsel koruma kalkanı, Lightbox, Mobil Menü, SSS Akordeon
   ========================================================================== */

document.addEventListener('DOMContentLoaded', function () {
  // 1. Görsel Koruma Kalkanı (Sağ tık ve sürükleme engeli)
  document.addEventListener('contextmenu', function (e) {
    if (e.target && e.target.tagName === 'IMG') {
      e.preventDefault();
    }
  });
  document.addEventListener('dragstart', function (e) {
    if (e.target && e.target.tagName === 'IMG') {
      e.preventDefault();
    }
  });

  // 2. Mobil Menü
  var menuBtn = document.getElementById('mobileMenuBtn');
  var mainNav = document.getElementById('mainNav');
  if (menuBtn && mainNav) {
    menuBtn.addEventListener('click', function () {
      var isOpen = mainNav.classList.toggle('open');
      menuBtn.textContent = isOpen ? 'Kapat' : 'Menü';
      menuBtn.setAttribute('aria-expanded', isOpen ? 'true' : 'false');
    });
  }

  // 3. SSS Akordeon
  var faqButtons = document.querySelectorAll('.faq-question');
  faqButtons.forEach(function (btn) {
    btn.addEventListener('click', function () {
      var item = btn.closest('.faq-item');
      var answer = item.querySelector('.faq-answer');
      var isOpen = item.classList.contains('open');

      document.querySelectorAll('.faq-item.open').forEach(function (openItem) {
        openItem.classList.remove('open');
        openItem.querySelector('.faq-answer').style.maxHeight = null;
      });

      if (!isOpen) {
        item.classList.add('open');
        answer.style.maxHeight = answer.scrollHeight + 'px';
      }
    });
  });

  // 4. Proje Galerisi Lightbox
  var galleryImgs = Array.from(document.querySelectorAll('.gallery-item img'));
  if (galleryImgs.length > 0) {
    var lb = document.createElement('div');
    lb.className = 'lightbox';
    lb.innerHTML =
      '<button class="lightbox-close" aria-label="Kapat">&times;</button>' +
      '<button class="lightbox-prev" aria-label="Önceki">&#8249;</button>' +
      '<img src="" alt="Proje Görseli">' +
      '<button class="lightbox-next" aria-label="Sonraki">&#8250;</button>' +
      '<div class="lightbox-counter"></div>';
    document.body.appendChild(lb);

    var lbImg = lb.querySelector('img');
    var lbCounter = lb.querySelector('.lightbox-counter');
    var currentIndex = 0;

    function showLightbox(idx) {
      currentIndex = (idx + galleryImgs.length) % galleryImgs.length;
      lbImg.src = galleryImgs[currentIndex].src;
      lbImg.alt = galleryImgs[currentIndex].alt || 'ZISOFA Proje Görseli';
      lbCounter.textContent = (currentIndex + 1) + ' / ' + galleryImgs.length;
      lb.classList.add('open');
      document.body.style.overflow = 'hidden';
    }

    function closeLightbox() {
      lb.classList.remove('open');
      document.body.style.overflow = '';
    }

    galleryImgs.forEach(function (img, idx) {
      img.closest('.gallery-item').addEventListener('click', function () {
        showLightbox(idx);
      });
    });

    lb.querySelector('.lightbox-close').addEventListener('click', closeLightbox);
    lb.querySelector('.lightbox-prev').addEventListener('click', function () { showLightbox(currentIndex - 1); });
    lb.querySelector('.lightbox-next').addEventListener('click', function () { showLightbox(currentIndex + 1); });
    lb.addEventListener('click', function (e) { if (e.target === lb) closeLightbox(); });

    document.addEventListener('keydown', function (e) {
      if (!lb.classList.contains('open')) return;
      if (e.key === 'Escape') closeLightbox();
      if (e.key === 'ArrowLeft') showLightbox(currentIndex - 1);
      if (e.key === 'ArrowRight') showLightbox(currentIndex + 1);
    });
  }

  // 5. İletişim Formu (WhatsApp + E-posta Güvenli Yönlendirme)
  var forms = document.querySelectorAll('.zisofa-contact-form');
  forms.forEach(function (form) {
    form.addEventListener('submit', function (e) {
      e.preventDefault();
      var kvkk = form.querySelector('input[name="kvkk"]');
      if (kvkk && !kvkk.checked) {
        alert('Lütfen KVKK aydınlatma ve iletişim onay kutusunu işaretleyiniz.');
        return;
      }
      var name = (form.querySelector('[name="name"]') || {}).value || '';
      var email = (form.querySelector('[name="email"]') || {}).value || '';
      var phone = (form.querySelector('[name="phone"]') || {}).value || '';
      var subject = (form.querySelector('[name="subject"]') || {}).value || 'ZISOFA Proje Talebi';
      var message = (form.querySelector('[name="message"]') || {}).value || '';

      var body = 'Ad Soyad: ' + name + '\nE-Posta: ' + email + '\nTelefon: ' + phone + '\nKonu: ' + subject + '\n\nMesaj:\n' + message;
      var statusEl = form.querySelector('.form-status');
      if (statusEl) {
        statusEl.style.display = 'block';
        statusEl.innerHTML = 'Talebiniz hazırlanıyor... E-posta uygulamanız açılmazsa doğrudan <a href="mailto:bilgi@zisofa.com" style="text-decoration:underline;font-weight:700;">bilgi@zisofa.com</a> veya <a href="https://wa.me/905530648444?text=' + encodeURIComponent(body) + '" target="_blank" style="text-decoration:underline;font-weight:700;">WhatsApp (+90 553 064 84 44)</a> üzerinden iletebilirsiniz.';
      }
      window.location.href = 'mailto:bilgi@zisofa.com?subject=' + encodeURIComponent('ZISOFA | ' + subject) + '&body=' + encodeURIComponent(body);
    });
  });
});
