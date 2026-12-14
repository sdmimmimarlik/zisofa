<#
  build_zisofa_geo_articles.ps1
  ZISOFA Perspektif için 3 yüksek bilgi kazançlı (Information Gain) teknik/fizibilite makalesini
  TR, EN ve AR (toplam 9 sayfa) olarak mevcut ZISOFA şablonlarıyla birebir uyumlu üretir;
  blog.html / en/blog.html / ar/blog.html vitrinlerine ve sitemap.xml dosyasına idempotent ekler.
#>
$ErrorActionPreference = 'Stop'
$utf8NoBom = New-Object System.Text.UTF8Encoding($false)
$root = 'C:\Users\CASPER\Desktop\zisofa-exact'
$today = '2026-12-14'

# Şablonlardan header ve footer iskeletini al
function Get-ShellParts([string]$templatePath) {
    $raw = [System.IO.File]::ReadAllText($templatePath, $utf8NoBom)
    $headerMatch = [regex]::Match($raw, '(?is)(<header class="site-header">.*?</header>)')
    $footerMatch = [regex]::Match($raw, '(?is)(<footer class="site-footer">.*?</html>)')
    return @{
        Header = $headerMatch.Groups[1].Value
        Footer = $footerMatch.Groups[1].Value
    }
}

$shells = @{
    tr = Get-ShellParts (Join-Path $root 'blog\kerpic-ve-sikistirilmis-toprak.html')
    en = Get-ShellParts (Join-Path $root 'en\blog\kerpic-ve-sikistirilmis-toprak.html')
    ar = Get-ShellParts (Join-Path $root 'ar\blog\kerpic-ve-sikistirilmis-toprak.html')
}

