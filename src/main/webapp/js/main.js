/**
 * Home Appliances E-Commerce Website - Main JavaScript File
 * Features: Form Validation, AJAX Cart Operations, Search/Filter, Smooth Interactions
 * Dependencies: jQuery 3.6.0+
 * Author: Home Appliances Team
 * Version: 1.0
 */

$(document).ready(function() {
    
    // Initialize all page functionality when DOM is ready
    initializePage();
    
    /**
     * Initialize all page components and event handlers
     */
    function initializePage() {
        updateCartCount();
        setupFormValidation();
        setupAjaxCart();
        setupSearch();
        setupSmoothInteractions();
    }
    
    /* ===== AJAX CART FUNCTIONALITY ===== */
    /**
     * Setup AJAX-powered cart operations (add, update, remove)
     * Provides smooth user experience without page reloads
     */
    function setupAjaxCart() {
        // Add to cart with loading state and user feedback
        $(document).on('click', '.add-to-cart', function(e) {
            e.preventDefault();
            var $btn = $(this);
            var productId = $btn.data('product-id');
            var quantity = $('#quantity').val() || 1;
            
            // Show loading state to user
            $btn.addClass('loading').text('Adding...');
            
            // AJAX request to add item to cart
            $.ajax({
                url: 'cart',
                method: 'POST',
                data: {
                    action: 'add',
                    productId: productId,
                    quantity: quantity
                },
                success: function(response) {
                    showMessage('Product added to cart!', 'success');
                    updateCartCount();
                    // Provide visual feedback
                    $btn.removeClass('loading').text('Added!');
                    setTimeout(function() {
                        $btn.text('Add to Cart');
                    }, 2000);
                },
                error: function() {
                    showMessage('Error adding product to cart', 'error');
                    $btn.removeClass('loading').text('Add to Cart');
                }
            });
        });
        
        // Update cart quantity with AJAX
        $(document).on('click', '.update-quantity', function() {
            var $btn = $(this);
            var cartItem = $btn.closest('.cart-item');
            var productId = cartItem.data('product-id');
            var quantity = cartItem.find('.quantity-input').val();
            
            $btn.addClass('loading').text('Updating...');
            
            $.ajax({
                url: 'cart-action',
                method: 'POST',
                data: {
                    action: 'update',
                    productId: productId,
                    quantity: quantity
                },
                success: function() {
                    showMessage('Cart updated!', 'success');
                    // Reload page after brief delay to show updated totals
                    setTimeout(function() {
                        location.reload();
                    }, 1000);
                },
                error: function() {
                    showMessage('Failed to update cart', 'error');
                    $btn.removeClass('loading').text('Update');
                }
            });
        });
        
        // Remove item from cart with confirmation
        $(document).on('click', '.remove-item', function() {
            var $btn = $(this);
            var cartItem = $btn.closest('.cart-item');
            var productId = cartItem.data('product-id');
            
            // Confirm removal with user
            if (confirm('Remove this item from cart?')) {
                $btn.addClass('loading').text('Removing...');
                
                $.ajax({
                    url: 'cart',
                    method: 'POST',
                    data: {
                        action: 'remove',
                        productId: productId
                    },
                    success: function() {
                        // Smooth fade out animation
                        cartItem.fadeOut(300, function() {
                            $(this).remove();
                            updateCartCount();
                            showMessage('Item removed from cart', 'success');
                        });
                    },
                    error: function() {
                        showMessage('Failed to remove item', 'error');
                        $btn.removeClass('loading').text('Remove');
                    }
                });
            }
        });
    }
    
    /* ===== FORM VALIDATION ===== */
    /**
     * Setup comprehensive form validation for registration, login, and checkout
     * Includes real-time validation and user feedback
     */
    function setupFormValidation() {
        // Registration form validation
        $('#registration-form, form[action="user"]').submit(function(e) {
            if (!validateRegistrationForm($(this))) {
                e.preventDefault();
            }
        });
        
        // Login form validation - DISABLED FOR TESTING
        /*$('#login-form, form[action="user"][method="post"]').submit(function(e) {
            if (!validateLoginForm($(this))) {
                e.preventDefault();
            }
        });*/
        
        // Checkout form validation
        $('#checkout-form').submit(function(e) {
            if (!validateCheckoutForm($(this))) {
                e.preventDefault();
            }
        });
        
        // Real-time validation on field blur
        $('input[required]').blur(function() {
            validateField($(this));
        });
        
        // Password confirmation validation
        $('input[name="confirmPassword"]').keyup(function() {
            var password = $('input[name="password"]').val();
            var confirmPassword = $(this).val();
            
            if (confirmPassword && password !== confirmPassword) {
                $(this).addClass('error');
                showFieldError($(this), 'Passwords do not match');
            } else {
                $(this).removeClass('error');
                hideFieldError($(this));
            }
        });
        
        // Email format validation
        $('input[type="email"]').blur(function() {
            var email = $(this).val();
            var emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
            
            if (email && !emailRegex.test(email)) {
                $(this).addClass('error');
                showFieldError($(this), 'Please enter a valid email address');
            } else {
                $(this).removeClass('error');
                hideFieldError($(this));
            }
        });
    }
    
    /**
     * Validate registration form with password matching
     */
    function validateRegistrationForm($form) {
        var isValid = true;
        var requiredFields = $form.find('input[required]');
        
        // Check all required fields
        requiredFields.each(function() {
            if (!validateField($(this))) {
                isValid = false;
            }
        });
        
        // Check password confirmation match
        var password = $form.find('input[name="password"]').val();
        var confirmPassword = $form.find('input[name="confirmPassword"]').val();
        
        if (password !== confirmPassword) {
            showMessage('Passwords do not match', 'error');
            isValid = false;
        }
        
        return isValid;
    }
    
    /**
     * Validate login form for required fields
     */
    function validateLoginForm($form) {
        var username = $form.find('input[name="username"]').val();
        var password = $form.find('input[name="password"]').val();
        
        if (!username || !password) {
            showMessage('Please fill in all fields', 'error');
            return false;
        }
        
        return true;
    }
    
    /**
     * Validate checkout form including payment information
     */
    function validateCheckoutForm($form) {
        var isValid = true;
        var requiredFields = $form.find('input[required], textarea[required]');
        
        // Validate all required fields
        requiredFields.each(function() {
            if (!validateField($(this))) {
                isValid = false;
            }
        });
        
        // Validate card number (16 digits)
        var cardNumber = $form.find('input[name="cardNumber"]').val().replace(/\s/g, '');
        if (cardNumber.length !== 16 || !/^\d+$/.test(cardNumber)) {
            showMessage('Please enter a valid 16-digit card number', 'error');
            isValid = false;
        }
        
        // Validate expiry date format (MM/YY)
        var expiry = $form.find('input[name="expiryDate"]').val();
        if (!/^\d{2}\/\d{2}$/.test(expiry)) {
            showMessage('Please enter expiry date in MM/YY format', 'error');
            isValid = false;
        }
        
        // Validate CVV (3 digits)
        var cvv = $form.find('input[name="cvv"]').val();
        if (cvv.length !== 3 || !/^\d+$/.test(cvv)) {
            showMessage('Please enter a valid 3-digit CVV', 'error');
            isValid = false;
        }
        
        return isValid;
    }
    
    /**
     * Validate individual form field
     */
    function validateField($field) {
        var value = $field.val().trim();
        var isValid = true;
        
        if ($field.prop('required') && !value) {
            $field.addClass('error');
            showFieldError($field, 'This field is required');
            isValid = false;
        } else {
            $field.removeClass('error');
            hideFieldError($field);
        }
        
        return isValid;
    }
    
    /**
     * Show field-specific error message
     */
    function showFieldError($field, message) {
        var $error = $field.siblings('.field-error');
        if ($error.length === 0) {
            $error = $('<div class="field-error" style="color: #e74c3c; font-size: 0.85rem; margin-top: 0.3rem;"></div>');
            $field.after($error);
        }
        $error.text(message);
    }
    
    /**
     * Hide field-specific error message
     */
    function hideFieldError($field) {
        $field.siblings('.field-error').remove();
    }
    
    /* ===== SEARCH AND FILTER FUNCTIONALITY ===== */
    /**
     * Setup live search and category filtering for products
     */
    function setupSearch() {
        // Real-time product search
        $('#search-input').keyup(function() {
            var searchTerm = $(this).val().toLowerCase();
            filterProducts(searchTerm, $('#category-filter').val());
        });
        
        // Category-based filtering
        $('#category-filter').change(function() {
            var category = $(this).val();
            filterProducts($('#search-input').val().toLowerCase(), category);
        });
    }
    
    /**
     * Filter products based on search term and category
     */
    function filterProducts(searchTerm, category) {
        $('.product-card').each(function() {
            var $card = $(this);
            var productName = $card.find('h3').text().toLowerCase();
            var productDesc = $card.find('p').first().text().toLowerCase();
            var productCategory = $card.find('.category').text() || $card.find('p:contains("Category:")').text();
            
            // Check if product matches search criteria
            var matchesSearch = !searchTerm || productName.includes(searchTerm) || productDesc.includes(searchTerm);
            var matchesCategory = !category || productCategory.toLowerCase().includes(category.toLowerCase());
            
            // Show/hide product with smooth animation
            if (matchesSearch && matchesCategory) {
                $card.fadeIn(300);
            } else {
                $card.fadeOut(300);
            }
        });
    }
    
    /* ===== SMOOTH INTERACTIONS ===== */
    /**
     * Setup smooth page interactions and animations for student learning
     */
    function setupSmoothInteractions() {
        // Page loading animation
        $('body').addClass('loaded');
        
        // Smooth scroll for anchor links
        $('a[href^="#"]').click(function(e) {
            e.preventDefault();
            var target = $($(this).attr('href'));
            if (target.length) {
                $('html, body').animate({
                    scrollTop: target.offset().top - 100
                }, 500);
            }
        });
        
        // Loading states for form submissions (educational)
        $('form').submit(function() {
            var $form = $(this);
            var $submitBtn = $form.find('button[type="submit"], input[type="submit"]');
            
            // Add loading class for visual feedback
            $submitBtn.addClass('loading').prop('disabled', true);
            
            // Reset button state after timeout (for demo purposes)
            setTimeout(function() {
                $submitBtn.removeClass('loading').prop('disabled', false);
            }, 3000);
        });
        
        // Credit card number formatting (educational example)
        $(document).on('input', 'input[name="cardNumber"]', function() {
            var value = $(this).val().replace(/\s/g, '').replace(/[^0-9]/gi, '');
            var formattedValue = value.match(/.{1,4}/g)?.join(' ') || value;
            $(this).val(formattedValue);
        });
        
        // Expiry date formatting (MM/YY)
        $(document).on('input', 'input[name="expiryDate"]', function() {
            var value = $(this).val().replace(/\D/g, '');
            if (value.length >= 2) {
                value = value.substring(0, 2) + '/' + value.substring(2, 4);
            }
            $(this).val(value);
        });
        
        // CVV input restriction (numbers only, max 3 digits)
        $(document).on('input', 'input[name="cvv"]', function() {
            var value = $(this).val().replace(/[^0-9]/g, '');
            $(this).val(value.substring(0, 3));
        });
        
        // Product card animations on scroll (modern effect)
        $(window).scroll(function() {
            $('.product-card').each(function() {
                var elementTop = $(this).offset().top;
                var elementBottom = elementTop + $(this).outerHeight();
                var viewportTop = $(window).scrollTop();
                var viewportBottom = viewportTop + $(window).height();
                
                if (elementBottom > viewportTop && elementTop < viewportBottom) {
                    $(this).addClass('in-view');
                }
            });
        });
    }
    
    /* ===== UTILITY FUNCTIONS ===== */
    /**
     * Update cart count in navigation header
     */
    function updateCartCount() {
        $.ajax({
            url: 'cart',
            method: 'GET',
            data: { action: 'count' },
            success: function(data) {
                $('#cart-count').text(data.trim() || '0');
            },
            error: function() {
                $('#cart-count').text('0');
            }
        });
    }
    
    /**
     * Show user feedback messages with auto-hide
     */
    function showMessage(message, type) {
        var $message = $('<div class="message ' + type + '">' + message + '</div>');
        $('main').prepend($message);
        
        // Auto-hide message after 3 seconds
        setTimeout(function() {
            $message.fadeOut(300, function() {
                $(this).remove();
            });
        }, 3000);
    }
    
    /**
     * Handle image loading errors with fallback
     */
    function setupImageErrorHandling() {
        $(document).on('error', 'img', function() {
            var $img = $(this);
            if (!$img.hasClass('error-handled')) {
                $img.addClass('error-handled');
                // Try placeholder service as fallback
                var fallbackUrl = 'https://via.placeholder.com/400x300/f8f9fa/6c757d?text=Image+Not+Available';
                $img.attr('src', fallbackUrl);
            }
        });
        
        // Add loading class to images while they load
        $(document).on('load', 'img', function() {
            $(this).removeClass('loading');
        });
        
        $('img').addClass('loading');
    }
    
    /**
     * Dynamic content loading for product details (placeholder for future enhancement)
     */
    function loadProductDetails(productId) {
        $.get('product-details.jsp?id=' + productId, function(data) {
            // Handle dynamic loading if needed in future versions
        });
    }
    
    // Initialize image error handling
    setupImageErrorHandling();
    
});
