<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Núi Bà Đen - Tây Ninh | Núi Thiêng Miền Nam</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <style>
        @import url('https://fonts.googleapis.com/css2?family=Roboto:wght@400;500;700&amp;display=swap');
        
        :root {
            --tw-color-primary: #1a3c1a;
        }
        
        * {
            font-family: 'Roboto', system-ui, sans-serif;
        }
        
        .hero-bg {
            background-image: linear-gradient(rgba(0, 0, 0, 0.6), rgba(0, 0, 0, 0.6)), url('https://upload.wikimedia.org/wikipedia/commons/thumb/0/0e/N%C3%BAi_B%C3%A0_%C4%90en.jpg/1920px-N%C3%BAi_B%C3%A0_%C4%90en.jpg');
            background-size: cover;
            background-position: center;
            background-attachment: fixed;
        }
        
        .nav-link {
            transition: all 0.3s ease;
        }
        
        .nav-link:hover {
            color: #f5d300;
            transform: translateY(-2px);
        }
        
        .mountain-card {
            transition: all 0.4s cubic-bezier(0.4, 0, 0.2, 1);
        }
        
        .mountain-card:hover {
            transform: scale(1.05) rotate(1deg);
            box-shadow: 0 25px 50px -12px rgb(26 60 26);
        }
        
        .lightbox {
            animation: fadeIn 0.3s ease forwards;
        }
        
        @keyframes fadeIn {
            from { opacity: 0; }
            to { opacity: 1; }
        }
        
        .section-frame {
            scroll-margin-top: 80px;
        }
    </style>