$articles = @(
    @{
        slug = 'toprak-villa-betonarme-maliyet-mukayesesi'
        img  = 'https://www.zisofa.com/images/home/01-zisofa-danismanlik.jpg'
        tr   = @{
            title = "Türkiye'de Sıkıştırılmış Toprak ve Kerpiç Villa Maliyeti: Betonarme ile Gerçekçi Mukayese"
            desc  = "Sıkıştırılmış toprak (rammed earth) ve ahşap konstrüksiyonlu kerpiç villaların ilk yatırım bedeli, duvar kalınlığı, radye temel ve 50 yıllık işletme iktisadı bakımından betonarme ile mukayesesi."
            read  = '4 dk'
            faq   = @(
                @{ q = 'Sıkıştırılmış toprak veya kerpiç villa betonarmeden pahalı mıdır?'; a = 'Nitelikli mimarî detaylarla inşa edilen bir monolitik toprak villanın kaba yapı duvar kalemi klasik betonarme karkas + tuğla duvara göre yaklaşık 2,5 kat işçilik ve tektonik hassasiyet gerektirir; ancak ince işler, mekanik iklimlendirme ve 50 yıllık bakım/enerji iktisadı birlikte değerlendirildiğinde toplam mülkiyet bedeli uzun vadede çok daha rasyonel bir dengeye oturur.' },
                @{ q = 'Net metrekare üzerinden bütçe hesaplarken duvar kalınlığı nasıl etkiler?'; a = 'Toprak ve kerpiç duvarlar 45–60 cm bandında masif ısıl kütle oluşturduğu için net kullanım alanına takriben +%15 brüt duvar kesiti ilave edilir. Tek katlı yapılarda radye temel oturumu tam alan, iki katlılarda ise yarım oturum üzerinden hesaplanır.' }
            )
            body  = @'
        <p>Üst segment bir arsa sahibinin fıtrî mimarlığa yönelirken sorduğu ilk somut sual ekseriyetle aynıdır: <em>"Sıkıştırılmış toprak (rammed earth) veya ahşap konstrüksiyonlu kerpiç bir villa, betonarme muadiline kıyasla ne kadara mal olur?"</em> Bu suale ham sloganlarla değil, sahadaki gerçek mühendislik kalemleriyle cevap vermek icap eder.</p>

        <h3>1. Kaba Yapı ve Duvar Tektoniği Mukayesesi</h3>
        <p>Klasik betonarme karkas + tuğla dolgu + sentetik mantolama + iç/dış sıva + boya zinciri; ilk bakışta hızlı ve ucuz görünür. Buna mukabil sıkıştırılmış toprak (rammed earth) veya stabilize kerpiç duvarlarda kalıp kurulumu, toprak eleme/nem ayarı, katmanlı sıkıştırma ve usta işçiliği yüksek hassasiyet ister.</p>
        <table style="width:100%; border-collapse:collapse; margin:20px 0; font-size:0.95rem;">
          <thead>
            <tr style="border-bottom:2px solid #212E21; text-align:left;">
              <th style="padding:10px 8px;">Mukayese Kalemi</th>
              <th style="padding:10px 8px;">Klasik Betonarme Villa</th>
              <th style="padding:10px 8px;">Monolitik Toprak / Kerpiç Villa</th>
            </tr>
          </thead>
          <tbody>
            <tr style="border-bottom:1px solid #dfd8ca;">
              <td style="padding:10px 8px;"><strong>Net &rarr; Brüt Duvar Kesiti</strong></td>
              <td style="padding:10px 8px;">20–25 cm duvar (+%8–10 brüt)</td>
              <td style="padding:10px 8px;">45–60 cm masif duvar (+%15 brüt)</td>
            </tr>
            <tr style="border-bottom:1px solid #dfd8ca;">
              <td style="padding:10px 8px;"><strong>Dış Duvar İnşa Bedeli</strong></td>
              <td style="padding:10px 8px;">Baz karkas + dolgu + mantolama</td>
              <td style="padding:10px 8px;">Klasik karkas+dolguya göre ~2,5 kat duvar tektoniği</td>
            </tr>
            <tr style="border-bottom:1px solid #dfd8ca;">
              <td style="padding:10px 8px;"><strong>Temel ve Çatı Kurgusu</strong></td>
              <td style="padding:10px 8px;">Radye temel + teras/kırma çatı</td>
              <td style="padding:10px 8px;">Radye + yüksek taş subasman + geniş saçaklı ahşap kırma çatı</td>
            </tr>
            <tr style="border-bottom:1px solid #dfd8ca;">
              <td style="padding:10px 8px;"><strong>İç/Dış Kaplama &amp; Boya</strong></td>
              <td style="padding:10px 8px;">Akrilik/sentetik boya, 5–7 yılda yenileme</td>
              <td style="padding:10px 8px;">Ham sıkıştırılmış yüzey veya tabiî kireç sıva</td>
            </tr>
            <tr>
              <td style="padding:10px 8px;"><strong>Yapısal Ömür &amp; İklim Yükü</strong></td>
              <td style="padding:10px 8px;">50–60 yıl ekonomik ömür; yüksek klima yükü</td>
              <td style="padding:10px 8px;">Asırlık ömür; pasif ısıl kütle ile düşük enerji yükü</td>
            </tr>
          </tbody>
        </table>

        <h3>2. Tek Katlı ve İki Katlı Oturumun Bütçeye Tesiri</h3>
        <p>Müstakil bir toprak meskende maliyeti belirleyen en kritik mimarî karar, yapının kat adedidir. Tek katlı bir 150 m&sup2; net villada radye temel ve geniş saçaklı ahşap kırma çatı oturumu tam brüt alan (~172,5 m&sup2;) üzerinden teşekkül eder. İki katlı kurguda ise temel ve çatı oturumu yarıya iner; bunun yerine kat döşemesi ve merdiven tektoniği devreye girer.</p>

        <h3>3. Toplam Mülkiyet İktisadı (İlk Yatırım vs. 30–50 Yıllık Seyir)</h3>
        <p>Betonarme yapılarda mantolama bozulması, ısı köprüleri, yoğuşma/küf tamiratları ve yaz-kış kesintisiz mekanik iklimlendirme giderleri 15–20 yıl içinde ciddi bir işletme faturasına dönüşür. Doğru su basman ve geniş saçakla mühürlenmiş monolitik toprak bir villa ise yaşlandıkça değer ve patina kazanır; düşük bakım ve düşük enerji sarfiyatıyla uzun vadede iktisadî üstünlük temin eder.</p>

        <p><strong>Somut Bütçe Çerçevesi:</strong> Arsanızın mıntıkası, hedeflediğiniz net metrekare ve kat adedine göre ABD Doları ($) cinsinden ±%10 bantlı ön yatırım hesabını <a href="https://sdmim.com/maliyet.html?seviye=zisofa&amp;kaynak=zisofa-maliyet-makale" target="_blank" rel="noopener"><strong>SDMIM &amp; ZISOFA Ön Maliyet Hesaplayıcısı</strong></a> üzerinden derhal görebilirsiniz.</p>
'@
        }
        en   = @{
            title = 'Rammed Earth & Adobe Villa Cost in Türkiye: A Realistic Comparison with Reinforced Concrete'
            desc  = 'An engineering-based cost comparison between monolithic rammed earth / timber-framed adobe villas and conventional reinforced concrete in Türkiye, covering wall thickness, foundations, and lifecycle economics.'
            read  = '4 min'
            faq   = @(
                @{ q = 'Is a rammed earth or adobe villa more expensive than reinforced concrete in Türkiye?'; a = 'The exterior monolithic earth wall assembly requires roughly 2.5x the specialized labor and formwork precision of conventional concrete frame plus brick infill. However, when synthetic cladding, HVAC sizing, and 30–50 year maintenance and energy savings are factored in, total lifecycle economics become highly competitive.' },
                @{ q = 'How does earthen wall thickness affect net-to-gross budgeting?'; a = 'Monolithic earth walls of 45–60 cm thickness add approximately +15% to net usable floor area when calculating gross footprint, foundation slab, and timber hipped roof area.' }
            )
            body  = @'
        <p>When discerning landowners consider natural architecture, their first practical question is almost always financial: <em>"How does the construction cost of a monolithic rammed earth or timber-framed adobe villa compare to a reinforced concrete house in Türkiye?"</em> Answering honestly requires examining actual structural line items rather than marketing clichés.</p>

        <h3>1. Shell &amp; Wall Tectonics Comparison</h3>
        <p>A standard concrete frame with brick infill and synthetic external thermal insulation appears fast and predictable upfront. By contrast, monolithic rammed earth and stabilized adobe demand soil testing, moisture calibration, heavy formwork, and skilled craft supervision.</p>
        <table style="width:100%; border-collapse:collapse; margin:20px 0; font-size:0.95rem;">
          <thead>
            <tr style="border-bottom:2px solid #212E21; text-align:left;">
              <th style="padding:10px 8px;">Comparison Parameter</th>
              <th style="padding:10px 8px;">Reinforced Concrete Villa</th>
              <th style="padding:10px 8px;">Monolithic Earth / Adobe Villa</th>
            </tr>
          </thead>
          <tbody>
            <tr style="border-bottom:1px solid #dfd8ca;">
              <td style="padding:10px 8px;"><strong>Net-to-Gross Wall Allowance</strong></td>
              <td style="padding:10px 8px;">20–25 cm walls (+8–10% gross)</td>
              <td style="padding:10px 8px;">45–60 cm thermal-mass walls (+15% gross)</td>
            </tr>
            <tr style="border-bottom:1px solid #dfd8ca;">
              <td style="padding:10px 8px;"><strong>Exterior Wall Assembly</strong></td>
              <td style="padding:10px 8px;">Baseline RC frame + brick + EPS</td>
              <td style="padding:10px 8px;">~2.5x baseline wall craft &amp; formwork</td>
            </tr>
            <tr style="border-bottom:1px solid #dfd8ca;">
              <td style="padding:10px 8px;"><strong>Foundation &amp; Roof</strong></td>
              <td style="padding:10px 8px;">Raft foundation + flat/pitched roof</td>
              <td style="padding:10px 8px;">Raft + stone plinth + deep-eave timber hipped roof</td>
            </tr>
            <tr style="border-bottom:1px solid #dfd8ca;">
              <td style="padding:10px 8px;"><strong>Finishes &amp; Coatings</strong></td>
              <td style="padding:10px 8px;">Synthetic paint; repaint every 5–7 years</td>
              <td style="padding:10px 8px;">Exposed rammed strata or breathable lime plaster</td>
            </tr>
            <tr>
              <td style="padding:10px 8px;"><strong>Service Life &amp; HVAC Load</strong></td>
              <td style="padding:10px 8px;">50–60 yr economic span; high HVAC load</td>
              <td style="padding:10px 8px;">Multi-century durability; passive thermal damping</td>
            </tr>
          </tbody>
        </table>

        <h3>2. Single-Story vs. Two-Story Footprint Economics</h3>
        <p>In earthen architecture, story count directly governs foundation and roof budgets. A single-story 150 m&sup2; net residence carries a full ~172.5 m&sup2; raft foundation and wide-eave timber hipped roof. A two-story layout halves the foundation and roof footprint while introducing an intermediate timber/composite floor slab.</p>

        <h3>3. 30–50 Year Total Cost of Ownership</h3>
        <p>Over decades, conventional concrete villas accumulate facade insulation repairs, condensation remediation, and continuous summer/winter HVAC expenses. A properly detailed monolithic earth residence—protected by a stone plinth and deep roof eaves—requires minimal facade maintenance while stabilizing indoor comfort passively.</p>

        <p><strong>Interactive Budget Range:</strong> Explore a USD-denominated ±10% preliminary investment estimate tailored to your net area and story count via the <a href="https://sdmim.com/cost.html?seviye=zisofa&amp;kaynak=zisofa-cost-article" target="_blank" rel="noopener"><strong>SDMIM &amp; ZISOFA Preliminary Cost Estimator</strong></a>.</p>
'@
        }
        ar   = @{
            title = 'تكلفة فيلا التراب المدكوك والطوب اللبن في تركيا: مقارنة واقعية مع الخرسانة المسلحة'
            desc  = 'مقارنة هندسية واقعية بين تكلفة بناء فيلا من التراب المدكوك أو الطوب اللبن وبين الخرسانة المسلحة في تركيا، مع تحليل سماكة الجدران والأساسات واقتصاديات التشغيل طويلة الأمد.'
            read  = '4 دقائق'
            faq   = @(
                @{ q = 'هل بناء فيلا من التراب المدكوك أغلى من الخرسانة المسلحة في تركيا؟'; a = 'يتطلب بند الجدران الترابية المونوليثية نحو 2.5 ضعف دقة العمالة والشدّات مقارنة بالهيكل الخرساني التقليدي والطوب، لكن عند احتساب توفير العزل الاصطناعي وتقليص أحمال التكييف وصيانة الواجهات على مدى 30–50 عاماً تصبح التكلفة الإجمالية للملكية متوازنة ومجدية للغاية.' },
                @{ q = 'كيف تؤثر سماكة الجدران الترابية على حساب المساحة الإجمالية؟'; a = 'تتراوح سماكة الجدران الترابية بين 45 و60 سم لتحقيق الكتلة الحرارية، مما يضيف نحو 15% فوق المساحة الصافية عند احتساب الأساس والسقف الخشبي.' }
            )
            body  = @'
        <p>عندما يتجه مالك أرض مميزة نحو العمارة الفطرية، يكون السؤال العملي الأول دائماً: <em>"كم تبلغ تكلفة بناء فيلا من التراب المدكوك أو الطوب اللبن بهيكل خشبي مقارنة بالخرسانة المسلحة في تركيا؟"</em> الإجابة الدقيقة تتطلب النظر في البنود الهندسية الفعلية بعيداً عن الشعارات.</p>

        <h3>1. مقارنة الهيكل العظمي وتكوين الجدران</h3>
        <p>يبدو الهيكل الخرساني التقليدي مع الطوب والعزل الاصطناعي سريعاً في البداية، غير أن التراب المدكوك المونوليثي يتطلب اختبار تربة، وضبط رطوبة، وشدّات عالية الدقة، وإشرافاً حرفياً متخصصاً.</p>
        <table style="width:100%; border-collapse:collapse; margin:20px 0; font-size:0.95rem;">
          <thead>
            <tr style="border-bottom:2px solid #212E21; text-align:right;">
              <th style="padding:10px 8px;">بند المقارنة</th>
              <th style="padding:10px 8px;">فيلا خرسانية تقليدية</th>
              <th style="padding:10px 8px;">فيلا تراب مدكوك / طوب لبن</th>
            </tr>
          </thead>
          <tbody>
            <tr style="border-bottom:1px solid #dfd8ca;">
              <td style="padding:10px 8px;"><strong>نسبة الصافي إلى الإجمالي</strong></td>
              <td style="padding:10px 8px;">جدران 20–25 سم (+8–10%)</td>
              <td style="padding:10px 8px;">جدران 45–60 سم (+15%)</td>
            </tr>
            <tr style="border-bottom:1px solid #dfd8ca;">
              <td style="padding:10px 8px;"><strong>بند الجدران الخارجية</strong></td>
              <td style="padding:10px 8px;">هيكل خرساني + طوب + عزل</td>
              <td style="padding:10px 8px;">نحو 2.5 ضعف دقة العمالة والشدّات</td>
            </tr>
            <tr style="border-bottom:1px solid #dfd8ca;">
              <td style="padding:10px 8px;"><strong>الأساس والسقف</strong></td>
              <td style="padding:10px 8px;">لبشة خرسانية + سقف تقليدي</td>
              <td style="padding:10px 8px;">لبشة + قاعدة حجرية + سقف خشبي مائل بأفاريز عميقة</td>
            </tr>
            <tr>
              <td style="padding:10px 8px;"><strong>العمر الافتراضي والتكييف</strong></td>
              <td style="padding:10px 8px;">50–60 عاماً وأحمال تكييف عالية</td>
              <td style="padding:10px 8px;">عمر يمتد لقرون مع توازن حراري سلبي</td>
            </tr>
          </tbody>
        </table>

        <h3>2. أثر عدد الطوابق واقتصاديات التشغيل</h3>
        <p>في الفيلا ذات الطابق الواحد يمتد الأساس والسقف الخشبي على كامل المساحة الإجمالية، بينما يختصر الطابقان مساحة الأساس والسقف إلى النصف. وعلى مدى 30 إلى 50 عاماً، تنخفض مصاريف الصيانة والطاقة انخفاضاً ملموساً بفضل الكتلة الحرارية السلبية وعدم الحاجة لإعادة طلاء اصطناعي متكرر.</p>

        <p><strong>تقدير الميزانية المبدئية:</strong> يمكنك حساب النطاق التقديري (±10% بالدولار الأمريكي) مباشرة عبر <a href="https://sdmim.com/ar-cost.html?seviye=zisofa&amp;kaynak=zisofa-cost-ar" target="_blank" rel="noopener"><strong>حاسبة التكلفة المبدئية لـ SDMIM و ZISOFA</strong></a>.</p>
'@
        }
    },
    @{
        slug = 'pasif-iklimlendirme-isil-kutle-performansi'
        img  = 'https://www.zisofa.com/images/home/02-zisofa-hizmet.jpg'
        tr   = @{
            title = "Ege, Akdeniz ve Trakya İkliminde Monolitik Toprak Duvarların Isıl Kütle ve Pasif İklimlendirme Performansı"
            desc  = "45–60 cm sıkıştırılmış toprak ve kerpiç duvarlarda 10–12 saatlik ısıl faz kayması, yaz-kış iç mekân sıcaklık dengesi ve %45–55 bağıl nem kontrolünün mimarî fiziği."
            read  = '4 dk'
            faq   = @(
                @{ q = 'Monolitik toprak duvarlar Ege ve Akdeniz yaz sıcağında klimasız serinlik sağlar mı?'; a = '45–60 cm kalınlığındaki masif toprak duvarlar 10–12 saatlik ısıl faz kayması (thermal lag) üretir. Gündüz 38–40 °C dış sıcaklığın ısısı duvar kütlesinde soğurulur; doğru güneş kırıcı saçaklar ve gece çapraz havalandırması ile iç mekân sıcaklığı mekanik soğutma ihtiyacını asgarîye indirerek 24–26 °C bandında dengelenir.' },
                @{ q = 'Toprak duvarlar iç mekân nemini nasıl dengeler?'; a = 'Kil mineralleri higroskopik (nem tutucu-salıcı) tabiata sahiptir; iç mekândaki fazla rutubeti emip hava kuruduğunda geri vererek bağıl nemi insan sıhhati için ideal %45–55 aralığında sabitler.' }
            )
            body  = @'
        <p>Modern yapı fiziğinde en sık karıştırılan iki mefhum vardır: <strong>ısıl yalıtım (düşük iletkenlik)</strong> ile <strong>ısıl kütle (ısı depolama kapasitesi ve faz kayması)</strong>. Monolitik sıkıştırılmış toprak ve masif kerpiç duvarların Ege, Akdeniz ve Trakya iklimlerindeki üstünlüğü, tek başına ince bir köpük bariyere değil, yüksek yoğunluklu ısıl kütleye ve nefes alan higroskopik tabiata dayanır.</p>

        <h3>1. 10–12 Saatlik Faz Kayması (Thermal Lag) Fiziği</h3>
        <p>45 ila 60 cm kalınlığında, ~1.900–2.100 kg/m&sup3; yoğunluğundaki sıkıştırılmış toprak bir duvar, dış cepheye vuran öğle güneşinin ısısını anında içeri geçirmez. Isı dalgasının duvar kesitini kat etmesi yaklaşık <strong>10 ila 12 saat</strong> sürer ve bu seyir esnasında ısı genliği büyük ölçüde sönümlenir (decrement factor).</p>
        <ul>
          <li><strong>Ege ve Akdeniz Yaz Rejimi:</strong> Gündüz dış ortam 38–40 &deg;C seviyesine çıktığında iç yüzey serinliğini muhafaza eder. Gece dış hava serinlediğinde açılan karşılıklı menfezlerle (gece yıkaması / night purge) duvarın gün boyu tuttuğu ısı dışarı atılır ve ertesi güne serin bir kütleyle girilir.</li>
          <li><strong>Trakya ve İç Anadolu Kış Rejimi:</strong> Kış aylarında ise güney cepheden alınan düşük açılı güneş ışınımı ve iç ısı kaynakları toprak duvar kütlesinde depolanır; gece dışarısı don derecesine düştüğünde duvar bu ısıyı iç mekâna ağır ağır geri vererek ani soğumayı önler.</li>
        </ul>

        <h3>2. Higroskopik Nem Dengesi (%45–55 İdeal Bandı)</h3>
        <p>Sentetik boya ve buhar kesici membranlarla mühürlenmiş betonarme kutularda iç ortam nemi süratle dalgalanır; kışın kuruluk, yazın ise bunaltıcı nem ve küf baş gösterir. Kil esaslı toprak duvarlar ve tabiî kireç sıvalar ise su buharına açık (difüzyonlu) bir kabuktur. Ortam nemi yükseldiğinde fazla nemi bünyesine alır, hava kuruduğunda geri bırakır; böylece solunum sıhhati için en münasip <strong>%45–55 bağıl nem</strong> dengesini kendiliğinden muhafaza eder.</p>

        <h3>3. Pasif Performansı Tamamlayan Dört Mimarî Şart</h3>
        <p>Toprak duvarın tek başına mucize yaratması beklenmez; pasif iklimlendirme ancak bütüncül bir mimarî disiplinle kâmil hale gelir:</p>
        <ol>
          <li><strong>Doğru Güneş Yönelimi:</strong> Yaşama mekânlarının güneye, servis hacimlerinin kuzeye yerleştirilmesi.</li>
          <li><strong>Geniş Saçak ve Revak Nizamı:</strong> Yazın dik gelen güneşi kesip kışın yatay güneşi içeri alan hesaplı saçak çıkmaları.</li>
          <li><strong>Çapraz Havalandırma:</strong> Gece serinliğini iç mekândan süzerek geçiren pencere ve baca etkisi kurgusu.</li>
          <li><strong>Isı Köprüsüz Doğrama ve Çatı Yalıtımı:</strong> Çatı katmanında tabiî lifli yalıtım ve yüksek sızdırmazlıklı ahşap doğrama.</li>
        </ol>
'@
        }
        en   = @{
            title = 'Thermal Mass & Passive Climate Performance of Monolithic Rammed Earth Walls in Aegean, Mediterranean & Thrace Climates'
            desc  = 'Building physics of 45–60 cm rammed earth and adobe walls: 10–12 hour thermal phase lag, summer-winter indoor temperature stability, and passive 45–55% relative humidity regulation.'
            read  = '4 min'
            faq   = @(
                @{ q = 'How do monolithic rammed earth walls perform during Aegean and Mediterranean summers?'; a = 'A 45–60 cm rammed earth wall provides a 10–12 hour thermal lag. Peak afternoon heat is absorbed and attenuated within the wall mass; combined with deep roof overhangs and night-purge cross ventilation, indoor temperatures remain stable with drastically reduced HVAC demand.' },
                @{ q = 'How does earth regulate indoor relative humidity?'; a = 'Clay minerals are naturally hygroscopic, absorbing excess indoor moisture during humid peaks and releasing it when air dries, maintaining the healthy 45–55% relative humidity band passively.' }
            )
            body  = @'
        <p>Contemporary building physics often confuses <strong>thermal resistance (lightweight insulation)</strong> with <strong>thermal mass (heat storage capacity and phase shift)</strong>. The climatic resilience of monolithic rammed earth and solid adobe across Türkiye’s Aegean, Mediterranean, and Thrace regions stems from dense thermal inertia paired with vapor-permeable hygroscopic walls.</p>

        <h3>1. The 10–12 Hour Thermal Phase Lag</h3>
        <p>A 45–60 cm monolithic earth wall (~1,900–2,100 kg/m&sup3; density) delays external heat waves by roughly <strong>10 to 12 hours</strong> while strongly attenuating temperature swings.</p>
        <ul>
          <li><strong>Aegean &amp; Mediterranean Summers:</strong> During 38–40 &deg;C afternoon peaks, interior wall surfaces stay cool. Once outdoor air drops at night, cross-ventilation (night purge) flushes stored heat from the mass, resetting the building for the next day.</li>
          <li><strong>Thrace &amp; Continental Winters:</strong> Low-angle winter sunlight entering south-facing glazing is stored within the earthen envelope and radiated back gently after sunset, preventing sharp overnight temperature drops.</li>
        </ul>

        <h3>2. Passive Relative Humidity Control (45–55% Band)</h3>
        <p>Unlike sealed concrete envelopes coated in acrylic paints, earthen walls and lime plasters remain vapor-open. Clay particles buffer indoor moisture passively, keeping relative humidity near the optimal <strong>45–55%</strong> comfort zone and suppressing mold and respiratory dryness.</p>

        <h3>3. Four Architectural Rules That Unlock Passive Performance</h3>
        <ol>
          <li><strong>Solar Orientation:</strong> Aligning primary living zones south and service spaces north.</li>
          <li><strong>Calculated Deep Eaves &amp; Verandas:</strong> Blocking high summer sun while welcoming low winter sun.</li>
          <li><strong>Cross &amp; Stack Ventilation:</strong> Designing opposing openings for rapid night-time cooling.</li>
          <li><strong>Insulated Timber Roof &amp; Quality Joinery:</strong> Pairing earthen mass with breathable roof insulation and airtight solid timber windows.</li>
        </ol>
'@
        }
        ar   = @{
            title = 'الكتلة الحرارية وأداء التبريد السلبي لجدران التراب المدكوك في مناخ إيجة والمتوسط وتراقيا'
            desc  = 'فيزياء البناء لجدران التراب المدكوك بسماكة 45–60 سم: إزاحة حرارية لـ 10–12 ساعة، استقرار درجات الحرارة صيفاً وشتاءً، وتنظيم تلقائي للرطوبة عند 45–55%.'
            read  = '4 دقائق'
            faq   = @(
                @{ q = 'كيف تعمل جدران التراب المدكوك في حر الصيف؟'; a = 'توفّر الجدران الترابية بسماكة 45–60 سم إزاحة حرارية تتراوح بين 10 و12 ساعة، فتمتص حرارة الظهيرة وتخفّض ذروتها، ومع الأفاريز العميقة والتهوية الليلية المتقاطعة تحافظ على برودة الداخل وتقلّل الحاجة للتكييف الميكانيكي.' },
                @{ q = 'كيف تضبط الجدران الترابية الرطوبة الداخلية؟'; a = 'تمتلك معادن الطين خاصية استرطابية طبيعية تمتص الرطوبة الزائدة وتعيد إطلاقها عند الجفاف، فتثبّت الرطوبة النسبية في النطاق الصحي المثالي بين 45% و55%.' }
            )
            body  = @'
        <p>غالباً ما يُخلط في البناء المعاصر بين <strong>العزل الحراري الخفيف</strong> وبين <strong>الكتلة الحرارية</strong>. يكمن تفوّق جدران التراب المدكوك والطوب اللبن في مناخات إيجة والمتوسط وتراقيا في سعتها الحرارية العالية وقدرتها الطبيعية على التنفس وضبط الرطوبة.</p>

        <h3>1. الإزاحة الحرارية (10–12 ساعة)</h3>
        <p>تؤخّر الجدران الترابية المونوليثية بسماكة 45–60 سم انتقال موجة الحر الخارجية بنحو <strong>10 إلى 12 ساعة</strong> مع تخميد كبير لتقلّبات الحرارة. في صيف المتوسط وإيجة يبقى الداخل بارداً نهاراً وتُفرَّغ الحرارة ليلاً عبر التهوية المتقاطعة، أما في شتاء تراقيا فتخزّن الجدران دفء الشمس الشتوية وتطلقه ببطء ليلاً.</p>

        <h3>2. التنظيم الفطري للرطوبة (45–55%)</h3>
        <p>على عكس المباني الخرسانية المغلقة بالدهانات الاصطناعية، تبقى الجدران الترابية واللياسة الجيرية مفتوحة لانتشار البخار، فتحافظ تلقائياً على رطوبة نسبية صحية بين <strong>45% و55%</strong> وتمنع التكاثف والعفن.</p>

        <h3>3. أربع ركائز معمارية تكمّل الأداء السلبي</h3>
        <ol>
          <li>توجيه مساحات المعيشة نحو الجنوب والخدمات نحو الشمال.</li>
          <li>أفاريز وأروقة عميقة تحجب شمس الصيف وتسمح بدخول شمس الشتاء.</li>
          <li>تهوية متقاطعة ليلية مدروسة لتبريد الكتلة الحرارية.</li>
          <li>عزل طبيعي للسقف الخشبي ونوافذ خشبية مصمتة عالية الإحكام.</li>
        </ol>
'@
        }
    },
    @{
        slug = 'toprak-yapilarda-ruhsat-ve-statik-onay'
        img  = 'https://www.zisofa.com/images/home/03-zisofa-calisma.jpg'
        tr   = @{
            title = "Toprak ve Kerpiç Yapılarda İmar, Ruhsat ve Statik Proje Onay Merhaleleri"
            desc  = "Türkiye'de sıkıştırılmış toprak ve ahşap konstrüksiyonlu kerpiç villalar için imar durumu tahkiki, zemin etüdü, TBDY 2018 uyumlu statik taşıyıcı sistem seçimi ve ruhsat dosya hazırlığı rehberi."
            read  = '4 dk'
            faq   = @(
                @{ q = "Türkiye'de toprak veya kerpiç bir ev için resmî yapı ruhsatı alınabilir mi?"; a = 'Evet, parselin imar durumunun konut yapımına elverişli olması ve statik projenin yürürlükteki Türkiye Bina Deprem Yönetmeliği (TBDY 2018) ile ilgili belediye/il özel idaresi mevzuatına tam uyumlu hazırlanması şartıyla resmî yapı ruhsatı alınır.' },
                @{ q = 'Ruhsat merhalesinde hangi taşıyıcı sistem tercih edilir?'; a = 'Bölgenin deprem ivmesi, kat adedi ve ilgili idarenin değerlendirme usulüne göre; yığma/kerpiç esasları veya ahşap/hibrit taşıyıcı konstrüksiyon içinde stabilize toprak/kerpiç dolgu sistemleri statik mühendisi ile birlikte projelendirilir.' }
            )
            body  = @'
        <p>Toprak ve kerpiç mimarlığına ilgi duyan arsa sahiplerinin zihnindeki en mühim teknik ve hukukî sual ruhsat meselesidir: <em>"Türkiye'de monolitik toprak veya kerpiç bir villa için resmî yapı ruhsatı ve iskân (yapı kullanma izni) nasıl alınır?"</em> Her parselin imar statüsü ve her belediyenin/il özel idaresinin tatbikatı kendine mahsus olduğundan, ruhsat merhalelerini şeffaf ve kanunî zeminde adım adım bilmek zaruridir.</p>

        <h3>1. İmar Durumu ve Parsel Tahkiki</h3>
        <p>Tasarım kalemine sarılmadan evvel parselin güncel imar durumu (konut imarı, köy yerleşik alanı, tarım arazisi / bağ evi şartları, TAKS, KAKS, çekme mesafeleri ve azamî yükseklik) ilgili belediyeden veya il özel idaresinden resmen teyit edilir. İmar izni bulunmayan bir arazide malzeme ne olursa olsun ruhsatlı yapılaşma mümkün değildir.</p>

        <h3>2. Zemin Etüdü ve Toprak Analizi</h3>
        <p>Her ruhsatlı yapıda olduğu gibi jeoloji ve jeofizik mühendisleri tarafından <strong>geoteknik zemin etüdü raporu</strong> hazırlanır. Toprak yapılarda buna ilave olarak, yapı kabuğunda kullanılacak mahallî toprağın kil-silt-kum-çakıl granülometrisi ve basınç mukavemeti laboratuvar/saha testleriyle tahkik edilir.</p>

        <h3>3. TBDY 2018 Uyumlu Taşıyıcı Sistem ve Statik Proje</h3>
        <p>Türkiye'de statik projelerin temel kanunî dayanağı <strong>Türkiye Bina Deprem Yönetmeliği (TBDY 2018)</strong> ve ilgili TS standartlarıdır. Toprak mimarlığında statik onay iki rasyonel mühendislik yolundan biriyle kurgulanır:</p>
        <ul>
          <li><strong>Ahşap / Hibrit Taşıyıcı Konstrüksiyon + Kerpiç/Toprak Dolgu:</strong> Deprem yüklerinin mühendislik hesaplı ahşap veya hibrit taşıyıcı sistemle karşılandığı, toprak/kerpiç duvarların ise masif ısıl kütle ve dolgu kabuğu olarak çalıştığı model. Yüksek sismik bölgelerde ruhsat onay sürati en yüksek ve en öngörülebilir yoldur.</li>
          <li><strong>Mühendislik Hesaplı Taşıyıcı Toprak / Alker Sistemler:</strong> Düşük katlı ve uygun sismik zeminlerde, milletlerarası toprak yapı standartları (<strong>DIN 18940, NZS 4297–4299, ASTM E2392</strong>) ve akredite malzeme deney raporlarıyla desteklenen taşıyıcı sistem projeleri.</li>
        </ul>

        <h3>4. Ruhsat Dosyası, Yapı Denetim ve İskân</h3>
        <p>Mimarî, statik, mekanik (sıhhî tesisat &amp; enerji kimlik) ve elektrik projelerinin tamamı TMMOB kayıtlı müelliflerce hazırlanıp ilgili idareye sunulur; yapı denetim (veya fennî mesuliyet) nezaretinde şantiye tamamlandığında iskân alınır.</p>

        <p style="font-size:0.9rem; color:#555; border-left:3px solid #212E21; padding-left:14px;"><strong>Hukukî İhtirazî Kayıt:</strong> İmar, ruhsat ve statik onay şartları parselin bulunduğu belediye, il özel idaresi, sit/kıyı statüsü ve güncel mevzuata göre değişiklik gösterir. Kesin ruhsat elverişliliği her parsel için ayrı resmî imar tahkiki neticesinde belirlenir.</p>
'@
        }
        en   = @{
            title = 'Zoning, Building Permits & Structural Approval Stages for Rammed Earth and Adobe Structures in Türkiye'
            desc  = 'A practical legal and engineering roadmap for permitting rammed earth and adobe residences in Türkiye: zoning verification, geotechnical soil studies, TBDY 2018 structural compliance, and municipal approval.'
            read  = '4 min'
            faq   = @(
                @{ q = 'Can a rammed earth or adobe villa obtain a full legal building permit in Türkiye?'; a = 'Yes, provided the land parcel holds residential zoning eligibility and the structural engineering dossier complies fully with the Turkish Building Earthquake Code (TBDY 2018) and municipal regulations.' },
                @{ q = 'Which structural strategy is most predictable for seismic permitting?'; a = 'In high-seismic zones, an engineered timber or hybrid structural frame paired with monolithic earth or adobe infill walls offers the most straightforward TBDY 2018 approval path while preserving full earthen thermal mass.' }
            )
            body  = @'
        <p>For landowners planning an earthen residence in Türkiye, legal permitting and structural sign-off are just as vital as architectural beauty. Because zoning rules and municipal review practices vary by parcel, approaching permits transparently from day one prevents costly delays.</p>

        <h3>1. Official Zoning Verification</h3>
        <p>Before conceptual design begins, official zoning parameters (residential plot, rural settlement zone, setback lines, footprint ratio TAKS, floor area ratio KAKS, and height limits) must be verified directly with the municipality or provincial administration. No material choice bypasses zoning eligibility.</p>

        <h3>2. Geotechnical Study &amp; Soil Granulometry</h3>
        <p>A licensed geotechnical ground report is mandatory for all permitted structures. For earthen buildings, we supplement this with site-soil granulometry (clay, silt, sand, gravel balance) and compressive test samples to establish the exact wall mix recipe.</p>

        <h3>3. TBDY 2018 Structural Compliance</h3>
        <p>All structural dossiers in Türkiye are governed by the <strong>Turkish Building Earthquake Code (TBDY 2018)</strong>. Depending on seismic zone and story count, SDMIM and licensed structural engineers pursue one of two compliant paths:</p>
        <ul>
          <li><strong>Engineered Timber / Hybrid Frame + Earthen Infill:</strong> Lateral seismic forces are carried by a code-calculated structural frame while 45–60 cm earth/adobe walls deliver full passive thermal mass and acoustic calm. This is the clearest approval route in high-seismic areas.</li>
          <li><strong>Engineered Load-Bearing Earth / Alker Systems:</strong> Supported by accredited material testing and international earthen building standards (<strong>DIN 18940, NZS 4297–4299, ASTM E2392</strong>) where local conditions and regulations permit.</li>
        </ul>

        <h3>4. Full Permit Dossier &amp; Occupancy</h3>
        <p>Architectural, structural, mechanical, electrical, and energy-performance drawings are authored by Chamber-registered (TMMOB) professionals, reviewed by building inspection authorities, and signed off for final occupancy (iskan) upon completion.</p>

        <p style="font-size:0.9rem; color:#555; border-left:3px solid #212E21; padding-left:14px;"><strong>Regulatory Note:</strong> Permitting conditions depend on municipal jurisdiction, conservation/coastal overlays, and current legislation; final feasibility is confirmed only after parcel-specific official zoning verification.</p>
'@
        }
        ar   = @{
            title = 'التنظيم العمراني، التراخيص ومراحل الاعتماد الإنشائي للمباني الطينية في تركيا'
            desc  = 'دليل عملي لمراحل استخراج رخص البناء والاعتماد الإنشائي لفلل التراب المدكوك والطوب اللبن في تركيا وفق كود الزلازل التركي TBDY 2018 والمعايير الدولية.'
            read  = '4 دقائق'
            faq   = @(
                @{ q = 'هل يمكن استخراج رخصة بناء رسمية لفيلا من التراب المدكوك أو الطوب اللبن في تركيا؟'; a = 'نعم، بشرط أن تكون الأرض صالحة للبناء السكني تنظيمياً، وأن يُعَدّ الملف الإنشائي بما يتوافق بالكامل مع كود الزلازل التركي (TBDY 2018) ولوائح البلدية المختصة.' },
                @{ q = 'ما هو النظام الإنشائي الأوضح في المناطق الزلزالية؟'; a = 'اعتماد هيكل إنشائي خشبي أو هجين محسوب هندسياً لمقاومة الأحمال الزلزالية مع جدران حشوة سميكة من التراب المدكوك أو الطوب اللبن يجمع بين سلاسة الترخيص وكامل مزايا الكتلة الحرارية.' }
            )
            body  = @'
        <p>يمثّل مسار الترخيص والاعتماد الإنشائي أولوية قصوى لكل مالك أرض يرغب في بناء فيلا طينية نظامية في تركيا. ولتفادي أي مفاجآت، نلخّص المراحل القانونية والهندسية بشفافية تامة.</p>

        <h3>1. التحقق الرسمي من الوضع التنظيمي للأرض</h3>
        <p>قبل البدء بالتصميم، يُستخرج بيان الوضع التنظيمي الرسمي من البلدية أو الإدارة المحلية للتحقق من نسب البناء والارتدادات والارتفاع المسموح به.</p>

        <h3>2. دراسة التربة الجيوتقنية وتحليل تربة البناء</h3>
        <p>تُعَدّ دراسة جيوتقنية معتمدة للأساسات كما في أي مبنى مرخّص، وتُضاف إليها اختبارات تدرّج حبيبي ومقاومة ضغط لتربة الموقع لتحديد خلطة الجدران بدقة.</p>

        <h3>3. الامتثال لكود الزلازل التركي (TBDY 2018)</h3>
        <ul>
          <li><strong>هيكل خشبي أو هجين محسوب هندسياً + جدران تراب مدكوك/طوب لبن:</strong> يتحمّل الهيكل القوى الزلزالية بينما توفّر الجدران الترابية الكتلة الحرارية والهدوء الصوتي؛ وهو المسار الأكثر سلاسة في المناطق الزلزالية.</li>
          <li><strong>أنظمة طينية حاملة مدعومة باختبارات معتمدة:</strong> بالاستناد إلى المعايير الدولية للبناء الطيني (<strong>DIN 18940 و NZS 4297–4299 و ASTM E2392</strong>) حيثما تسمح اللوائح المحلية.</li>
        </ul>

        <p style="font-size:0.9rem; color:#555; border-right:3px solid #212E21; padding-right:14px;"><strong>ملاحظة تنظيمية:</strong> تختلف شروط الترخيص بحسب البلدية والوضع التنظيمي لكل قطعة أرض، ويُحسم القابلية النهائية بعد الفحص التنظيمي الرسمي للقطعة.</p>
'@
        }
    }
)

