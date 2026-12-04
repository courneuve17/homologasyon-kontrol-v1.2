// Bu dosya otomatik uretildi (form_template.json icerigi). Elle degistirmeyin.
const String formTemplateJson = r'''{
  "meta": {
    "formCode": "FR978",
    "title": "ARAC HOMOLOGASYON UYGUNLUK KONTROL FORMU",
    "revision": "Rev_06",
    "sourceFile": "FR978_Arac_Homologasyon_Uygunluk_Kontrol_Formu_Rev_06.xls",
    "intro": "Homologasyon kontrollerinde; yonetmeliklerin son hali ve mevcut arac tip onay dosyalari referans alinacaktir. Asgari direktiflerde ve/veya yonetmeliklerde belirtilen fiziksel testleri ve karsilik gelen sikliga gore hazirlanan COP planlarina gore kontroller yapilacaktir.",
    "resultOptions": [
      {
        "value": "uygun",
        "label": "Uygun"
      },
      {
        "value": "uygun_degil",
        "label": "Uygun Degil"
      },
      {
        "value": "uygulanmaz",
        "label": "Uygulanmaz"
      }
    ],
    "controlTypes": {
      "GK": "Gorsel Kontrol",
      "BK": "Boyutsal Kontrol",
      "EK": "Elle Kontrol"
    },
    "rules": {
      "explanationRequiredWhen": [
        "uygun_degil"
      ]
    }
  },
  "headerFields": [
    {
      "key": "project_name",
      "label": "Musteri / Proje Adi",
      "type": "text",
      "required": true
    },
    {
      "key": "vehicle_brand_type",
      "label": "Arac Markasi ve Tipi",
      "type": "text",
      "required": true
    },
    {
      "key": "chassis_no",
      "label": "Arac Sasi Numarasi",
      "type": "vin",
      "required": true,
      "hint": "9. hane kontrol basamagini dogrulayiniz."
    },
    {
      "key": "tire_brand",
      "label": "Lastik Markasi",
      "type": "text",
      "required": false
    },
    {
      "key": "tire_sizes",
      "label": "Lastik Ebatlari",
      "type": "text",
      "required": false
    },
    {
      "key": "vehicle_color",
      "label": "Arac / Sase Rengi",
      "type": "text",
      "required": false
    },
    {
      "key": "rim_sizes",
      "label": "Jant Ebatlari",
      "type": "text",
      "required": false
    },
    {
      "key": "body_color",
      "label": "Ust Yapi Rengi",
      "type": "text",
      "required": false
    },
    {
      "key": "electrical_system",
      "label": "Elektrik Sistemi",
      "type": "text",
      "required": false
    }
  ],
  "signatures": [
    {
      "key": "inspector",
      "label": "Kontrol Eden"
    },
    {
      "key": "approver",
      "label": "Onaylayan"
    }
  ],
  "signatureFields": [
    {
      "key": "full_name",
      "label": "Adi Soyadi"
    },
    {
      "key": "registry_no",
      "label": "Sicil No"
    },
    {
      "key": "signature",
      "label": "Imza"
    }
  ],
  "sections": [
    {
      "id": "1",
      "title": "KUTLE VE BOYUTLAR (AB 2021/535 Annex XIII)*",
      "defaultType": null,
      "note": "*AB/2021/535 Annex III yonetmeligi Ilave 1'de en dis boyutlarin belirlenmesinde dikkate alinmasi zorunlu cihaz ve donanim listesi ayrica verilmisti. Ilgli tablolarda belirtilen kisitlamalara tabi olmak kosuluyla,TabloI, II ve III'te belirtilen cihaz ve donanimin boyutlarin belirlenmesinde dikkate alinmasi zorunulu degildir.",
      "items": [
        {
          "id": "1.1",
          "text": "Azami Genislik Maksimum 2550 mm'den az mi?",
          "type": "BK",
          "hint": null,
          "measurements": []
        },
        {
          "id": "1.2",
          "text": "Yukseklik 4 Metreden az mi?",
          "type": "BK",
          "hint": null,
          "measurements": []
        },
        {
          "id": "1.3",
          "text": "Azami Uzunluk- Motorlu Araclar 12.00 m, Yari Romorklu Araclarda 16.50 m. den az mi? Dingiller arasi mesafe?",
          "type": "BK",
          "hint": null,
          "measurements": [
            {
              "key": "total_length",
              "label": "Aracin toplam uzunlugu",
              "unit": "mm",
              "type": "number"
            },
            {
              "key": "kp_1",
              "label": "KP - 1",
              "unit": "mm",
              "type": "number"
            },
            {
              "key": "d_1_2",
              "label": "1 - 2",
              "unit": "mm",
              "type": "number"
            },
            {
              "key": "d_2_3",
              "label": "2 - 3",
              "unit": "mm",
              "type": "number"
            },
            {
              "key": "d_3_at",
              "label": "3 - AT",
              "unit": "mm",
              "type": "number"
            }
          ]
        },
        {
          "id": "1.4",
          "text": "King pin merkez ekseni ile romork on uc noktasi arasindaki nokta ile arasindaki mesafe 2040 mm'den az mi?",
          "type": "BK",
          "hint": null,
          "measurements": []
        },
        {
          "id": "1.6",
          "text": "Araclarin yurur vaziyetteki kutlesini ,one ve arka dingillere binen agirligin kantar fislerinde gosterilmesi gerekmektedir.",
          "type": "BK",
          "hint": "Kantar fisi ekleyiniz.",
          "measurements": [
            {
              "key": "running_mass",
              "label": "Yurur haldeki kutle",
              "unit": "kg",
              "type": "number"
            },
            {
              "key": "kingpin_load",
              "label": "King pimi",
              "unit": "kg",
              "type": "number"
            },
            {
              "key": "front_axle",
              "label": "On dingil",
              "unit": "kg",
              "type": "number"
            },
            {
              "key": "rear_axle",
              "label": "Arka dingil",
              "unit": "kg",
              "type": "number"
            }
          ]
        },
        {
          "id": "1.7",
          "text": "Araclarin yurur vaziyetteki kutlesi uygunluk belgesinde belirtilen tescile esas musaade edilen azami yuklu kutleyi geciyor mu? Geciyorsa teknik acidan musaade edilen azami yuklu kutlenin altinda mi? Arac tescile esas musaade edilen azami yuklu kutleyi geciyorsa ozel amacli (SG) olarak kodlandirilir",
          "type": "BK",
          "hint": null,
          "measurements": [
            {
              "key": "running_mass",
              "label": "Yurur vaziyetteki kutle",
              "unit": "kg",
              "type": "number"
            },
            {
              "key": "registered_max_laden",
              "label": "Tescile esas dolasimda musaade edilen azami yuklu kutle",
              "unit": "kg",
              "type": "number"
            },
            {
              "key": "technical_max_laden",
              "label": "Teknik acidan musaade edilen azami yuklu kutle",
              "unit": "kg",
              "type": "number"
            }
          ]
        }
      ]
    },
    {
      "id": "2",
      "title": "FREN (ECE R13)",
      "defaultType": null,
      "note": null,
      "items": [
        {
          "id": "2.1",
          "text": "Parametre Ayarlari Yapilmis mi? Etiketi monte edilmis mi? Fren etiketindeki degerler fren hesaplamasi ile uyusuyor mu?",
          "type": "GK",
          "hint": null,
          "measurements": []
        },
        {
          "id": "2.2",
          "text": "Fren sisteminde kullanilan ekipmanlar, aks vb. aracin tip onayi ile uyusuyor mu?",
          "type": "GK",
          "hint": null,
          "measurements": []
        },
        {
          "id": "2.3",
          "text": "Aracta Knorr TEBS,TEBS-G2,TEBS-G2.2 veya iTEBSx,Wabco EBS-D veya EBS-E;, Haldex EB+ 4.0 EBS sistemlerinden biri yer aliyor mu?",
          "type": "GK",
          "hint": null,
          "measurements": []
        }
      ]
    },
    {
      "id": "3",
      "title": "LASTIK (ECE R142)",
      "defaultType": null,
      "note": null,
      "items": [
        {
          "id": "3.1",
          "text": "Tip onaylarinda belirtilen lastik ebatlarina uygun olarak lastikler takilmis mi?",
          "type": "GK",
          "hint": null,
          "measurements": []
        },
        {
          "id": "3.2",
          "text": "Lastik hiz indeksi tip onayinda belirtildigi gibi mi? (Daha yuksekte olabilir.)",
          "type": "GK",
          "hint": "Asagidaki tablodan isaretleyiniz. (Excel'de referans tablo/gorsel var)",
          "measurements": []
        },
        {
          "id": "3.3",
          "text": "Ayni dingil uzerindeki lastikler ayni tipte olmali.",
          "type": "GK",
          "hint": null,
          "measurements": []
        },
        {
          "id": "3.4",
          "text": "Suspansiyon en yuksek ve en dusuk seviyedeyken tekerlegin saga sola hareketinde lastik herhangi bir noktaya temas etmemelidir.",
          "type": "GK",
          "hint": null,
          "measurements": []
        },
        {
          "id": "3.5",
          "text": "Lastik yuk sembolu,lastik basina dusen yuku karsilamalidir. (Yuk indeksi tip onayinda belirtilen degerler gibi mi? Daha yuksekte olabilir)",
          "type": "BK",
          "hint": "Asagidaki tablodan isaretleyiniz. (Excel'de referans tablo/gorsel var)",
          "measurements": []
        }
      ]
    },
    {
      "id": "4",
      "title": "ARKA TAMPON (ECE R58)",
      "defaultType": null,
      "note": null,
      "items": [
        {
          "id": "4.1",
          "text": "Arka tampon genisligi tekerleklerin en disindaki noktalarindan yere yakin kisimlarin siskingi goz ardi edilerek olculdugunde her iki taraftanda maksimum 100 mm iceride olmali. Arka tampon genisligi hicbir durumda aracin arka dingil genisligini asamaz.",
          "type": "EK",
          "hint": null,
          "measurements": []
        },
        {
          "id": "4.2",
          "text": "Arac yuklu degilken donanimin alt ucunun yerden yuksekligi (H mesafesi = Maksimum 450 mm) asagidaki tabloya uygun olmali.",
          "type": "BK",
          "hint": null,
          "measurements": []
        },
        {
          "id": "4.3",
          "text": "Arka koruma test kuvveti uygulandiginda dahi aracin en arkasindan mesafe (L mesafesi = Maksimum 200 mm) arac kategorisine gore asagidaki tabloya uygun olmali. Yerden 2 metre yuksekte olan kisimlar goz onune alinmamalidir.",
          "type": "BK",
          "hint": null,
          "measurements": []
        },
        {
          "id": "4.4",
          "text": "Arka tampon yuksekligi azami yuklu agirligi 8 tonu asan N2 kategori araclar ile N3,O3 ve O4 kategori araclarda minumum 120 mm , N1,O2,O2 ve azami yuklu agirligi 8 yonu asmayan N2 kategori araclarda 100 mm olmalidir ve keskin kose olmamalidir.Koseler en az 2,5 mm radius ile yuvarlatilmis olmalidir.",
          "type": null,
          "hint": null,
          "measurements": []
        },
        {
          "id": "4.5",
          "text": "Arka Koruma kaldirilabilir olabilir. Bu durumda istem disi konum degisimi engellenmelidir.",
          "type": null,
          "hint": null,
          "measurements": []
        },
        {
          "id": "4.6",
          "text": "Ayarlanabilir arka yapi takilmasi durumunda dogru pozisyonu belirtilen etiket ornegi yapistirilmalidir. Minimum etiket boyutu 60 x 120 mm olmalidir.",
          "type": "BK",
          "hint": null,
          "measurements": []
        },
        {
          "id": "4.8",
          "text": "Arka korumanin uretiminde kullanilan malzemeler,civatalar,tutucular vs tip onayi ile ortusmeli.",
          "type": null,
          "hint": null,
          "measurements": []
        }
      ]
    },
    {
      "id": "5",
      "title": "AYDINLATMA (ECE R48)",
      "defaultType": null,
      "note": null,
      "items": [
        {
          "id": "5.1",
          "text": "Araca monte edilen tum ekipmanlar tip onayindaki liste ile uyusuyor mu?",
          "type": null,
          "hint": "Bkz. Aydinlatma listesi (Excel'de referans tablo/gorsel var)",
          "measurements": []
        },
        {
          "id": "5.2",
          "text": "Aracin arkasinda 2 adet stop lambasi ve 2 adet reflektor bulunmalidir.",
          "type": "BK",
          "hint": null,
          "measurements": []
        },
        {
          "id": "5.3",
          "text": "Stop lambalari ve reflektorler, zeminden en az 350 mm, en fazla 1500 mm yukseklikte olmalidir.",
          "type": "BK",
          "hint": null,
          "measurements": []
        },
        {
          "id": "5.4",
          "text": "Stop lambalarinin ve reflektorlerin gorunen yuzeylerinin dis kenari, aracin en uc dis kenarina en fazla 400 mm uzaklikta olmalidir.",
          "type": "BK",
          "hint": null,
          "measurements": []
        },
        {
          "id": "5.5",
          "text": "Arka stop lambalarinin birbirinden uzakligi 600 mm'den daha az olmamalidir.",
          "type": "BK",
          "hint": null,
          "measurements": []
        },
        {
          "id": "5.6",
          "text": "Arka sis lambalari, aracta 1 veya 2 adet bulunabilir. Zeminden yuksekligi en az 250 mm, en fazla 1000 mm olmalidir. Ayrica, genislik acisindan fren lambalarindan en az 100 mm daha uzak bir mesafeye yerlestirilmelidir.",
          "type": "BK",
          "hint": null,
          "measurements": []
        },
        {
          "id": "5.7",
          "text": "Aracin arkasinda 2 adet ucgen geri yansitici bulunmalidir. Yerden yuksekligi en az 250 mm, en fazla 900 mm olmalidir. Genislik acisindan ise, aracin en dis kenarindan en fazla 400 mm iceride konumlandirilmalidir.",
          "type": "BK",
          "hint": null,
          "measurements": []
        },
        {
          "id": "5.8",
          "text": "Aracin arkasinda 2 adet geri vites lambasi zorunludur. Opsiyonel olarak 2 adet ek lamba arkada veya yanlarda bulunabilir. Yerden yuksekligi en az 250 mm, en fazla 1200 mm olmalidir. Genislik acisindan, aracin en dis kenarindan en fazla 400 mm iceride konumlandirilmalidir.",
          "type": "BK",
          "hint": null,
          "measurements": []
        },
        {
          "id": "5.9",
          "text": "Aracta 2 adet yon belirtme (sinyal) lambasi bulunmalidir. Yerden yuksekligi en az 350 mm, en fazla 1500 mm olmalidir. Genislik acisindan, aracin en dis kenarindan en fazla 400 mm iceride konumlandirilmalidir.",
          "type": "BK",
          "hint": null,
          "measurements": []
        },
        {
          "id": "5.10",
          "text": "Aracta 2 adet fren lambasi bulunmalidir. Yerden yuksekligi en az 350 mm, en fazla 1500 mm olmalidir. Genislik acisindan, aracin en dis kenarindan en fazla 400 mm iceride konumlandirilmalidir.",
          "type": "BK",
          "hint": null,
          "measurements": []
        },
        {
          "id": "5.11",
          "text": "Arka plaka lambasi, plakanin konumuna gore optimum aydinlatma saglayacak sekilde yerlestirilmelidir. Yerden yuksekligi en az 350 mm, en fazla 1550 mm olmalidir. Genislik acisindan ise, plakayi tam olarak aydinlatacak sekilde konumlandirilmalidir.",
          "type": "BK",
          "hint": null,
          "measurements": []
        },
        {
          "id": "5.12",
          "text": "Aracta, mumkun oldugunca yuksek konumda olacak sekilde onde 2 adet beyaz, arkada 2 adet kirmizi uc hat isaret lambasi bulunmali ve bunlar aracin arka dis noktasina yerlestirilmelidir.",
          "type": "BK",
          "hint": null,
          "measurements": []
        },
        {
          "id": "5.13",
          "text": "Ucgen olmayan yan geri yansiticilar, aracin boyuna olan duzleminde gereklilikleri saglayacak sekilde yerlestirilmelidir. Yerden yuksekligi en az 250 mm, en fazla 900 mm olmalidir. Arac arkasindan itibaren 1 metre mesafeden baslayarak 3 metre araliklarla yerlestirilmelidir, ancak ust yapi nedeniyle bu mesafe 4 metreye kadar artirilabilir.",
          "type": "BK",
          "hint": null,
          "measurements": []
        },
        {
          "id": "5.14",
          "text": "Yan pozisyon lambasi, aracin boyuna olan duzleminde gereklilikleri saglayacak sekilde yerlestirilmelidir. Yerden yuksekligi en az 250 mm, en fazla 1500 mm olmalidir. Eger aracin ust yapisi buna engel oluyorsa, yukseklik 2100 mm'ye kadar artirilabilir. Lambalar, aracin arkasindan 1 metre mesafede baslayarak 3 metre araliklarla yerlestirilmelidir. Ancak, ust yapi nedeniyle bu mesafe 4 metreye kadar artirilabilir.",
          "type": "BK",
          "hint": null,
          "measurements": []
        },
        {
          "id": "5.15",
          "text": "Yan pozisyon lambasi sinyal ozellikli mi?",
          "type": "GK",
          "hint": null,
          "measurements": []
        },
        {
          "id": "5.16",
          "text": "On konum lambasi, aracta 2 adet olmalidir. Yerden yuksekligi en az 350 mm, en fazla 1500 mm olmalidir. Genislik acisindan, aracin dis kenari ile lamba arasindaki mesafe 150 mm'yi gecmemelidir.",
          "type": "BK",
          "hint": null,
          "measurements": []
        },
        {
          "id": "5.17",
          "text": "Kullanilan aydinlatma cihazlari, R10 Eelektromanyetik uyumluluga sahip olmalidir.",
          "type": "GK",
          "hint": null,
          "measurements": []
        }
      ]
    },
    {
      "id": "6",
      "title": "TEHLIKELI MADDE TASINMASI (ECE R105)",
      "defaultType": "EK",
      "note": null,
      "items": [
        {
          "id": "6.1",
          "text": "Kablo tesisatlarinda kesilme riski var mi? ADR'ye gore metal aksamlarin icerisinde gecen elektrik kablolarinin surtunme ile meydana gelecek hasara karsi izolasyonu yapilmis mi?",
          "type": "GK",
          "hint": null,
          "measurements": []
        },
        {
          "id": "6.2",
          "text": "Elektrik ve fren tesisati kablolari ADR'ye uygun mu? (ADR'li araclarda 2x7 ve 1x15 yerine 1x15 pin soket olmali )",
          "type": "GK",
          "hint": null,
          "measurements": []
        },
        {
          "id": "6.3",
          "text": "Aracta yangn tupu var mi?",
          "type": "GK",
          "hint": null,
          "measurements": []
        },
        {
          "id": "6.4",
          "text": "Tehlikeli madde tasiyacak olan kamyonlarda sasi numarasi bazli ECE R-105 belgesi mevcut mu?",
          "type": "GK",
          "hint": null,
          "measurements": []
        },
        {
          "id": "6.5",
          "text": "Perdeli urun grubunda kullanilacak ortunun/brandanin yanma hizi, ISO 3795'e gore 100 mm/dakikayi gecmemesi gerekir. Branda sertifalari kontrol edildi mi?",
          "type": "GK",
          "hint": null,
          "measurements": []
        },
        {
          "id": "6.6",
          "text": "Tum tanker urunlerinde zorunlu olmak ile birlikte ADR opsiyonu olan Perdeli ve konteyner urun gruplarinda UN kodlarinin takilacagi turuncu levhalar onde ve arkada arac uzerinde monte edilmis mi?",
          "type": "GK",
          "hint": null,
          "measurements": []
        }
      ]
    },
    {
      "id": "7",
      "title": "YANAL KORUMA (ECE R73)",
      "defaultType": null,
      "note": null,
      "items": [
        {
          "id": "7.1",
          "text": "Yanal koruma tertibati, aracin toplam genisligini artirmamalidir. Ayrica, tertibatin dis yuzeyi ile aracin en dis duzlemi arasindaki mesafe 150 mm'yi gecmemelidir.",
          "type": "BK",
          "hint": null,
          "measurements": []
        },
        {
          "id": "7.2",
          "text": "Yan korumanin en arka kisminin, en az 250 mm boyunca, yanal koruma tertibatinin dis yuzeyi ile arka lastiklerin en dis yuzeyi arasindaki mesafe, lastiklerin zemine yakin kisimlarindaki siskinlikler haric olmak uzere maksimum 30 mm olmalidir.",
          "type": "BK",
          "hint": null,
          "measurements": []
        },
        {
          "id": "7.3",
          "text": "Civata ve percinlerin sisirilmis baslari, 10 mm'yi gecmeyen bir mesafeye kadar yuzeyin ilerisine veya disina cikabilir. Ayrica, diger parcalarin puruzsuz ve benzer sekilde kavislendirilmesi gerekmektedir. Bununla birlikte, butun dis kenar ve koseler en az 2,5 mm yaricapla kavislendirilmelidir. Bu sekilde, ayni uzunluga kadar disari cikabilirler.",
          "type": "BK",
          "hint": null,
          "measurements": []
        },
        {
          "id": "7.4",
          "text": "O4 kategorisi araclarda, yan korumanin destek ayagi ile arasindaki mesafe 250 mm'yi, king pin ile arasindaki mesafe ise 2700 mm'yi gecmemelidir.",
          "type": "BK",
          "hint": null,
          "measurements": []
        },
        {
          "id": "7.5",
          "text": "Iki ray arasindaki mesafe maksimum 300 mm olmalidir.",
          "type": "BK",
          "hint": null,
          "measurements": []
        },
        {
          "id": "7.6",
          "text": "Yan koruyucunun alt kenarinin yerden yuksekligi maksimum 550 mm olmalidir.",
          "type": "BK",
          "hint": null,
          "measurements": []
        },
        {
          "id": "7.7",
          "text": "Yan koruma tertibatinin on kenari 25 mm'den daha fazla acik kaldigi durumda, tertibatin butun yuksekligi boyunca uzanan surekli dikey bir parca olmalidir.Bu parca yan koruma yerine gecebilir ve gerekli sartlari saglamalidir.(dolap vs)",
          "type": "BK",
          "hint": null,
          "measurements": []
        },
        {
          "id": "7.8",
          "text": "Traversin kesit yuksekligi maksimum 100 mm olmalidir.",
          "type": "BK",
          "hint": null,
          "measurements": []
        },
        {
          "id": "7.9",
          "text": "Yanal korumalar arasinda boyuna 300 mm'den, enine 25 mm'den fazla bosluk bulunmamalidir.",
          "type": "BK",
          "hint": null,
          "measurements": []
        },
        {
          "id": "7.10",
          "text": "Yan koruyucunun arka kenarinin, arkanin hemen onundeki lastigin en uc kismina enine teget olacak sekildeki mesafesi maksimum 300 mm olmalidir.",
          "type": "BK",
          "hint": null,
          "measurements": []
        },
        {
          "id": "7.11",
          "text": "Aracta iki yonlendirilen dingil varsa ve bu dingiller arasindaki mesafe 2100 mm'yi gecmiyorsa bu iki dingil arasina yan koruma tertibati gereklli degildir.",
          "type": "BK",
          "hint": null,
          "measurements": []
        },
        {
          "id": "7.12",
          "text": "Asagidaki durumlar haric, koruyucunun ust kenari lastikteki yere yakin siskinligi dikkate almadan, lastiklerin dis yuzeyine teget dusey duzleme teget olan veya duzlem tarafindan kesilen arac yapisindan 350 mm'den daha az olmamalidir.",
          "type": "BK",
          "hint": null,
          "measurements": []
        },
        {
          "id": "7.13",
          "text": "Lastiklerin dis duzlemi aracin ust yapisini kesmiyorsa, yan koruyucunun ust kenari yuk platformu ile ayni seviyede veya zeminden 950 mm yukarida olmalidir.",
          "type": "BK",
          "hint": null,
          "measurements": []
        },
        {
          "id": "7.14",
          "text": "Lastiklerin dis duzlemi, arac yapisini zeminden 1,3 m yukarida kesiyorsa, yan koruyucunun ust kenari yerden minimum 950 mm yukarida olmalidir.",
          "type": "BK",
          "hint": null,
          "measurements": []
        }
      ]
    },
    {
      "id": "8",
      "title": "PACALIK (AB 2021/535 Annex VIII)",
      "defaultType": null,
      "note": null,
      "items": [
        {
          "id": "8.1",
          "text": "Lastigin dis yuzeyi ile camurluk ic noktasi arasindaki mesafe maksimum 100 mm olmalidir.",
          "type": "BK",
          "hint": null,
          "measurements": []
        },
        {
          "id": "8.2",
          "text": "Pacalik ''E'' onayli olmalidir ( tip onaylarinda tanimlanmis olan markalardan kullanilmalidir)",
          "type": "GK",
          "hint": null,
          "measurements": []
        },
        {
          "id": "8.3",
          "text": "Camurlugun arka kisminin on tarafinda takilan pacalik, lastigin merkezinde gecen ve pacaligin ust noktasiyla minimum 30 derecelik bir aci yapacak sekilde camurluga monte edilmelidir.",
          "type": "BK",
          "hint": null,
          "measurements": []
        },
        {
          "id": "8.4",
          "text": "Mekanik suspansiyona sahip araclarda; lastik merkezinden pacaligin uc noktasina kadar olan radius (Rv), lastik yaricapinin (R) 1.8 katindan kucuk olmalidir.",
          "type": "BK",
          "hint": null,
          "measurements": []
        },
        {
          "id": "8.5",
          "text": "Havali suspansiyona sahip araclarda; lastik merkezinden pacaligin uc noktasina kadar olan radius (Rv), lastik yaricapinin (R) 1.25 katindan kucuk olmalidir. (yonlendirilemeyen tekerlek takili dingiller icin). Yonlendirilen dingillerde bu oran 1.5 katina cikmaktadir.",
          "type": "BK",
          "hint": null,
          "measurements": []
        },
        {
          "id": "8.6",
          "text": "Komsu iki lastigin dis teget yuzeyleri arasindaki mesafe (d mesafesi) 250 mm'den fazla ise her tekerlegin arkasinda bir yagmur kanadi olmalidir. Komsu iki lastigin dis teget yuzeyleri arasindaki mesafe 250 mm'den kucuk ise en arka dingildeki tekerlegin arkasina yagmur kanadi takilmasi yeterlidir.Birlesik sacaklarda yuksekligin minimum 100 mm olmasi gerekmektedir.",
          "type": "BK",
          "hint": null,
          "measurements": []
        },
        {
          "id": "8.7",
          "text": "Yagmur kanadinin, lastigin en arka kenarina olan mesafesi maksimum 300 mm olmalidir. Eger hava/su ayraci varsa bu mesafe maksimum 200 mm olmalidir. Hava/su ayraci varsa derinliginin minimum 100 mm olmasi gerekmektedir.",
          "type": "BK",
          "hint": null,
          "measurements": []
        },
        {
          "id": "8.8",
          "text": "Tozlugun alt kenari ile zemin arasindaki mesafe en fazla 200mm olmalidir. Arka dingilde sacak yaricapi lastik yaricapina esit oldugu durumda veya suspansyion ozelliklerinden dolayi bu mesafe 300mm'ye kadar cikabilir.",
          "type": "BK",
          "hint": null,
          "measurements": []
        },
        {
          "id": "8.9",
          "text": "Camurluk genisligi (q) en az lastik genisligi kadar olmalidir.(b=tek lastik genisligi, t=birden fazla tekerlek olmasi durumundaki lastik genisligi).Ayrica sacak derinligi en az 45 mm olmalidir.",
          "type": "BK",
          "hint": null,
          "measurements": []
        },
        {
          "id": "8.10",
          "text": "Camurlugun on kenarinin merkez yatay cizgisi ile yaptigi aci en fazla 45 derece olmalidir (Q acisi). Camurlugun arka kenari ile merkez yatay cizgisi arasindaki mesafe en fazla 100 mm olmalidir.Coklu dingillerde sadece en arka dingil kontrol edilir.",
          "type": "BK",
          "hint": null,
          "measurements": []
        }
      ]
    },
    {
      "id": "9",
      "title": "ETIKETLEME (AB 2021/535 Annex II)",
      "defaultType": null,
      "note": null,
      "items": [
        {
          "id": "9.1",
          "text": "Etiketlerde aracin ureticisi, guncel tip onay numarasi, sasi numarasi, dingil ve king pim yuk dagilimlari dogru olarak yazilmis olmalidir.",
          "type": "GK",
          "hint": null,
          "measurements": []
        },
        {
          "id": "9.2",
          "text": "Arac tanitim etiketindeki sasi numarasinin karakter boyutu min 4mm, diger parametreler min 2 mm karakter boyutunda olmalidir.",
          "type": "BK",
          "hint": null,
          "measurements": []
        },
        {
          "id": "9.3",
          "text": "Basinc degerleri etiketi, arac teslim alinirken verilen fren basinc degerleri tablosu (Start-up certificate) ile ortusmekte mi?",
          "type": "GK",
          "hint": null,
          "measurements": []
        },
        {
          "id": "9.4",
          "text": "Imalatci plakasi, bir sure kullanildiktan sonra degistirilmesi gerekmeyen bir aracin uzerine hemen goze carpacak ve kolayca okunabilecek bir konumda olmalidir.",
          "type": "GK",
          "hint": null,
          "measurements": []
        },
        {
          "id": "9.5",
          "text": "Arac tanitim numarasi 17 karakterden olusmakta olup, en az 7mm karakterde sasinin sag tarafina arac yapisinin elverdigi , tip onayinda belirtildigi konuma vurulmalidir. Okunakli ve anlasilabilir olmalidir.",
          "type": "GK",
          "hint": null,
          "measurements": []
        }
      ]
    },
    {
      "id": "10",
      "title": "PLAKALIK (AB 2021/535 Annex III)",
      "defaultType": null,
      "note": null,
      "items": [
        {
          "id": "10.1",
          "text": "Plakalik aracin en dis kenarindan maksimum 1040 mm iceride olabilir.",
          "type": "BK",
          "hint": null,
          "measurements": []
        },
        {
          "id": "10.2",
          "text": "Plakanin takildig alan en az 520 x 120 mm veya 340 x 240mm olmali.",
          "type": "BK",
          "hint": null,
          "measurements": []
        },
        {
          "id": "10.3",
          "text": "Plakanin alt kenarinin yerden yuksekligi 200 mm'den az olmamakla beraber ust kenarinin yerden yuksekligi 1500mm'den fazla olamaz.Aracin yapisi buna imkan vermiyorsa yukseklik en fazla 2 metre olabilir.",
          "type": "BK",
          "hint": null,
          "measurements": []
        },
        {
          "id": "10.4",
          "text": "Plakanin ust kenarinin yerden yuksekligi 1,5 metreden fazla degilse,plakanin dusey duzleme gore egimi -5 dereceden az ve 30 dereceden cok olamaz. Plakanin ust kenari yerden 1,5 metreden yuksekte ise plakanin dusey duzleme gore egimi -15 dereceden az ve 5 dereceden fazla olamaz",
          "type": "BK",
          "hint": null,
          "measurements": []
        },
        {
          "id": "10.5",
          "text": "Dikeyde 15'er derecelik acilarla,yatayda ise 30 derecelik acilarla gorulebilir olmalidir.",
          "type": "BK",
          "hint": null,
          "measurements": []
        },
        {
          "id": "10.6",
          "text": "Plakanin kenari ile takildigi alan arasindaki mesafe 5 mm'den fazla olmamali.",
          "type": "BK",
          "hint": null,
          "measurements": []
        },
        {
          "id": "10.7",
          "text": "O4 kategori yari romork araclarinda 2. arka plakalik olmalidir.",
          "type": "BK",
          "hint": null,
          "measurements": []
        }
      ]
    },
    {
      "id": "11",
      "title": "BAGLANTI ELEMANLARI (ECE R55)",
      "defaultType": null,
      "note": null,
      "items": [
        {
          "id": "11.1",
          "text": "King pin \"E\" onayli olmali ve araca takilan king pinler tip onay dosyasinda yer alan markalarin onay numarasini tasimalidir. (JOST, SAF Holland, CAYIROVA,OMS,SAMPA,FMC,Cymac Hydraulic)",
          "type": "GK",
          "hint": null,
          "measurements": []
        }
      ]
    },
    {
      "id": "12",
      "title": "ARKA ISARET LEVHALARI (ECE R70)",
      "defaultType": null,
      "note": null,
      "items": [
        {
          "id": "12.1",
          "text": "Reflektorler araca monte edilmis olmalidir",
          "type": "GK",
          "hint": null,
          "measurements": []
        },
        {
          "id": "12.2",
          "text": "Reflektorler 'E' onayli olmalidir",
          "type": "GK",
          "hint": null,
          "measurements": []
        },
        {
          "id": "12.3",
          "text": "Montaj sekli uygun mu? Kamyon tipi reflektor montaji ters v seklinde olacak.",
          "type": "GK",
          "hint": null,
          "measurements": []
        },
        {
          "id": "12.4",
          "text": "Reflektorlerin boyu tek parca olmasi halinde minimum 1130 mm maksimum 2300 mm olmalidir. Cift parca reflektor takilirsa parcalarin boyu minimum 565 mm olmalidir. Yukseklik 200 mm (+30 mm / - 5mm tolerans). Sari ve kirmizi arasindaki genislik 40 mm (+1/-1 mm tolerans) olmalidir.",
          "type": "BK",
          "hint": null,
          "measurements": []
        },
        {
          "id": "12.5",
          "text": "Reflektorlerin yerden yuksekligi minimum 250 mm, ust kenarinin yerden yuksekligi maksimum 2100 mm olmalidir.",
          "type": "BK",
          "hint": null,
          "measurements": []
        }
      ]
    },
    {
      "id": "13",
      "title": "GUVENLIK SARTLARI ( DAMPER URUNLERI)",
      "defaultType": null,
      "note": null,
      "items": [
        {
          "id": "13.1",
          "text": "Damper tam olarak indirilmediginde aracin seyir hizini 10km/h tan fazla olmayacak sekilde sinirlayan tertibat mevcut mu?",
          "type": "GK",
          "hint": null,
          "measurements": []
        },
        {
          "id": "13.2",
          "text": "Arac yurur vaziyetteyken damper aciksa veya acilirsa, araclarda surucuyu ikaz etmek icin sesli uyari veren ve surucunun direkt gorus alani icerisinde bulunan gorsel ikaz sistemi mevcut mu?",
          "type": "GK",
          "hint": null,
          "measurements": []
        },
        {
          "id": "13.3",
          "text": "Damper kilit mekanizmasi PTO kapaliyken devre disi, PTO acikken kilit mekanizmasi acilir hale gelmeli ve kasa kalkmali,damper elle yapilan iki ilave islemin ardindan kaldirilmalidir.",
          "type": "GK",
          "hint": null,
          "measurements": []
        },
        {
          "id": "13.4",
          "text": "Seyir ve yonlendirme kumandalari,operatorun kendi kendine destek saglayacak sekilde bir elinin serbest olmasini ve kumandalara kazara temas riskinin azaltilmasini saglayacak sekilde tasarimlanmis mi?",
          "type": "GK",
          "hint": null,
          "measurements": []
        }
      ]
    },
    {
      "id": "14",
      "title": "LASTIK BASINCI IZLEME SISTEMI (ECE R141)",
      "defaultType": null,
      "note": null,
      "items": [
        {
          "id": "14.1",
          "text": "Aracta lastik basinc izleme sistemi mevcut mu?",
          "type": "GK",
          "hint": null,
          "measurements": []
        },
        {
          "id": "14.2",
          "text": "Aracta yer alan lastik basinc izleme sistemi tip onayina uygun mu?",
          "type": "GK",
          "hint": null,
          "measurements": []
        }
      ]
    },
    {
      "id": "15",
      "title": "REFLEKTIF SERIT (ECE R104)",
      "defaultType": null,
      "note": null,
      "items": [
        {
          "id": "15.1",
          "text": "Araclar uzerinde kismi(parcali) yada kontur uygulamasi olacak sekilde isaretleme yapilabilir.'Reflektif seritler aracin kenarindan maksimum 600 mm, ustunden ise maksimum 400 mm iceride olabilir.",
          "type": "BK",
          "hint": null,
          "measurements": []
        },
        {
          "id": "15.2",
          "text": "Reflektif serit uygulamasi aracin toplam boyunun ve toplam genisliginin en az %70'ini karsilamak zorundadir.",
          "type": "BK",
          "hint": null,
          "measurements": []
        },
        {
          "id": "15.3",
          "text": "Agirligi 7,5 tonu asan N3 kategori motorlu arac ve tum O4 kategori yari romorklarda arac arkasina kontur isaretleme yapilmasi zorunludur.",
          "type": "GK",
          "hint": null,
          "measurements": []
        },
        {
          "id": "15.4",
          "text": "Araclarin arkasinda sari veya kirmizi , yanlarinda iste sari veya beyaz renkli reflektif serit kullanilmalidir.",
          "type": "GK",
          "hint": null,
          "measurements": []
        },
        {
          "id": "15.5",
          "text": "Reflektif seriti kesintisiz takmak mumkun degilse parcali olarak takilabilir. Bu durumda iki reflektif serit arasindaki bosluk, komsu elemanlarin uzunlugunun yarisindan fazla olmamalidir.",
          "type": "BK",
          "hint": null,
          "measurements": []
        },
        {
          "id": "15.6",
          "text": "Isaretleme kalinligi minimum 50 mm olmalidir. Reflektif isaretlemenin devamli olmasina dikkat edilir, parcali isaretlemelerde iki reflektif serit arasi, kisa reflektif seritin boyunun %50'sinden fazla olamaz.",
          "type": "BK",
          "hint": null,
          "measurements": []
        },
        {
          "id": "15.7",
          "text": "Isaretlemenin yerden yuksekligi minimum 250 mm , maksimum 1500 mm olmalidir. Fakat ustyapinin musaade etmedigi durumlarda (tanker,damper ust yapisi gibi) maksimum 2500 mm'ye kadar musaade edilmektedir.",
          "type": "BK",
          "hint": null,
          "measurements": []
        },
        {
          "id": "15.8",
          "text": "Kismi dis hat isaretlemesinde her bir ust kosede birbirine 90 derecelik acilarla ve her biri 250 mm olacak sekilde L isaretlemesi yapilmalidir. (250 x 250)",
          "type": "BK",
          "hint": null,
          "measurements": []
        }
      ]
    },
    {
      "id": "16",
      "title": "GSR FONKSIYON KONTROLLERI",
      "defaultType": null,
      "note": null,
      "items": [
        {
          "id": "16.1",
          "text": "Geri Gorus (RD): Geri vites secildiginde sistem otomatik devreye girer.\nKamera goruntusu gecikmesiz acilir.",
          "type": "GK",
          "hint": null,
          "measurements": []
        },
        {
          "id": "16.2",
          "text": "Yaya ve Bisikletli Carpisma Uyari Sistemleri (MOIS): On kor nokta algilama calismaktadir. Aktif olup olmadigi kontrol edilmeli",
          "type": "GK",
          "hint": null,
          "measurements": []
        },
        {
          "id": "16.3",
          "text": "Kor Nokta Bilgi Sistemi (BSIS): Hareketli kullanici algilanmaktadir.\nGorsel/isitsel uyarilar calismaktadir",
          "type": "GK",
          "hint": null,
          "measurements": []
        },
        {
          "id": "16.4",
          "text": "Serit Takip Sistemi (LDWS): Serit cizgileri algilanmaktadir.\nIkaz fonksiyonu aktiftir.",
          "type": "GK",
          "hint": null,
          "measurements": []
        },
        {
          "id": "16.5",
          "text": "Aktif Aci Fren Sistemi AEBS): Gosterge panelinden AEBS aktivasyonu kontrol edilir.",
          "type": "GK",
          "hint": null,
          "measurements": []
        },
        {
          "id": "16.6",
          "text": "Akilli Hiz Asistani (ISA): Gosterge panelinden ISA aktivasyonu kontrol edilir.",
          "type": "GK",
          "hint": null,
          "measurements": []
        },
        {
          "id": "16.7",
          "text": "Siber Guvenlik (CSMS):Ustyapici tarafindan modifikasyonu gerceklestirilen arac tipine ait tararaporu mevcut mudur?",
          "type": null,
          "hint": null,
          "measurements": []
        },
        {
          "id": "16.8",
          "text": "Yazilim GunecellemeYnt.Sis.(SUMS): Tam arac tip onayinda veya baz aracta gecerli bir R156 tip onayi mevcut mu?",
          "type": null,
          "hint": null,
          "measurements": []
        }
      ]
    }
  ]
}''';
