/**
 * 湖南华讯博视科技公司网站交互脚本
 */

// DOM加载完成后执行
document.addEventListener('DOMContentLoaded', function() {
    // 初始化所有功能
    initNavigation();
    initScrollSpy();
    initMobileMenu();
    initAnimations();
    initContactForm();
});

/**
 * 初始化导航栏功能
 */
function initNavigation() {
    const navLinks = document.querySelectorAll('.nav-link');
    const mobileMenuBtn = document.querySelector('.mobile-menu-btn');
    const navLinksContainer = document.querySelector('.nav-links');
    
    // 导航链接点击事件
    navLinks.forEach(link => {
        link.addEventListener('click', function(e) {
            e.preventDefault();
            
            const targetId = this.getAttribute('href');
            if (targetId === '#') return;
            
            const targetElement = document.querySelector(targetId);
            if (targetElement) {
                // 平滑滚动到目标位置
                window.scrollTo({
                    top: targetElement.offsetTop - 80,
                    behavior: 'smooth'
                });
                
                // 更新活动链接
                navLinks.forEach(link => link.classList.remove('active'));
                this.classList.add('active');
                
                // 在移动设备上关闭菜单
                if (window.innerWidth <= 768) {
                    navLinksContainer.style.display = 'none';
                }
            }
        });
    });
    
    // 移动菜单按钮点击事件
    if (mobileMenuBtn) {
        mobileMenuBtn.addEventListener('click', function() {
            if (navLinksContainer.style.display === 'flex') {
                navLinksContainer.style.display = 'none';
                this.innerHTML = '<i class="fas fa-bars"></i>';
            } else {
                navLinksContainer.style.display = 'flex';
                navLinksContainer.style.flexDirection = 'column';
                navLinksContainer.style.position = 'absolute';
                navLinksContainer.style.top = '100%';
                navLinksContainer.style.left = '0';
                navLinksContainer.style.right = '0';
                navLinksContainer.style.backgroundColor = 'rgba(18, 18, 18, 0.98)';
                navLinksContainer.style.padding = '1rem';
                navLinksContainer.style.gap = '0.5rem';
                this.innerHTML = '<i class="fas fa-times"></i>';
            }
        });
    }
}

/**
 * 初始化滚动监听
 */
function initScrollSpy() {
    const sections = document.querySelectorAll('section[id]');
    const navLinks = document.querySelectorAll('.nav-link');
    
    // 监听滚动事件
    window.addEventListener('scroll', function() {
        let current = '';
        const scrollPosition = window.scrollY + 100;
        
        // 找到当前滚动位置对应的章节
        sections.forEach(section => {
            const sectionTop = section.offsetTop;
            const sectionHeight = section.clientHeight;
            
            if (scrollPosition >= sectionTop && scrollPosition < sectionTop + sectionHeight) {
                current = section.getAttribute('id');
            }
        });
        
        // 更新活动导航链接
        navLinks.forEach(link => {
            link.classList.remove('active');
            if (link.getAttribute('href') === `#${current}`) {
                link.classList.add('active');
            }
        });
    });
}

/**
 * 初始化移动菜单
 */
function initMobileMenu() {
    // 监听窗口大小变化
    window.addEventListener('resize', function() {
        const navLinksContainer = document.querySelector('.nav-links');
        const mobileMenuBtn = document.querySelector('.mobile-menu-btn');
        
        if (window.innerWidth > 768) {
            // 桌面设备显示导航链接
            navLinksContainer.style.display = 'flex';
            navLinksContainer.style.flexDirection = 'row';
            navLinksContainer.style.position = 'static';
            navLinksContainer.style.backgroundColor = 'transparent';
            navLinksContainer.style.padding = '0';
            mobileMenuBtn.innerHTML = '<i class="fas fa-bars"></i>';
        } else {
            // 移动设备隐藏导航链接
            navLinksContainer.style.display = 'none';
        }
    });
}

/**
 * 初始化动画效果
 */
