// Enhanced Professional JavaScript
$(document).ready(function() {
    // Initialize all components
    initializeApp();
    
    function initializeApp() {
        hideLoadingScreen();
        initializeScrollEffects();
        initializeAnimations();
        initializeFAB();
        initializeUserMenu();
        initializeCounters();
        initializeCart();
        initializeNewsletter();
        initializeModal();
        initializeMobileMenu();
    }
    
    // Hide loading screen
    function hideLoadingScreen() {
        setTimeout(() => {
            $('#loading-screen').addClass('hidden');
        }, 1000);
    }
    
    // Scroll effects
    function initializeScrollEffects() {
        $(window).scroll(function() {
            const scrollTop = $(this).scrollTop();
            
            // Header scroll effect
            if (scrollTop > 100) {
                $('.header').addClass('scrolled');
            } else {
                $('.header').removeClass('scrolled');
            }
            
            // Parallax effect for hero
            const parallaxSpeed = 0.5;
            $('.hero-bg').css('transform', `translateY(${scrollTop * parallaxSpeed}px)`);
            
            // Animate elements on scroll
            animateOnScroll();
        });
    }
    
    // Animate elements when they come into view
    function animateOnScroll() {
        $('[data-aos]').each(function() {
            const element = $(this);
            const elementTop = element.offset().top;
            const elementBottom = elementTop + element.outerHeight();
            const viewportTop = $(window).scrollTop();
            const viewportBottom = viewportTop + $(window).height();
            
            if (elementBottom > viewportTop && elementTop < viewportBottom) {
                element.addClass('aos-animate');
            }
        });
    }
    
    // Initialize animations
    function initializeAnimations() {
        // Stagger animation for product cards
        $('.product-card').each(function(index) {
            $(this).css('animation-delay', `${index * 0.1}s`);
        });
        
        // Hover effects for buttons
        $('.btn').hover(
            function() {
                $(this).addClass('hover-effect');
            },
            function() {
                $(this).removeClass('hover-effect');
            }
        );
    }
    
    // Floating Action Button
    function initializeFAB() {
        $('#mainFab').click(function() {
            $('.fab-container').toggleClass('active');
            const icon = $(this).find('i');
            if ($('.fab-container').hasClass('active')) {
                icon.removeClass('fa-plus').addClass('fa-times');
            } else {
                icon.removeClass('fa-times').addClass('fa-plus');
            }
        });
        
        // Close FAB when clicking outside
        $(document).click(function(e) {
            if (!$(e.target).closest('.fab-container').length) {
                $('.fab-container').removeClass('active');
                $('#mainFab i').removeClass('fa-times').addClass('fa-plus');
            }
        });
    }
    
    // User menu dropdown
    function initializeUserMenu() {
        $('#userBtn').click(function(e) {
            e.stopPropagation();
            $('#userDropdown').toggleClass('active');
        });
        
        $(document).click(function(e) {
            if (!$(e.target).closest('.user-menu').length) {
                $('#userDropdown').removeClass('active');
            }
        });
    }
    
    // Animated counters
    function initializeCounters() {
        let countersAnimated = false;
        
        $(window).scroll(function() {
            if (!countersAnimated && isElementInViewport($('.hero-stats'))) {
                animateCounters();
                countersAnimated = true;
            }
        });
    }
    
    function animateCounters() {
        $('.stat-number').each(function() {
            const target = parseInt($(this).data('count'));
            const element = $(this);
            let current = 0;
            const increment = target / 50;
            
            const timer = setInterval(() => {
                current += increment;
                if (current >= target) {
                    current = target;
                    clearInterval(timer);
                }
                element.text(Math.floor(current));
            }, 30);
        });
    }
    
    // Cart functionality
    function initializeCart() {
        loadCartCount();
        
        // Auto-refresh cart count every 30 seconds
        setInterval(loadCartCount, 30000);
    }
    
    function loadCartCount() {
        $.get('cart?action=count')
            .done(function(response) {
                const count = response.cartCount || 0;
                updateCartCount(count);
            })
            .fail(function() {
                // User not logged in or error
                updateCartCount(0);
            });
    }
    
    function updateCartCount(count) {
        $('#cartCount, #cartBadge').text(count);
        if (count > 0) {
            $('#cartCount, #cartBadge').show();
        } else {
            $('#cartCount, #cartBadge').hide();
        }
    }
    
    // Newsletter subscription
    function initializeNewsletter() {
        $('#newsletterForm').submit(function(e) {
            e.preventDefault();
            const email = $(this).find('input[type="email"]').val();
            const button = $(this).find('button');
            const originalText = button.html();
            
            button.html('<i class="fas fa-spinner fa-spin"></i> Subscribing...');
            button.prop('disabled', true);
            
            // Simulate API call
            setTimeout(() => {
                showNotification('Thank you for subscribing!', 'success');
                $(this).find('input[type="email"]').val('');
                button.html(originalText);
                button.prop('disabled', false);
            }, 2000);
        });
    }
    
    // Modal functionality
    function initializeModal() {
        $('#closeModal').click(function() {
            $('#quickViewModal').removeClass('active');
        });
        
        $('#quickViewModal').click(function(e) {
            if (e.target === this) {
                $(this).removeClass('active');
            }
        });
        
        // Escape key to close modal
        $(document).keyup(function(e) {
            if (e.keyCode === 27) {
                $('#quickViewModal').removeClass('active');
            }
        });
    }
    
    // Mobile menu
    function initializeMobileMenu() {
        $('#mobileMenuBtn').click(function() {
            $(this).toggleClass('active');
            $('#navMenu').toggleClass('active');
        });
    }
    
    // Utility functions
    function isElementInViewport(element) {
        const elementTop = element.offset().top;
        const elementBottom = elementTop + element.outerHeight();
        const viewportTop = $(window).scrollTop();
        const viewportBottom = viewportTop + $(window).height();
        
        return elementBottom > viewportTop && elementTop < viewportBottom;
    }
    
    function showNotification(message, type = 'info') {
        const notification = $(`
            <div class="notification notification-${type}">
                <i class="fas fa-${type === 'success' ? 'check' : 'info'}-circle"></i>
                <span>${message}</span>
            </div>
        `);
        
        $('body').append(notification);
        
        setTimeout(() => {
            notification.addClass('show');
        }, 100);
        
        setTimeout(() => {
            notification.removeClass('show');
            setTimeout(() => {
                notification.remove();
            }, 300);
        }, 3000);
    }
    
    // Smooth scrolling for anchor links
    $('a[href^="#"]').click(function(e) {
        e.preventDefault();
        const target = $($(this).attr('href'));
        if (target.length) {
            $('html, body').animate({
                scrollTop: target.offset().top - 100
            }, 800);
        }
    });
    
    // Watch video button
    $('#watchVideoBtn').click(function() {
        showNotification('Video demo coming soon!', 'info');
    });
});