</head>
<body class="bg-[#f8f5eb] text-[#1a3c1a]">
    <!-- NAVBAR -->
    <nav class="bg-[#1a3c1a] text-white shadow-xl fixed w-full z-50">
        <div class="max-w-7xl mx-auto px-6 py-4 flex items-center justify-between">
            <!-- Logo -->
            <div class="flex items-center gap-3">
                <div class="w-10 h-10 bg-[#f5d300] rounded-full flex items-center justify-center text-2xl">🏔️</div>
                <div>
                    <h1 class="text-2xl font-bold tracking-tighter">NÚI BÀ ĐEN</h1>
                    <p class="text-xs text-[#f5d300] -mt-1">TÂY NINH • 986m</p>
                </div>
            </div>

            <!-- Menu -->
            <div class="hidden md:flex items-center gap-8 text-sm font-medium">
                <a onclick="loadPage('home')" class="nav-link cursor-pointer flex items-center gap-1">
                    <span>🏠</span> TRANG CHỦ
                </a>
                <a onclick="loadPage('sub1')" class="nav-link cursor-pointer flex items-center gap-1">
                    <span>📜</span> LỊCH SỬ & THẦN THOẠI
                </a>
                <a onclick="loadPage('sub2')" class="nav-link cursor-pointer flex items-center gap-1">
                    <span>🧭</span> DU LỊCH & LEO NÚI
                </a>
                <a onclick="showFactsModal()" class="nav-link cursor-pointer flex items-center gap-1 bg-[#f5d300] text-[#1a3c1a] px-5 py-2 rounded-full hover:bg-yellow-300">
                    KHÁM PHÁ NGAY
                </a>
            </div>

            <!-- Mobile menu button -->
            <button onclick="toggleMobileMenu()" class="md:hidden text-3xl">
                ☰
            </button>

            <!-- Interactive elements -->
            <div class="flex items-center gap-4">
                <div onclick="toggleWeather()" class="flex items-center gap-2 bg-white/10 hover:bg-white/20 px-4 py-2 rounded-2xl cursor-pointer transition">
                    <span id="weather-icon">⛅</span>
                    <span id="weather-text" class="text-sm font-medium">26°C • Tây Ninh</span>
                </div>
                <button onclick="showShareModal()" 
                        class="flex items-center justify-center w-10 h-10 bg-white/10 hover:bg-white/20 rounded-2xl text-xl transition">
                    🔗
                </button>
            </div>
        </div>

        <!-- Mobile menu -->
        <div id="mobile-menu" class="hidden md:hidden bg-[#1a3c1a] px-6 py-4 border-t border-white/20">
            <a onclick="loadPage('home');toggleMobileMenu()" class="block py-3 text-lg font-medium">🏠 Trang chủ</a>
            <a onclick="loadPage('sub1');toggleMobileMenu()" class="block py-3 text-lg font-medium">📜 Lịch sử & Thần thoại</a>
            <a onclick="loadPage('sub2');toggleMobileMenu()" class="block py-3 text-lg font-medium">🧭 Du lịch & Leo núi</a>
            <button onclick="showFactsModal();toggleMobileMenu()" 
                    class="w-full mt-4 bg-[#f5d300] text-[#1a3c1a] font-bold py-4 rounded-3xl text-lg">
                KHÁM PHÁ NGAY
            </button>
        </div>
    </nav>

    <!-- MAIN CONTENT CONTAINER -->
    <div id="content" class="pt-20">

        <!-- ====================== TRANG CHỦ (HOME) ====================== -->
        <div id="home-page">

            <!-- HERO SECTION -->
            <section class="hero-bg h-screen flex items-center text-white">
                <div class="max-w-7xl mx-auto px-6 grid md:grid-cols-2 gap-12 items-center">
                    <div class="space-y-6">
                        <div class="inline-flex items-center gap-2 bg-white/20 backdrop-blur-md px-6 py-2 rounded-3xl text-sm font-medium">
                            <div class="w-3 h-3 bg-green-400 rounded-full animate-pulse"></div>
                            NÚI THIÊNG MIỀN NAM • TÂY NINH
                        </div>
                        <h1 class="text-6xl md:text-7xl font-bold leading-none tracking-tighter">
                            NÚI BÀ ĐEN<br>
                            <span class="text-[#f5d300]">986 mét vĩ đại</span>
                        </h1>
                        <p class="text-xl max-w-md">Nơi linh thiêng của Bà Đen, cảnh quan hùng vĩ và hành trình chinh phục bầu trời Tây Ninh.</p>
                        
                        <!-- Interactive buttons -->
                        <div class="flex flex-wrap gap-4">
                            <button onclick="loadPage('sub2')" 
                                    class="bg-[#f5d300] hover:bg-yellow-300 text-[#1a3c1a] font-bold px-8 py-5 rounded-3xl flex items-center gap-3 text-lg">
                                <span>🧗‍♂️</span> LEO NÚI NGAY
                            </button>
                            <button onclick="loadPage('sub1')" 
                                    class="border-2 border-white hover:bg-white/20 font-bold px-8 py-5 rounded-3xl flex items-center gap-3 text-lg">
                                📖 TÌM HIỂU THẦN THOẠI
                            </button>
                            <button onclick="openGallery()" 
                                    class="border-2 border-white hover:bg-white/20 font-bold px-8 py-5 rounded-3xl flex items-center gap-3 text-lg">
                                🖼️ XEM TOÀN CẢNH NÚI
                            </button>
                        </div>
                        
                        <div class="flex items-center gap-8 text-sm">
                            <div class="flex items-center gap-2">
                                <span class="text-3xl">🌲</span>
                                <div>
                                    <div class="font-bold">986m</div>
                                    <div class="text-white/70">Đỉnh cao nhất Nam Bộ</div>
                                </div>
                            </div>
                            <div class="flex items-center gap-2">
                                <span class="text-3xl">🚠</span>
                                <div>
                                    <div class="font-bold">Cáp treo hiện đại</div>
                                    <div class="text-white/70">Đưa bạn lên đỉnh chỉ 15 phút</div>
                                </div>
                            </div>
                        </div>
                    </div>
                    
                    <!-- Hero image frame (interactive) -->
                    <div class="relative hidden md:block">
                        <img src="https://upload.wikimedia.org/wikipedia/commons/thumb/3/3a/N%C3%BAi_B%C3%A0_%C4%90en_T%C3%A2y_Ninh.jpg/1280px-N%C3%BAi_B%C3%A0_%C4%90en_T%C3%A2y_Ninh.jpg" 
                             alt="Núi Bà Đen Tây Ninh - Toàn cảnh hùng vĩ"
                             class="rounded-3xl shadow-2xl w-full object-cover h-[520px] mountain-card">
                        <div class="absolute bottom-8 left-8 bg-white/90 text-[#1a3c1a] px-6 py-3 rounded-2xl shadow-xl flex items-center gap-3">
                            <span class="text-4xl">🏔️</span>
                            <div>
                                <p class="font-bold text-lg">Hiện tại đang có mây</p>
                                <p class="text-sm text-gray-600">Đỉnh núi chìm trong sương mù huyền ảo</p>
                            </div>
                        </div>
                        <!-- Floating badge -->
                        <div onclick="showTempleInfo()" 
                             class="absolute -top-4 -right-4 bg-[#f5d300] text-[#1a3c1a] px-5 py-2 rounded-3xl font-bold shadow-2xl flex items-center gap-2 cursor-pointer hover:scale-110 transition">
                            <span>🛕</span> Linh Sơn Thánh Mẫu
                        </div>
                    </div>
                </div>
            </section>

            <!-- GIỚI THIỆU CHI TIẾT -->
            <section class="section-frame max-w-7xl mx-auto px-6 py-20">
                <div class="grid md:grid-cols-12 gap-12 items-center">
                    <div class="md:col-span-7">
                        <h2 class="text-5xl font-bold mb-6">Núi Bà Đen – Biểu tượng tâm linh & thiên nhiên Tây Ninh</h2>
                        <p class="text-lg leading-relaxed mb-8 text-gray-700">
                            Núi Bà Đen nằm tại huyện Dương Minh Châu, tỉnh Tây Ninh, là ngọn núi cao nhất Nam Bộ với độ cao 986m. 
                            Đây không chỉ là điểm du lịch nổi tiếng mà còn là nơi linh thiêng với đền thờ Bà Đen (Linh Sơn Thánh Mẫu).
                        </p>
                        
                        <!-- Accordion tương tác -->
                        <div class="space-y-4">
                            <div onclick="toggleAccordion(this)" class="mountain-card bg-white rounded-3xl p-6 cursor-pointer border border-transparent hover:border-[#1a3c1a]">
                                <div class="flex justify-between items-center">
                                    <h3 class="font-bold text-xl">📍 Vị trí & Đặc điểm</h3>
                                    <span class="text-3xl transition-transform">➕</span>
                                </div>
                                <div class="accordion-content hidden mt-4 text-gray-600">
                                    Cách TP. Tây Ninh 11km, cách TP.HCM 100km. Núi có hình dáng như một người phụ nữ nằm, nổi tiếng với hệ sinh thái rừng nguyên sinh và khí hậu mát mẻ quanh năm.
                                </div>
                            </div>
                            <div onclick="toggleAccordion(this)" class="mountain-card bg-white rounded-3xl p-6 cursor-pointer border border-transparent hover:border-[#1a3c1a]">
                                <div class="flex justify-between items-center">
                                    <h3 class="font-bold text-xl">🛕 Công trình tâm linh</h3>
                                    <span class="text-3xl transition-transform">➕</span>
                                </div>
                                <div class="accordion-content hidden mt-4 text-gray-600">
                                    Đỉnh núi có chùa Linh Sơn Thánh Mẫu, tượng Phật Bà Quan Âm cao 72m và nhiều công trình khác. Đây là điểm hành hương lớn nhất miền Nam.
                                </div>
                            </div>
                        </div>
                    </div>
                    
                    <!-- Image frame -->
                    <div class="md:col-span-5">
                        <img src="https://upload.wikimedia.org/wikipedia/commons/thumb/0/0e/N%C3%BAi_B%C3%A0_%C4%90en.jpg/1280px-N%C3%BAi_B%C3%A0_%C4%90en.jpg" 
                             alt="Núi Bà Đen Tây Ninh"
                             class="rounded-3xl shadow-2xl w-full h-full object-cover mountain-card">
                    </div>
                </div>
            </section>

            <!-- GALLERY TƯƠNG TÁC -->
            <section class="section-frame bg-[#1a3c1a] text-white py-20">
                <div class="max-w-7xl mx-auto px-6">
                    <div class="flex justify-between items-end mb-12">
                        <div>
                            <span class="text-[#f5d300] text-sm font-medium">📸</span>
                            <h2 class="text-4xl font-bold">Những khoảnh khắc đẹp nhất của Núi Bà Đen</h2>
                        </div>
                        <button onclick="openGallery()" 
                                class="text-[#f5d300] flex items-center gap-2 font-medium">
                            XEM THÊM TOÀN BỘ BỘ SƯU TẬP 
                            <span class="text-2xl">→</span>
                        </button>
                    </div>
                    
                    <div class="grid grid-cols-2 md:grid-cols-4 gap-6">
                        <!-- Image 1 -->
                        <div onclick="showLightbox(0)" class="mountain-card cursor-pointer">
                            <img src="https://upload.wikimedia.org/wikipedia/commons/thumb/3/3a/N%C3%BAi_B%C3%A0_%C4%90en_T%C3%A2y_Ninh.jpg/1280px-N%C3%BAi_B%C3%A0_%C4%90en_T%C3%A2y_Ninh.jpg" 
                                 alt="Núi Bà Đen từ trên cao" 
                                 class="w-full h-64 object-cover rounded-3xl">
                            <p class="text-center mt-3 text-sm font-medium">Toàn cảnh từ trên cao</p>
                        </div>
                        <!-- Image 2 -->
                        <div onclick="showLightbox(1)" class="mountain-card cursor-pointer">
                            <img src="https://upload.wikimedia.org/wikipedia/commons/thumb/0/0e/N%C3%BAi_B%C3%A0_%C4%90en.jpg/1280px-N%C3%BAi_B%C3%A0_%C4%90en.jpg" 
                                 alt="Đỉnh Núi Bà Đen với cáp treo" 
                                 class="w-full h-64 object-cover rounded-3xl">
                            <p class="text-center mt-3 text-sm font-medium">Đỉnh núi & cáp treo</p>
                        </div>
                        <!-- Image 3 -->
                        <div onclick="showLightbox(2)" class="mountain-card cursor-pointer">
                            <img src="https://upload.wikimedia.org/wikipedia/commons/thumb/3/3a/N%C3%BAi_B%C3%A0_%C4%90en_T%C3%A2y_Ninh.jpg/1280px-N%C3%BAi_B%C3%A0_%C4%90en_T%C3%A2y_Ninh.jpg" 
                                 alt="Núi Bà Đen lúc hoàng hôn" 
                                 class="w-full h-64 object-cover rounded-3xl">
                            <p class="text-center mt-3 text-sm font-medium">Hoàng hôn huyền ảo</p>
                        </div>
                        <!-- Image 4 -->
                        <div onclick="showLightbox(3)" class="mountain-card cursor-pointer">
                            <img src="https://upload.wikimedia.org/wikipedia/commons/thumb/0/0e/N%C3%BAi_B%C3%A0_%C4%90en.jpg/1280px-N%C3%BAi_B%C3%A0_%C4%90en.jpg" 
                                 alt="Núi Bà Đen với mây bao phủ" 
                                 class="w-full h-64 object-cover rounded-3xl">
                            <p class="text-center mt-3 text-sm font-medium">Mây bao quanh đỉnh</p>
                        </div>
                    </div>
                </div>
            </section>

            <!-- THÔNG TIN NHANH -->
            <section class="section-frame max-w-7xl mx-auto px-6 py-20 bg-white">
                <h2 class="text-center text-4xl font-bold mb-12">Thông tin tương tác</h2>
                <div class="grid grid-cols-2 md:grid-cols-4 gap-6">
                    <div onclick="this.classList.toggle('ring-4');this.classList.toggle('ring-[#f5d300]')" 
                         class="mountain-card bg-[#f8f5eb] p-8 rounded-3xl text-center cursor-pointer">
                        <div class="text-6xl mb-4">🚠</div>
                        <h4 class="font-bold">Cáp treo</h4>
                        <p class="text-sm text-gray-600">15 phút lên đỉnh • 300.000 VNĐ/lượt</p>
                    </div>
                    <div onclick="this.classList.toggle('ring-4');this.classList.toggle('ring-[#f5d300]')" 
                         class="mountain-card bg-[#f8f5eb] p-8 rounded-3xl text-center cursor-pointer">
                        <div class="text-6xl mb-4">🥾</div>
                        <h4 class="font-bold">Leo bộ</h4>
                        <p class="text-sm text-gray-600">4-6 giờ • 1.200 bậc thang</p>
                    </div>
                    <div onclick="this.classList.toggle('ring-4');this.classList.toggle('ring-[#f5d300]')" 
                         class="mountain-card bg-[#f8f5eb] p-8 rounded-3xl text-center cursor-pointer">
                        <div class="text-6xl mb-4">🌤️</div>
                        <h4 class="font-bold">Thời tiết</h4>
                        <p class="text-sm text-gray-600">Mát mẻ 18-25°C quanh năm</p>
                    </div>
                    <div onclick="this.classList.toggle('ring-4');this.classList.toggle('ring-[#f5d300]')" 
                         class="mountain-card bg-[#f8f5eb] p-8 rounded-3xl text-center cursor-pointer">
                        <div class="text-6xl mb-4">🎟️</div>
                        <h4 class="font-bold">Lễ hội</h4>
                        <p class="text-sm text-gray-600">Lễ hội Bà Đen tháng 3 âm lịch</p>
                    </div>
                </div>
            </section>
        </div>

        <!-- ====================== TRANG CON 1: LỊCH SỬ & THẦN THOẠI ====================== -->
        <div id="sub1-page" class="hidden">
            <div class="max-w-7xl mx-auto px-6 py-20">
                <button onclick="loadPage('home')" class="mb-8 flex items-center gap-3 text-[#1a3c1a] hover:text-[#f5d300]">
                    ← Quay về Trang chủ
                </button>
                
                <h1 class="text-5xl font-bold mb-4">Lịch sử & Thần thoại Núi Bà Đen</h1>
                <p class="text-xl text-gray-600 mb-12">Câu chuyện linh thiêng về “Bà Đen” – vị thần bảo hộ vùng đất Tây Ninh</p>
                
                <div class="grid md:grid-cols-2 gap-12">
                    <div>
                        <img src="https://upload.wikimedia.org/wikipedia/commons/thumb/3/3a/N%C3%BAi_B%C3%A0_%C4%90en_T%C3%A2y_Ninh.jpg/1280px-N%C3%BAi_B%C3%A0_%C4%90en_T%C3%A2y_Ninh.jpg" 
                             alt="Núi Bà Đen - Nơi linh thiêng"
                             class="rounded-3xl shadow-2xl w-full mb-8">
                        
                        <h3 class="text-2xl font-bold mb-6">Thần thoại Bà Đen</h3>
                        <p class="text-gray-700 leading-relaxed">
                            Theo truyền thuyết, Bà Đen là một cô gái xinh đẹp tên Lê Thị Thiên, sống ở vùng đất Tây Ninh. 
                            Bà đã hóa thân thành núi để bảo vệ dân làng khỏi giặc ngoại xâm. Ngày nay, người dân vẫn thờ Bà như vị thần hộ mệnh.
                        </p>
                    </div>
                    
                    <div class="space-y-8">
                        <div class="border-l-4 border-[#f5d300] pl-8">
                            <h4 class="font-bold text-xl">Thời kỳ hình thành</h4>
                            <p class="text-gray-600">Núi được hình thành từ hoạt động núi lửa cách đây hàng triệu năm. Tên gọi “Bà Đen” xuất hiện từ thế kỷ 18.</p>
                        </div>
                        <div class="border-l-4 border-[#f5d300] pl-8">
                            <h4 class="font-bold text-xl">Di tích lịch sử</h4>
                            <p class="text-gray-600">Trong kháng chiến chống Mỹ, núi là căn cứ cách mạng quan trọng. Ngày nay vẫn còn nhiều dấu tích lịch sử.</p>
                        </div>
                        <div class="border-l-4 border-[#f5d300] pl-8">
                            <h4 class="font-bold text-xl">Lễ hội truyền thống</h4>
                            <p class="text-gray-600">Lễ hội Bà Đen lớn nhất năm vào ngày 15/3 âm lịch, thu hút hàng triệu khách hành hương.</p>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <!-- ====================== TRANG CON 2: DU LỊCH & LEO NÚI ====================== -->
        <div id="sub2-page" class="hidden">
            <div class="max-w-7xl mx-auto px-6 py-20">
                <button onclick="loadPage('home')" class="mb-8 flex items-center gap-3 text-[#1a3c1a] hover:text-[#f5d300]">
                    ← Quay về Trang chủ
                </button>
                
                <h1 class="text-5xl font-bold mb-4">Hướng dẫn Du lịch & Leo Núi Bà Đen</h1>
                <p class="text-xl text-gray-600 mb-12">Tất cả thông tin thực tế để bạn có chuyến đi hoàn hảo</p>
                
                <div class="grid md:grid-cols-12 gap-12">
                    <div class="md:col-span-7">
                        <h3 class="font-bold text-3xl mb-8">Cách thức di chuyển & Leo núi</h3>
                        
                        <!-- Interactive timeline -->
                        <div class="space-y-8">
                            <div class="flex gap-6">
                                <div class="font-mono text-[#f5d300] text-6xl font-bold">01</div>
                                <div>
                                    <h4 class="font-bold">Cáp treo (Khuyến nghị)</h4>
                                    <p class="text-gray-600">Từ chân núi lên đỉnh chỉ 15 phút. Vé khứ hồi 300.000 VNĐ/người lớn.</p>
                                    <img src="https://upload.wikimedia.org/wikipedia/commons/thumb/0/0e/N%C3%BAi_B%C3%A0_%C4%90en.jpg/1280px-N%C3%BAi_B%C3%A0_%C4%90en.jpg" 
                                         alt="Cáp treo Núi Bà Đen" 
                                         class="mt-4 rounded-2xl w-3/4">
                                </div>
                            </div>
                            <div class="flex gap-6">
                                <div class="font-mono text-[#f5d300] text-6xl font-bold">02</div>
                                <div>
                                    <h4 class="font-bold">Leo bộ (Thử thách)</h4>
                                    <p class="text-gray-600">1.200 bậc thang đá, mất 4-6 giờ. Phù hợp người yêu thiên nhiên và thể thao.</p>
                                </div>
                            </div>
                        </div>
                    </div>
                    
                    <div class="md:col-span-5">
                        <div class="bg-[#1a3c1a] text-white p-8 rounded-3xl sticky top-24">
                            <h4 class="font-bold text-2xl mb-6">Mẹo thực tế</h4>
                            <ul class="space-y-6 text-sm">
                                <li class="flex gap-4"><span class="text-[#f5d300]">✅</span> Mang giày thể thao, nước uống và kem chống nắng</li>
                                <li class="flex gap-4"><span class="text-[#f5d300]">✅</span> Đến sớm để tránh nắng và đám đông</li>
                                <li class="flex gap-4"><span class="text-[#f5d300]">✅</span> Tham quan chùa Linh Sơn Thánh Mẫu và tượng Phật Bà Quan Âm</li>
                                <li class="flex gap-4"><span class="text-[#f5d300]">✅</span> Ăn thử đặc sản bánh xèo Tây Ninh ngay dưới chân núi</li>
                            </ul>
                            <button onclick="alert('Đã lưu lịch trình vào lịch cá nhân của bạn! 🗓️')" 
                                    class="mt-10 w-full py-4 bg-[#f5d300] text-[#1a3c1a] font-bold rounded-3xl">
                                LƯU LỊCH TRÌNH CÁ NHÂN
                            </button>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- LIGHTBOX GALLERY -->
    <div id="lightbox" onclick="if(event.target.id==='lightbox')hideLightbox()" 
         class="hidden fixed inset-0 bg-black/90 z-[9999] flex items-center justify-center">
        <div class="max-w-5xl mx-auto px-6 lightbox">
            <button onclick="hideLightbox()" class="absolute top-8 right-8 text-white text-4xl">✕</button>
            <img id="lightbox-image" src="" alt="Núi Bà Đen" class="max-h-[85vh] rounded-3xl mx-auto shadow-2xl">
            <p id="lightbox-caption" class="text-white text-center mt-6 font-medium"></p>
        </div>
    </div>

    <!-- MODAL THÔNG TIN THỜI TIẾT & FACTS -->
    <div onclick="if(event.target.id==='facts-modal')hideFactsModal()" 
         id="facts-modal" class="hidden fixed inset-0 bg-black/70 z-[10000] flex items-center justify-center">
        <div onclick="event.stopImmediatePropagation()" 
             class="bg-white rounded-3xl max-w-lg w-full mx-4 p-8">
            <h2 class="text-3xl font-bold mb-8 text-center">Thông tin tương tác Núi Bà Đen</h2>
            <div class="grid grid-cols-2 gap-6">
                <div class="text-center p-6 bg-[#f8f5eb] rounded-2xl">
                    <p class="text-6xl">🌫️</p>
                    <p class="font-bold mt-2">Mây bao phủ 70% ngày trong năm</p>
                </div>
                <div class="text-center p-6 bg-[#f8f5eb] rounded-2xl">
                    <p class="text-6xl">🌲</p>
                    <p class="font-bold mt-2">Hơn 200 loài cây quý hiếm</p>
                </div>
                <div class="text-center p-6 bg-[#f8f5eb] rounded-2xl">
                    <p class="text-6xl">🐦</p>
                    <p class="font-bold mt-2">Hàng trăm loài chim di cư</p>
                </div>
                <div class="text-center p-6 bg-[#f8f5eb] rounded-2xl">
                    <p class="text-6xl">🪨</p>
                    <p class="font-bold mt-2">Đá granite cổ xưa 300 triệu năm</p>
                </div>
            </div>
            <button onclick="hideFactsModal()" 
                    class="mt-10 w-full py-4 text-white bg-[#1a3c1a] rounded-3xl font-bold">ĐÓNG</button>
        </div>
    </div>

    <!-- MODAL CHIA SẺ -->
    <div onclick="if(event.target.id==='share-modal')hideShareModal()" 
         id="share-modal" class="hidden fixed inset-0 bg-black/70 z-[10000] flex items-center justify-center">
        <div onclick="event.stopImmediatePropagation()" class="bg-white rounded-3xl p-8 max-w-md w-full mx-4">
            <h3 class="font-bold text-2xl mb-6">Chia sẻ Núi Bà Đen với bạn bè</h3>
            <div class="flex gap-4 justify-center">
                <button onclick="fakeShare('facebook')" class="w-16 h-16 bg-blue-600 text-white rounded-2xl flex items-center justify-center text-3xl">f</button>
                <button onclick="fakeShare('zalo')" class="w-16 h-16 bg-green-500 text-white rounded-2xl flex items-center justify-center text-3xl">Z</button>
                <button onclick="fakeShare('copy')" class="w-16 h-16 bg-gray-800 text-white rounded-2xl flex items-center justify-center text-3xl">📋</button>
            </div>
            <p class="text-center text-sm mt-8 text-gray-500">Link đã được copy vào clipboard!</p>
            <button onclick="hideShareModal()" class="mt-8 w-full py-4 bg-[#1a3c1a] text-white rounded-3xl">ĐÓNG</button>
        </div>
    </div>

    <!-- FOOTER -->
    <footer class="bg-[#1a3c1a] text-white py-12">
        <div class="max-w-7xl mx-auto px-6 text-center">
            <p class="text-sm opacity-70">Website được tạo riêng cho bạn • Chỉ sử dụng hình ảnh Núi Bà Đen</p>
            <p class="text-xs mt-4">© 2026 • Tất cả khung đều có thể tương tác • Copy code & sử dụng ngay!</p>
        </div>
    </footer>

    <script>
        // Tailwind script
        function initializeTailwind() {
            return {
                config(userConfig = {}) {
                    return {
                        content: [],
                        theme: {
                            extend: {}
                        },
                        plugins: [],
                        ...userConfig
                    }
                },
                theme(userTheme = {}) {
                    return {
                        ...this.defaultTheme(),
                        ...userTheme
                    }
                },
                defaultTheme() {
                    return {
                        colors: {
                            primary: '#1a3c1a'
                        }
                    }
                }
            }
        }
        
        // Load page function (SPA simulation)
        function loadPage(page) {
            document.querySelectorAll('#content > div').forEach(div => div.classList.add('hidden'))
            
            if (page === 'home') {
                document.getElementById('home-page').classList.remove('hidden')
            } else if (page === 'sub1') {
                document.getElementById('sub1-page').classList.remove('hidden')
            } else if (page === 'sub2') {
                document.getElementById('sub2-page').classList.remove('hidden')
            }
            
            window.scrollTo({ top: 0, behavior: 'smooth' })
        }
        
        // Accordion toggle
        function toggleAccordion(el) {
            const content = el.querySelector('.accordion-content')
            const icon = el.querySelector('span:last-child')
            
            if (content.classList.contains('hidden')) {
                content.classList.remove('hidden')
                icon.textContent = '➖'
            } else {
                content.classList.add('hidden')
                icon.textContent = '➕'
            }
        }
        
        // Lightbox gallery
        const galleryImages = [
            {
                src: 'https://upload.wikimedia.org/wikipedia/commons/thumb/3/3a/N%C3%BAi_B%C3%A0_%C4%90en_T%C3%A2y_Ninh.jpg/1280px-N%C3%BAi_B%C3%A0_%C4%90en_T%C3%A2y_Ninh.jpg',
                caption: 'Toàn cảnh Núi Bà Đen từ trên cao – Tây Ninh'
            },
            {
                src: 'https://upload.wikimedia.org/wikipedia/commons/thumb/0/0e/N%C3%BAi_B%C3%A0_%C4%90en.jpg/1280px-N%C3%BAi_B%C3%A0_%C4%90en.jpg',
                caption: 'Đỉnh núi với cáp treo hiện đại'
            },
            {
                src: 'https://upload.wikimedia.org/wikipedia/commons/thumb/3/3a/N%C3%BAi_B%C3%A0_%C4%90en_T%C3%A2y_Ninh.jpg/1280px-N%C3%BAi_B%C3%A0_%C4%90en_T%C3%A2y_Ninh.jpg',
                caption: 'Núi Bà Đen lúc hoàng hôn huyền ảo'
            },
            {
                src: 'https://upload.wikimedia.org/wikipedia/commons/thumb/0/0e/N%C3%BAi_B%C3%A0_%C4%90en.jpg/1280px-N%C3%BAi_B%C3%A0_%C4%90en.jpg',
                caption: 'Mây trắng bao phủ đỉnh núi thiêng'
            }
        ]
        
        function openGallery() {
            showLightbox(0)
        }
        
        let currentIndex = 0
        function showLightbox(index) {
            currentIndex = index
            const lightbox = document.getElementById('lightbox')
            const img = document.getElementById('lightbox-image')
            const caption = document.getElementById('lightbox-caption')
            
            img.src = galleryImages[index].src
            caption.textContent = galleryImages[index].caption
            lightbox.classList.remove('hidden')
            lightbox.classList.add('flex')
        }
        
        function hideLightbox() {
            const lightbox = document.getElementById('lightbox')
            lightbox.classList.add('hidden')
            lightbox.classList.remove('flex')
        }
        
        // Facts modal
        function showFactsModal() {
            document.getElementById('facts-modal').classList.remove('hidden')
            document.getElementById('facts-modal').classList.add('flex')
        }
        
        function hideFactsModal() {
            const modal = document.getElementById('facts-modal')
            modal.classList.add('hidden')
            modal.classList.remove('flex')
        }
        
        // Share modal
        function showShareModal() {
            document.getElementById('share-modal').classList.remove('hidden')
            document.getElementById('share-modal').classList.add('flex')
        }
        
        function hideShareModal() {
            const modal = document.getElementById('share-modal')
            modal.classList.add('hidden')
            modal.classList.remove('flex')
        }
        
        function fakeShare(platform) {
            hideShareModal()
            setTimeout(() => {
                alert(`Đã chia sẻ thành công qua ${platform.toUpperCase()}! Cảm ơn bạn đã lan tỏa vẻ đẹp Núi Bà Đen ❤️`)
            }, 400)
        }
        
        // Temple info modal
        function showTempleInfo() {
            alert('🛕 Linh Sơn Thánh Mẫu – Đền thờ Bà Đen trên đỉnh núi. Nơi linh thiêng nhất Tây Ninh. Bạn có thể ghé thăm bằng cáp treo!')
        }
        
        // Weather simulation
        function toggleWeather() {
            const icon = document.getElementById('weather-icon')
            const text = document.getElementById('weather-text')
            
            const states = [
                { icon: '⛅', temp: '26°C • Tây Ninh' },
                { icon: '🌫️', temp: '22°C • Có mây trên đỉnh' },
                { icon: '🌧️', temp: '24°C • Mưa nhẹ' }
            ]
            
            let random = states[Math.floor(Math.random() * states.length)]
            icon.textContent = random.icon
            text.textContent = random.temp
        }
        
        // Mobile menu
        function toggleMobileMenu() {
            const menu = document.getElementById('mobile-menu')
            menu.classList.toggle('hidden')
        }
        
        // Khởi động trang
        window.onload = function() {
            initializeTailwind()
            console.log('%c✅ Website Núi Bà Đen Tây Ninh đã sẵn sàng! Tất cả hình ảnh đều là hình Núi Bà Đen. Các khung tương tác đầy đủ.', 'color:#f5d300; font-weight:bold')
            
            // Keyboard shortcut demo (ẩn)
            console.log('Nhấn phím "M" để mở modal facts nhanh')
            document.addEventListener('keydown', function(e) {
                if (e.key === 'm' || e.key === 'M') {
                    showFactsModal()
                }
            })
        }
    </script>
</body>
</html>
