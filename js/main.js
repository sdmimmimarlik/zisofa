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

  // 5. İletişim Formu (FormSubmit AJAX -> sdmimmimarlik@gmail.com, Çok Dilli TR/EN/AR)
  var forms = document.querySelectorAll('.zisofa-contact-form');
  forms.forEach(function (form) {
    form.addEventListener('submit', function (e) {
      e.preventDefault();
      var htmlLang = (document.documentElement.lang || '').toLowerCase();
      var path = window.location.pathname || '';
      var lang = htmlLang.indexOf('ar') === 0 || path.indexOf('/ar/') !== -1 ? 'ar'
               : (htmlLang.indexOf('en') === 0 || path.indexOf('/en/') !== -1 ? 'en' : 'tr');

      var i18n = {
        tr: {
          kvkkAlert: 'Lütfen KVKK aydınlatma ve iletişim onay kutusunu işaretleyiniz.',
          sending: 'Gönderiliyor...',
          success: 'Talebiniz başarıyla iletildi. En kısa sürede sizinle irtibat kurulacaktır.',
          fallback: 'Gönderim esnasında geçici bir aksaklık oluştu. Doğrudan <a href="mailto:bilgi@zisofa.com" style="text-decoration:underline;font-weight:700;">bilgi@zisofa.com</a> veya <a href="https://wa.me/905530648444" target="_blank" rel="noopener" style="text-decoration:underline;font-weight:700;">WhatsApp (+90 553 064 84 44)</a> üzerinden iletebilirsiniz.'
        },
        en: {
          kvkkAlert: 'Please check the privacy and communication consent box before submitting.',
          sending: 'Sending...',
          success: 'Your inquiry has been received. Our studio will get in touch with you shortly.',
          fallback: 'A temporary network issue occurred. You may reach us directly at <a href="mailto:bilgi@zisofa.com" style="text-decoration:underline;font-weight:700;">bilgi@zisofa.com</a> or via <a href="https://wa.me/905530648444" target="_blank" rel="noopener" style="text-decoration:underline;font-weight:700;">WhatsApp (+90 553 064 84 44)</a>.'
        },
        ar: {
          kvkkAlert: 'يرجى تحديد مربع الموافقة على معالجة بيانات التواصل قبل الإرسال.',
          sending: 'جارٍ الإرسال...',
          success: 'تم استلام رسالتكم بنجاح. سيتواصل معكم فريقنا في أقرب وقت.',
          fallback: 'حدث خلل مؤقت أثناء الإرسال. يمكنكم التواصل معنا مباشرة عبر <a href="mailto:bilgi@zisofa.com" style="text-decoration:underline;font-weight:700;">bilgi@zisofa.com</a> أو <a href="https://wa.me/905530648444" target="_blank" rel="noopener" style="text-decoration:underline;font-weight:700;">واتساب (+90 553 064 84 44)</a>.'
        }
      }[lang];

      var kvkk = form.querySelector('input[name="kvkk"]');
      if (kvkk && !kvkk.checked) {
        alert(i18n.kvkkAlert);
        return;
      }

      var submitBtn = form.querySelector('button[type="submit"]');
      var origText = submitBtn ? submitBtn.innerText : '';
      if (submitBtn) {
        submitBtn.disabled = true;
        submitBtn.innerText = i18n.sending;
      }

      var statusEl = form.querySelector('.form-status');
      if (statusEl) {
        statusEl.style.display = 'block';
        statusEl.innerHTML = i18n.sending;
      }

      var formData = new FormData(form);
      if (!formData.has('_captcha')) formData.append('_captcha', 'false');
      if (!formData.has('_template')) formData.append('_template', 'table');
      if (!formData.has('_subject')) {
        var subjField = form.querySelector('[name="subject"]');
        var subjVal = subjField ? subjField.value : 'Web İletişim';
        formData.append('_subject', 'ZISOFA (' + lang.toUpperCase() + ') | ' + subjVal);
      }

      fetch('https://formsubmit.co/ajax/sdmimmimarlik@gmail.com', {
        method: 'POST',
        headers: { 'Accept': 'application/json' },
        body: formData
      })
      .then(function (res) {
        if (!res.ok) throw new Error('HTTP ' + res.status);
        return res.json();
      })
      .then(function (data) {
        if (data && (data.success === 'true' || data.success === true)) {
          if (statusEl) {
            statusEl.style.display = 'block';
            statusEl.innerHTML = i18n.success;
          } else {
            alert(i18n.success);
          }
          form.reset();
        } else {
          throw new Error('FormSubmit rejected');
        }
      })
      .catch(function () {
        if (statusEl) {
          statusEl.style.display = 'block';
          statusEl.innerHTML = i18n.fallback;
        } else {
          alert(i18n.fallback.replace(/<[^>]+>/g, ''));
        }
      })
      .finally(function () {
        if (submitBtn) {
          submitBtn.disabled = false;
          submitBtn.innerText = origText;
        }
      });
    });
  });
});