$langMeta = @{
    tr = @{
        htmlLang='tr'; dir=''; locale='tr_TR'; dirRel='blog'; urlBase='https://www.zisofa.com/blog/'; css='../css/style.css?v=20261208'; fav='../images/brand/favicon.ico'
        homeHref='../index.html'; blogHref='../blog.html'; homeLbl='Ana Sayfa'; blogLbl='Perspektif'; backLbl='&larr; Perspektif Yazıları'
        siteSuffix='ZISOFA Perspektif'; authorLbl='Müellif:'; readLbl='Tahmini Okuma:'; faqTitle='Sık Sorulan Teknik Sualler'
        authorBio='Yıldız Teknik Üniversitesi Mimarlık Tarihi ve Kuramı Doktora mezunu akademisyen ve mimar; sıkıştırılmış toprak (rammed earth), kerpiç, taş ve ahşap üzerine kurulu fıtrî mimarlık uygulamalarının yürütücüsü. İlgili çalışmalar: <a href="https://sdmim.com" target="_blank" rel="noopener">SDMIM Mimarlık</a> &middot; <a href="https://serkanduman.com" target="_blank" rel="noopener">serkanduman.com</a>.'
        readCta='Yazıyı Oku &rarr;'; eyebrow='Teknik &amp; Fizibilite · ZISOFA'
    }
    en = @{
        htmlLang='en'; dir=''; locale='en_US'; dirRel='en\blog'; urlBase='https://www.zisofa.com/en/blog/'; css='../../css/style.css?v=20261208'; fav='../../images/brand/favicon.ico'
        homeHref='../index.html'; blogHref='../blog.html'; homeLbl='Home'; blogLbl='Perspectives'; backLbl='&larr; Perspectives'
        siteSuffix='ZISOFA Perspectives'; authorLbl='Author:'; readLbl='Reading Time:'; faqTitle='Technical FAQ'
        authorBio='PhD in Architectural History and Theory (Yıldız Technical University); architect, scholar, and specialist in monolithic rammed earth, adobe, natural stone, and timber construction. Related platforms: <a href="https://sdmim.com/en.html" target="_blank" rel="noopener">SDMIM Architecture</a> &middot; <a href="https://serkanduman.com/en.html" target="_blank" rel="noopener">serkanduman.com</a>.'
        readCta='Read Article &rarr;'; eyebrow='Technical Guide · ZISOFA'
    }
    ar = @{
        htmlLang='ar'; dir=' dir="rtl"'; locale='ar_AR'; dirRel='ar\blog'; urlBase='https://www.zisofa.com/ar/blog/'; css='../../css/style.css?v=20261208'; fav='../../images/brand/favicon.ico'
        homeHref='../index.html'; blogHref='../blog.html'; homeLbl='الرئيسية'; blogLbl='مقالات ورؤى'; backLbl='&rarr; مقالات ورؤى'
        siteSuffix='مقالات ZISOFA'; authorLbl='المؤلف:'; readLbl='وقت القراءة:'; faqTitle='أسئلة تقنية شائعة'
        authorBio='دكتوراه في تاريخ ونظرية العمارة من جامعة يلدز التقنية؛ معماري وأكاديمي متخصص في عمارة التراب المدكوك والطوب اللبن والحجر والخشب المصمت. المنصات المرتبطة: <a href="https://sdmim.com/ar.html" target="_blank" rel="noopener">SDMIM للعمارة</a> &middot; <a href="https://serkanduman.com/ar.html" target="_blank" rel="noopener">serkanduman.com</a>.'
        readCta='اقرأ المقال &larr;'; eyebrow='دليل تقني · ZISOFA'
    }
}