// Global functions
function addToCart(productId) {
    const button = $(event.target);
    const originalText = button.html();
    
    button.html('<i class="fas fa-spinner fa-spin"></i> Adding...');
    button.prop('disabled', true);
    
    $.post('cart', {
        action: 'add',
        productId: productId,
        quantity: 1
    })
    .done(function(response) {
        if (response.success) {
            updateCartCount(response.cartCount);
            showNotification('Product added to cart!', 'success');
            
            // Add visual feedback
            button.html('<i class="fas fa-check"></i> Added!');
            button.addClass('btn-success');
            
            setTimeout(() => {
                button.html(originalText);
                button.removeClass('btn-success');
                button.prop('disabled', false);
            }, 2000);
        } else {
            showNotification('Error adding product to cart', 'error');
            button.html(originalText);
            button.prop('disabled', false);
        }
    })
    .fail(function() {
        showNotification('Please login to add items to cart', 'info');
        setTimeout(() => {
            window.location.href = 'login.jsp';
        }, 1500);
        
        button.html(originalText);
        button.prop('disabled', false);
    });
}

function quickView(productId) {
    $('#modalBody').html('<div class="loading-spinner"><i class="fas fa-spinner fa-spin"></i> Loading...</div>');
    $('#quickViewModal').addClass('active');
    
    // Load product details via AJAX
    $.get(`product-details.jsp?id=${productId}`)
        .done(function(response) {
            // Extract product info from response
            const productInfo = $(response).find('.product-detail').html();
            $('#modalBody').html(productInfo);
        })
        .fail(function() {
            $('#modalBody').html('<div class="error-message">Error loading product details</div>');
        });
}

function updateCartCount(count) {
    $('#cartCount, #cartBadge').text(count);
    if (count > 0) {
        $('#cartCount, #cartBadge').show();
        
        // Add bounce animation
        $('#cartCount, #cartBadge').addClass('bounce');
        setTimeout(() => {
            $('#cartCount, #cartBadge').removeClass('bounce');
        }, 600);
    } else {
        $('#cartCount, #cartBadge').hide();
    }
}

function showNotification(message, type = 'info') {
    // Remove existing notifications
    $('.notification').remove();
    
    const icons = {
        success: 'check-circle',
        error: 'exclamation-circle',
        info: 'info-circle',
        warning: 'exclamation-triangle'
    };
    
    const colors = {
        success: '#10B981',
        error: '#EF4444',
        info: '#3B82F6',
        warning: '#F59E0B'
    };
    
    const notification = $(`
        <div class="notification" style="
            position: fixed;
            top: 20px;
            right: 20px;
            background: white;
            color: ${colors[type]};
            padding: 1rem 1.5rem;
            border-radius: 10px;
            box-shadow: 0 10px 25px rgba(0,0,0,0.1);
            display: flex;
            align-items: center;
            gap: 0.5rem;
            z-index: 10001;
            transform: translateX(100%);
            transition: transform 0.3s ease;
            border-left: 4px solid ${colors[type]};
        ">
            <i class="fas fa-${icons[type]}" style="color: ${colors[type]};"></i>
            <span>${message}</span>
        </div>
    `);
    
    $('body').append(notification);
    
    setTimeout(() => {
        notification.css('transform', 'translateX(0)');
    }, 100);
    
    setTimeout(() => {
        notification.css('transform', 'translateX(100%)');
        setTimeout(() => {
            notification.remove();
        }, 300);
    }, 3000);
}
