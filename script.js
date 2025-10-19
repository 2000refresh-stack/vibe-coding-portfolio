// DOM이 로드된 후 실행
document.addEventListener('DOMContentLoaded', function() {
    
    // 모바일 메뉴 토글 기능
    const mobileMenuToggle = document.querySelector('.mobile-menu-toggle');
    const navMenu = document.querySelector('.nav-menu');
    
    if (mobileMenuToggle && navMenu) {
        mobileMenuToggle.addEventListener('click', function() {
            // 햄버거 메뉴 애니메이션
            mobileMenuToggle.classList.toggle('active');
            // 네비게이션 메뉴 표시/숨김
            navMenu.classList.toggle('active');
        });
        
        // 메뉴 링크 클릭 시 모바일 메뉴 닫기
        const navLinks = document.querySelectorAll('.nav-menu a');
        navLinks.forEach(link => {
            link.addEventListener('click', function() {
                mobileMenuToggle.classList.remove('active');
                navMenu.classList.remove('active');
            });
        });
    }
    
    // 스크롤 시 헤더 투명도 조절
    const header = document.querySelector('.header');
    let lastScrollTop = 0;
    
    window.addEventListener('scroll', function() {
        const scrollTop = window.pageYOffset || document.documentElement.scrollTop;
        
        // 스크롤 다운 시 헤더 투명도 증가
        if (scrollTop > lastScrollTop && scrollTop > 100) {
            header.style.backgroundColor = 'rgba(107, 124, 50, 0.95)';
        } else {
            header.style.backgroundColor = '#6B7C32';
        }
        
        lastScrollTop = scrollTop;
    });
    
    // 갤러리 이미지 호버 효과 강화
    const galleryImages = document.querySelectorAll('.gallery-image');
    
    galleryImages.forEach(image => {
        image.addEventListener('mouseenter', function() {
            // 호버 시 약간의 그림자 효과 추가
            this.style.boxShadow = '0 8px 25px rgba(0,0,0,0.15)';
        });
        
        image.addEventListener('mouseleave', function() {
            // 마우스가 벗어나면 그림자 제거
            this.style.boxShadow = 'none';
        });
    });
    
    // 부드러운 스크롤 애니메이션
    const smoothScrollLinks = document.querySelectorAll('a[href^="#"]');
    
    smoothScrollLinks.forEach(link => {
        link.addEventListener('click', function(e) {
            e.preventDefault();
            
            const targetId = this.getAttribute('href');
            const targetElement = document.querySelector(targetId);
            
            if (targetElement) {
                const headerHeight = header.offsetHeight;
                const targetPosition = targetElement.offsetTop - headerHeight;
                
                window.scrollTo({
                    top: targetPosition,
                    behavior: 'smooth'
                });
            }
        });
    });
    
    // 스크롤 애니메이션 (Intersection Observer 사용)
    const observerOptions = {
        threshold: 0.1,
        rootMargin: '0px 0px -50px 0px'
    };
    
    const observer = new IntersectionObserver(function(entries) {
        entries.forEach(entry => {
            if (entry.isIntersecting) {
                entry.target.style.opacity = '1';
                entry.target.style.transform = 'translateY(0)';
            }
        });
    }, observerOptions);
    
    // 애니메이션할 요소들 관찰
    const animatedElements = document.querySelectorAll('.hero-section, .shop-section, .gallery-section');
    animatedElements.forEach(element => {
        element.style.opacity = '0';
        element.style.transform = 'translateY(30px)';
        element.style.transition = 'opacity 0.8s ease, transform 0.8s ease';
        observer.observe(element);
    });
    
    // VAPOR 텍스트 타이핑 효과
    const vaporLetters = document.querySelectorAll('.vapor-letter');
    if (vaporLetters.length > 0) {
        vaporLetters.forEach((letter, index) => {
            letter.style.opacity = '0';
            letter.style.transform = 'translateY(20px)';
            
            setTimeout(() => {
                letter.style.transition = 'opacity 0.5s ease, transform 0.5s ease';
                letter.style.opacity = '1';
                letter.style.transform = 'translateY(0)';
            }, index * 200); // 각 글자마다 0.2초씩 지연
        });
    }
    
    // 갤러리 이미지 클릭 시 확대 효과
    galleryImages.forEach(image => {
        image.addEventListener('click', function() {
            // 클릭된 이미지에 확대 클래스 추가
            this.classList.toggle('enlarged');
            
            // 다른 이미지들의 확대 효과 제거
            galleryImages.forEach(otherImage => {
                if (otherImage !== this) {
                    otherImage.classList.remove('enlarged');
                }
            });
        });
    });
    
    // 윈도우 리사이즈 시 모바일 메뉴 상태 초기화
    window.addEventListener('resize', function() {
        if (window.innerWidth > 768) {
            mobileMenuToggle.classList.remove('active');
            navMenu.classList.remove('active');
        }
    });
    
    // 페이지 로드 완료 후 초기 애니메이션 실행
    window.addEventListener('load', function() {
        // 로딩 완료 후 전체 페이지 페이드인
        document.body.style.opacity = '0';
        document.body.style.transition = 'opacity 0.5s ease';
        
        setTimeout(() => {
            document.body.style.opacity = '1';
        }, 100);
    });
    
    // 키보드 접근성 개선
    document.addEventListener('keydown', function(e) {
        // ESC 키로 모바일 메뉴 닫기
        if (e.key === 'Escape') {
            mobileMenuToggle.classList.remove('active');
            navMenu.classList.remove('active');
        }
    });
    
    // 갤러리 이미지에 포커스 가능하도록 설정
    galleryImages.forEach(image => {
        image.setAttribute('tabindex', '0');
        image.setAttribute('role', 'button');
        image.setAttribute('aria-label', '갤러리 이미지 확대');
        
        image.addEventListener('keydown', function(e) {
            if (e.key === 'Enter' || e.key === ' ') {
                e.preventDefault();
                this.click();
            }
        });
    });
    
    console.log('패션 웹사이트가 성공적으로 로드되었습니다!');
});