function initAnimations() {
    // 使用Intersection Observer实现滚动动画
    const observerOptions = {
        root: null,
        rootMargin: '0px',
        threshold: 0.1
    };
    
    const observer = new IntersectionObserver((entries) => {
        entries.forEach(entry => {
            if (entry.isIntersecting) {
                entry.target.classList.add('animate-in');
            }
        });
    }, observerOptions);
    
    // 观察需要动画的元素
    const animateElements = document.querySelectorAll('.tech-card, .product-category, .contact-item');
    animateElements.forEach(element => {
        element.classList.add('animate-on-scroll');
        observer.observe(element);
    });
    
    // 添加动画CSS类
    const style = document.createElement('style');
    style.textContent = `
        .animate-on-scroll {
            opacity: 0;
            transform: translateY(30px);
            transition: opacity 0.6s ease, transform 0.6s ease;
        }
        
        .animate-on-scroll.animate-in {
            opacity: 1;
            transform: translateY(0);
        }
        
        /* 为技术网格添加动画 */
        .grid-item {
            animation: pulse 3s infinite alternate ease-in-out;
        }
        
        @keyframes pulse {
            0% {
                opacity: 0.3;
                transform: scale(0.95);
                box-shadow: 0 0 10px rgba(10, 132, 255, 0.3);
            }
            100% {
                opacity: 0.7;
                transform: scale(1);
                box-shadow: 0 0 20px rgba(10, 132, 255, 0.5);
            }
        }
    `;
    document.head.appendChild(style);
}

/**
 * 初始化联系表单功能
 */
function initContactForm() {
    // 这里可以添加联系表单的JavaScript逻辑
    // 由于HTML中没有表单，暂时留空备用
    
    // 示例：添加联系信息点击效果
    const contactItems = document.querySelectorAll('.contact-item');
    contactItems.forEach(item => {
        item.addEventListener('click', function() {
            const text = this.querySelector('.contact-text').textContent;
            
            // 如果点击的是电话号码，可以自动拨号
            if (text.includes('0736') || text.includes('139')) {
                const phoneNumber = text.split('/')[0].trim();
                // 在实际项目中，这里可以添加拨打号码的逻辑
                console.log(`拨打号码: ${phoneNumber}`);
            }
        });
    });
}

/**
 * 添加页面加载动画
 */
window.addEventListener('load', function() {
    // 添加页面加载完成动画
    document.body.classList.add('page-loaded');
    
    // 添加页面加载CSS
    const loadStyle = document.createElement('style');
    loadStyle.textContent = `
        .page-loaded .hero-title,
        .page-loaded .hero-subtitle,
        .page-loaded .hero-actions {
            animation: fadeInUp 0.8s ease-out forwards;
        }
        
        .page-loaded .hero-title { animation-delay: 0.2s; }
        .page-loaded .hero-subtitle { animation-delay: 0.4s; }
        .page-loaded .hero-actions { animation-delay: 0.6s; }
        
        @keyframes fadeInUp {
            from {
                opacity: 0;
                transform: translateY(30px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }
    `;
    document.head.appendChild(loadStyle);
});

/**
 * 添加页面滚动效果增强
 */
window.addEventListener('scroll', function() {
    const navbar = document.querySelector('.navbar');
    const hero = document.querySelector('.hero');
    
    if (window.scrollY > 50) {
        navbar.style.backdropFilter = 'blur(20px)';
        navbar.style.backgroundColor = 'rgba(18, 18, 18, 0.98)';
        navbar.style.boxShadow = '0 4px 20px rgba(0, 0, 0, 0.3)';
    } else {
        navbar.style.backdropFilter = 'blur(10px)';
        navbar.style.backgroundColor = 'rgba(18, 18, 18, 0.95)';
        navbar.style.boxShadow = 'none';
    }
    
    // 英雄区域视差效果
    if (hero) {
        const scrolled = window.scrollY;
        const rate = scrolled * -0.5;
        hero.style.transform = `translateY(${rate}px)`;
    }
});

/**
 * 工具函数：防抖
 */
function debounce(func, wait = 20, immediate = true) {
    let timeout;
    return function() {
        const context = this, args = arguments;
        const later = function() {
            timeout = null;
            if (!immediate) func.apply(context, args);
        };
        const callNow = immediate && !timeout;
        clearTimeout(timeout);
        timeout = setTimeout(later, wait);
        if (callNow) func.apply(context, args);
    };
}

// 添加控制台欢迎信息
console.log('%c湖南华讯博视科技发展有限责任公司%c\n专注烟草检测技术，服务中国烟草智造', 
    'color: #0a84ff; font-size: 18px; font-weight: bold;', 
    'color: #00c6ff; font-size: 14px;');