$createdFiles = New-Object System.Collections.Generic.List[string]
$newUrls = New-Object System.Collections.Generic.List[string]

foreach ($art in $articles) {
    $slug = $art.slug
    foreach ($lang in @('tr','en','ar')) {
        $lm = $langMeta[$lang]
        $a  = $art[$lang]
        $url = "$($lm.urlBase)$slug.html"
        $newUrls.Add($url)

        $trUrl = "https://www.zisofa.com/blog/$slug.html"
        $enUrl = "https://www.zisofa.com/en/blog/$slug.html"
        $arUrl = "https://www.zisofa.com/ar/blog/$slug.html"

        # Header içindeki dil anahtarlarını bu makalenin slug'ına bağla
        $headerHtml = $shells[$lang].Header
        if ($lang -eq 'tr') {
            $langBar = "<div class=`"lang-switch`" aria-label=`"Language`"><a href=`"../blog/$slug.html`" class=`"lang-active`" aria-current=`"true`" hreflang=`"tr`">TR</a><a href=`"../en/blog/$slug.html`" hreflang=`"en`">EN</a><a href=`"../ar/blog/$slug.html`" hreflang=`"ar`">AR</a></div>"
        } elseif ($lang -eq 'en') {
            $langBar = "<div class=`"lang-switch`" aria-label=`"Language`"><a href=`"../../blog/$slug.html`" hreflang=`"tr`">TR</a><a href=`"../../en/blog/$slug.html`" class=`"lang-active`" aria-current=`"true`" hreflang=`"en`">EN</a><a href=`"../../ar/blog/$slug.html`" hreflang=`"ar`">AR</a></div>"
        } else {
            $langBar = "<div class=`"lang-switch`" aria-label=`"Language`"><a href=`"../../blog/$slug.html`" hreflang=`"tr`">TR</a><a href=`"../../en/blog/$slug.html`" hreflang=`"en`">EN</a><a href=`"../../ar/blog/$slug.html`" class=`"lang-active`" aria-current=`"true`" hreflang=`"ar`">AR</a></div>"
        }
        $headerHtml = [regex]::Replace($headerHtml, '(?s)<!-- ZISOFA-LANG-START -->.*?<!-- ZISOFA-LANG-END -->', "<!-- ZISOFA-LANG-START -->$langBar<!-- ZISOFA-LANG-END -->")

        # FAQ HTML + Schema
        $faqItemsHtml = ''
        $faqEntities = @()
        foreach ($fq in $a.faq) {
            $qEsc = [System.Net.WebUtility]::HtmlEncode($fq.q)
            $aEsc = [System.Net.WebUtility]::HtmlEncode($fq.a)
            $faqItemsHtml += "<div style=`"margin-bottom:16px;`"><h4 style=`"margin:0 0 6px; font-size:1.05rem;`">$qEsc</h4><p style=`"margin:0;`">$aEsc</p></div>`n"
            $faqEntities += [ordered]@{
                '@type'          = 'Question'
                'name'           = $fq.q
                'acceptedAnswer' = [ordered]@{ '@type' = 'Answer'; 'text' = $fq.a }
            }
        }

        $graphObj = [ordered]@{
            '@context' = 'https://schema.org'
            '@graph'   = @(
                [ordered]@{
                    '@type'        = 'Organization'
                    '@id'          = 'https://www.zisofa.com/#organization'
                    'name'         = 'ZISOFA'
                    'url'          = 'https://www.zisofa.com/'
                    'founder'      = [ordered]@{ '@id' = 'https://serkanduman.com/#person' }
                    'parentOrganization' = [ordered]@{ '@type' = 'ProfessionalService'; '@id' = 'https://sdmim.com/#organization'; 'name' = 'SDMIM Mimarlık'; 'url' = 'https://sdmim.com/' }
                },
                [ordered]@{
                    '@type'    = 'Person'
                    '@id'      = 'https://serkanduman.com/#person'
                    'name'     = 'Dr. Mimar Serkan Duman'
                    'url'      = 'https://serkanduman.com/'
                    'sameAs'   = @('https://serkanduman.com/', 'https://www.wikidata.org/wiki/Q142378059')
                },
                [ordered]@{
                    '@type'            = 'BlogPosting'
                    '@id'              = "$url#article"
                    'mainEntityOfPage' = [ordered]@{ '@type' = 'WebPage'; '@id' = $url }
                    'headline'         = $a.title
                    'description'      = $a.desc
                    'inLanguage'       = $lm.htmlLang
                    'datePublished'    = $today
                    'dateModified'     = $today
                    'author'           = [ordered]@{ '@id' = 'https://serkanduman.com/#person' }
                    'publisher'        = [ordered]@{ '@id' = 'https://www.zisofa.com/#organization' }
                    'image'            = $art.img
                },
                [ordered]@{
                    '@type'      = 'FAQPage'
                    '@id'        = "$url#faq"
                    'mainEntity' = $faqEntities
                },
                [ordered]@{
                    '@type'           = 'BreadcrumbList'
                    'itemListElement' = @(
                        [ordered]@{ '@type' = 'ListItem'; 'position' = 1; 'name' = $lm.homeLbl; 'item' = 'https://www.zisofa.com/' },
                        [ordered]@{ '@type' = 'ListItem'; 'position' = 2; 'name' = $lm.blogLbl; 'item' = $(if ($lang -eq 'tr') { 'https://www.zisofa.com/blog.html' } else { "https://www.zisofa.com/$lang/blog.html" }) },
                        [ordered]@{ '@type' = 'ListItem'; 'position' = 3; 'name' = $a.title; 'item' = $url }
                    )
                }
            )
        }
        $jsonLd = $graphObj | ConvertTo-Json -Depth 10 -Compress
        $null = $jsonLd | ConvertFrom-Json

        $titleEsc = [System.Net.WebUtility]::HtmlEncode($a.title)
        $descEsc  = [System.Net.WebUtility]::HtmlEncode($a.desc)

        $fullHtml = @"
<!DOCTYPE html>
<html lang="$($lm.htmlLang)"$($lm.dir)>
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>$titleEsc | $($lm.siteSuffix)</title>
  <meta name="description" content="$descEsc">
  <link rel="canonical" href="$url">
  <link rel="icon" type="image/x-icon" href="$($lm.fav)">
  <meta property="og:site_name" content="ZISOFA">
  <meta property="og:title" content="$titleEsc | $($lm.siteSuffix)">
  <meta property="og:description" content="$descEsc">
  <meta property="og:type" content="article">
  <meta property="og:url" content="$url">
  <meta property="og:image" content="$($art.img)">
  <meta property="og:locale" content="$($lm.locale)">
  <link rel="preconnect" href="https://fonts.googleapis.com">
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
  <link href="https://fonts.googleapis.com/css2?family=Alegreya+Sans:ital,wght@0,300;0,400;0,500;0,700;1,400&family=Libre+Baskerville:ital,wght@0,400;0,700;1,400&display=swap" rel="stylesheet">
  <link rel="stylesheet" href="$($lm.css)">
  <meta name="robots" content="index, follow, max-image-preview:large, max-snippet:-1, max-video-preview:-1">
  <meta name="author" content="Dr. Mimar Serkan Duman | ZISOFA &amp; SDMIM">
  <meta name="theme-color" content="#212E21">
  <link rel="alternate" hreflang="tr" href="$trUrl">
  <link rel="alternate" hreflang="en" href="$enUrl">
  <link rel="alternate" hreflang="ar" href="$arUrl">
  <link rel="alternate" hreflang="x-default" href="$trUrl">
  <script type="application/ld+json">$jsonLd</script>
  <script src="/js/sd-analytics.js" data-ga="G-7V6V3D7CHX"></script>
</head>
<body>
  $headerHtml

  <main>
    <section class="page-hero">
      <div class="container">
        <nav class="breadcrumb" aria-label="Breadcrumb"><a href="$($lm.homeHref)">$($lm.homeLbl)</a><span class="breadcrumb-sep">/</span><a href="$($lm.blogHref)">$($lm.blogLbl)</a><span class="breadcrumb-sep">/</span><span aria-current="page">$titleEsc</span></nav>
        <span class="section-eyebrow"><a href="$($lm.blogHref)">$($lm.backLbl)</a></span>
        <h1>$titleEsc</h1>
        <div class="article-meta"><span>$($lm.authorLbl) <strong>Dr. Mimar Serkan Duman</strong></span><span>&middot;</span><span>ZISOFA &amp; SDMIM</span><span>&middot;</span><span>$($lm.readLbl) $($a.read)</span></div>
      </div>
    </section>

    <section class="section">
      <div class="container prose">
$($a.body)

        <section style="margin-top:36px; padding:24px; background:#f4f1ea; border:1px solid #dfd8ca; border-radius:6px;">
          <h3 style="margin-top:0;">$($lm.faqTitle)</h3>
          $faqItemsHtml
        </section>

        <aside class="author-box" aria-label="Dr. Mimar Serkan Duman" style="margin-top:32px;">
          <div class="author-box-title">Dr. Mimar Serkan Duman &mdash; ZISOFA &amp; SDMIM Mimarlık</div>
          <p>$($lm.authorBio)</p>
        </aside>

        <div class="post-nav" style="margin-top:28px;">
          <a href="$($lm.blogHref)" class="btn btn-outline">$($lm.backLbl)</a>
        </div>
      </div>
    </section>
  </main>

  $($shells[$lang].Footer)
"@

        $outRel = "$($lm.dirRel)\$slug.html"
        $outFull = Join-Path $root $outRel
        [System.IO.File]::WriteAllText($outFull, $fullHtml, $utf8NoBom)
        $createdFiles.Add(($outRel -replace '\\', '/'))
    }
}

# Blog vitrin sayfalarına (TR/EN/AR) 3 yeni kartı idempotent ekle
foreach ($lang in @('tr','en','ar')) {
    $lm = $langMeta[$lang]
    $blogIndexRel = if ($lang -eq 'tr') { 'blog.html' } else { "$lang\blog.html" }
    $blogIndexFull = Join-Path $root $blogIndexRel
    $html = [System.IO.File]::ReadAllText($blogIndexFull, $utf8NoBom)

    $cards = "<!-- ZISOFA-GEO-CARDS-START -->`n"
    foreach ($art in $articles) {
        $a = $art[$lang]
        $href = "blog/$($art.slug).html"
        $tEsc = [System.Net.WebUtility]::HtmlEncode($a.title)
        $dEsc = [System.Net.WebUtility]::HtmlEncode($a.desc)
        $cards += @"
          <article class="card">
            <div class="card-body">
              <span class="section-eyebrow">$($lm.eyebrow)</span>
              <h3><a href="$href">$tEsc</a></h3>
              <p>$dEsc</p>
              <a href="$href" class="card-link">$($lm.readCta)</a>
            </div>
          </article>
"@
    }
    $cards += "<!-- ZISOFA-GEO-CARDS-END -->"

    if ($html -match '(?s)<!-- ZISOFA-GEO-CARDS-START -->.*?<!-- ZISOFA-GEO-CARDS-END -->') {
        $newHtml = [regex]::Replace($html, '(?s)<!-- ZISOFA-GEO-CARDS-START -->.*?<!-- ZISOFA-GEO-CARDS-END -->', [System.Text.RegularExpressions.MatchEvaluator]{ param($m) $cards })
    } else {
        $newHtml = [regex]::Replace($html, '(<div class="container grid-2">)', [System.Text.RegularExpressions.MatchEvaluator]{ param($m) "$($m.Groups[1].Value)`n$cards" }, 1)
    }
    [System.IO.File]::WriteAllText($blogIndexFull, $newHtml, $utf8NoBom)
    $createdFiles.Add(($blogIndexRel -replace '\\', '/'))
}

# sitemap.xml güncelle (idempotent)
$smPath = Join-Path $root 'sitemap.xml'
$sm = [System.IO.File]::ReadAllText($smPath, $utf8NoBom)
$addedSm = 0
foreach ($u in $newUrls) {
    if ($sm -notmatch [regex]::Escape("<loc>$u</loc>")) {
        $entry = "  <url>`n    <loc>$u</loc>`n    <lastmod>$today</lastmod>`n    <changefreq>monthly</changefreq>`n    <priority>0.8</priority>`n  </url>`n"
        $sm = $sm -replace '</urlset>', "$entry</urlset>"
        $addedSm++
    }
}
[System.IO.File]::WriteAllText($smPath, $sm, $utf8NoBom)

Write-Output "ZISOFA GEO MAKALELERI TAMAMLANDI: Uretilen/guncellenen = $($createdFiles.Count) dosya, sitemap eklenen URL = $addedSm"
