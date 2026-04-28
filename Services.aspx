<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0, user-scalable=yes, viewport-fit=cover">
    <title>Customer Reviews & Gallery | Stemela Taxi (Pty) Ltd</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&family=Montserrat:wght@400;500;600;700&display=swap" rel="stylesheet">

    <style>
        :root {
            --primary: #1A237E;
            --primary-dark: #0D153B;
            --primary-light: #283593;
            --secondary: #FF6B35;
            --secondary-dark: #E55A2B;
            --accent: #4CAF50;
            --gold: #FFD700;
            --text: #2C3E50;
            --text-light: #546E7A;
            --light: #F8F9FA;
            --light-gray: #ECEFF1;
            --white: #FFFFFF;
            --border: #E0E0E0;
            --shadow: 0 8px 30px rgba(0, 0, 0, 0.08);
            --shadow-hover: 0 15px 40px rgba(0, 0, 0, 0.12);
            --transition: all 0.4s cubic-bezier(0.4, 0, 0.2, 1);
            --border-radius: 12px;
        }

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Inter', sans-serif;
            line-height: 1.7;
            color: var(--text);
            background: var(--light);
            overflow-x: hidden;
        }

        h1, h2, h3, h4, h5, h6 {
            font-family: 'Montserrat', sans-serif;
            font-weight: 700;
            line-height: 1.3;
            letter-spacing: -0.5px;
        }

        .container {
            width: 100%;
            max-width: 1400px;
            margin: 0 auto;
            padding: 0 40px;
        }

        .section {
            padding: 100px 0;
        }

        .section-title {
            text-align: center;
            margin-bottom: 70px;
        }

        .section-title h2 {
            font-size: 3.2rem;
            color: var(--primary);
            margin-bottom: 20px;
            position: relative;
            display: inline-block;
        }

        .section-title h2:after {
            content: '';
            position: absolute;
            width: 100px;
            height: 5px;
            background: linear-gradient(90deg, var(--secondary), var(--gold));
            bottom: -15px;
            left: 50%;
            transform: translateX(-50%);
            border-radius: 3px;
        }

        .section-title p {
            color: var(--text-light);
            font-size: 1.2rem;
            max-width: 700px;
            margin: 30px auto 0;
            line-height: 1.8;
        }

        .section-subtitle {
            color: var(--secondary);
            font-size: 1.1rem;
            font-weight: 600;
            text-transform: uppercase;
            letter-spacing: 2px;
            margin-bottom: 15px;
            display: block;
        }

        .btn {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: 12px;
            padding: 18px 40px;
            background: linear-gradient(135deg, var(--primary), var(--primary-light));
            color: var(--white);
            text-decoration: none;
            border-radius: 10px;
            font-weight: 600;
            font-size: 1.05rem;
            border: none;
            cursor: pointer;
            transition: var(--transition);
            text-align: center;
            position: relative;
            overflow: hidden;
            z-index: 1;
        }

        .btn:before {
            content: '';
            position: absolute;
            top: 0;
            left: -100%;
            width: 100%;
            height: 100%;
            background: linear-gradient(135deg, var(--secondary), var(--secondary-dark));
            transition: var(--transition);
            z-index: -1;
        }

        .btn:hover {
            transform: translateY(-5px);
            box-shadow: var(--shadow-hover);
        }

        .btn:hover:before {
            left: 0;
        }

        .executive-hero {
            background: linear-gradient(rgba(26, 35, 126, 0.9), rgba(13, 21, 59, 0.95));
            min-height: 60vh;
            display: flex;
            align-items: center;
            position: relative;
            overflow: hidden;
        }

        .hero-container {
            position: relative;
            z-index: 2;
            max-width: 900px;
            width: 100%;
        }

        .hero-badge {
            display: inline-flex;
            align-items: center;
            gap: 10px;
            background: rgba(255, 255, 255, 0.15);
            backdrop-filter: blur(10px);
            border: 1px solid rgba(255, 255, 255, 0.2);
            padding: 12px 25px;
            border-radius: 30px;
            margin-bottom: 30px;
        }

        .hero-badge i {
            color: var(--gold);
        }

        .hero-badge span {
            color: var(--white);
            font-weight: 500;
            letter-spacing: 1px;
        }

        .hero-title {
            font-size: 3rem;
            color: var(--white);
            margin-bottom: 25px;
            line-height: 1.2;
            text-shadow: 2px 2px 10px rgba(0, 0, 0, 0.3);
        }

        .hero-subtitle {
            font-size: 1.2rem;
            color: rgba(255, 255, 255, 0.95);
            margin-bottom: 40px;
            line-height: 1.7;
        }

        .corporate-header {
            background: linear-gradient(rgba(26, 35, 126, 0.95), rgba(26, 35, 126, 0.98));
            box-shadow: 0 5px 20px rgba(0, 0, 0, 0.1);
            position: sticky;
            top: 0;
            z-index: 1000;
            padding: 0;
        }

        .header-main {
            padding: 20px 0;
        }

        .header-content {
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .corporate-logo {
            display: flex;
            align-items: center;
            gap: 20px;
        }

        .logo-container {
            position: relative;
            padding: 12px;
            background: var(--white);
            border-radius: 12px;
            box-shadow: var(--shadow);
        }

        .logo-container img {
            height: 60px;
            width: auto;
            transition: var(--transition);
        }

        .logo-text {
            display: flex;
            flex-direction: column;
        }

        .logo-main {
            font-size: 1.8rem;
            color: var(--white);
            letter-spacing: -0.5px;
            font-weight: 700;
            margin-bottom: 5px;
        }

        .logo-tagline {
            font-size: 0.8rem;
            color: rgba(255, 255, 255, 0.9);
            font-weight: 500;
            letter-spacing: 1.5px;
            text-transform: uppercase;
        }

        .main-nav {
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .nav-links {
            display: flex;
            list-style: none;
            margin: 0;
            padding: 0;
        }

        .nav-links > li > a {
            color: var(--white);
            text-decoration: none;
            font-weight: 600;
            font-size: 1rem;
            padding: 20px 25px;
            display: flex;
            align-items: center;
            gap: 10px;
            transition: var(--transition);
            position: relative;
        }

        .nav-links > li > a:after {
            content: '';
            position: absolute;
            width: 0;
            height: 3px;
            background: linear-gradient(90deg, var(--secondary), var(--gold));
            left: 25px;
            bottom: 15px;
            transition: var(--transition);
            border-radius: 2px;
        }

        .nav-links > li > a:hover:after,
        .nav-links > li > a.active:after {
            width: calc(100% - 50px);
        }

        .nav-links > li > a:hover,
        .nav-links > li > a.active {
            color: var(--secondary);
            background: rgba(255, 255, 255, 0.05);
        }

        .reviews-section {
            background: var(--white);
        }

        .reviews-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(320px, 1fr));
            gap: 35px;
            margin-top: 50px;
        }

        .review-item {
            border-radius: var(--border-radius);
            overflow: hidden;
            position: relative;
            box-shadow: var(--shadow);
            transition: var(--transition);
            height: 320px;
            cursor: pointer;
        }

        .review-item:hover {
            transform: translateY(-10px);
            box-shadow: var(--shadow-hover);
        }

        .review-item img {
            width: 100%;
            height: 100%;
            object-fit: cover;
            transition: transform 0.6s ease;
        }

        .review-item:hover img {
            transform: scale(1.1);
        }

        .review-overlay {
            position: absolute;
            bottom: 0;
            left: 0;
            right: 0;
            background: linear-gradient(transparent, rgba(26, 35, 126, 0.92));
            color: var(--white);
            padding: 25px;
            transform: translateY(100%);
            transition: var(--transition);
            text-align: center;
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
        }

        .review-item:hover .review-overlay {
            transform: translateY(0);
        }

        .review-stars {
            color: var(--gold);
            font-size: 1.2rem;
            letter-spacing: 3px;
        }

        .gallery-section {
            background: var(--light-gray);
        }

        .gallery-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(320px, 1fr));
            gap: 35px;
            margin-top: 50px;
        }

        .gallery-item {
            border-radius: var(--border-radius);
            overflow: hidden;
            position: relative;
            box-shadow: var(--shadow);
            transition: var(--transition);
            height: 320px;
            cursor: pointer;
        }

        .gallery-item:hover {
            transform: translateY(-10px);
            box-shadow: var(--shadow-hover);
        }

        .gallery-item img {
            width: 100%;
            height: 100%;
            object-fit: cover;
            transition: transform 0.6s ease;
        }

        .gallery-item:hover img {
            transform: scale(1.1);
        }

        .gallery-overlay {
            position: absolute;
            bottom: 0;
            left: 0;
            right: 0;
            background: linear-gradient(transparent, rgba(26, 35, 126, 0.95));
            color: var(--white);
            padding: 28px;
            transform: translateY(100%);
            transition: var(--transition);
        }

        .gallery-item:hover .gallery-overlay {
            transform: translateY(0);
        }

        .gallery-overlay h4 {
            font-size: 1.2rem;
            margin-bottom: 8px;
            color: var(--white);
        }

        .video-section {
            background: linear-gradient(135deg, var(--primary) 0%, var(--primary-dark) 100%);
            color: var(--white);
        }

        .video-container {
            max-width: 1000px;
            margin: 0 auto;
            position: relative;
        }

        .video-wrapper {
            position: relative;
            border-radius: var(--border-radius);
            overflow: hidden;
            box-shadow: var(--shadow-hover);
            background: #000;
            width: 100%;
        }

        .video-wrapper video {
            width: 100%;
            height: auto;
            display: block;
            background: #000;
        }

        .corporate-footer {
            background: var(--primary-dark);
            color: var(--white);
        }

        .footer-content {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 60px;
            padding: 80px 0;
        }

        .footer-column h3 {
            font-size: 1.4rem;
            margin-bottom: 30px;
            color: var(--white);
            position: relative;
            padding-bottom: 15px;
        }

        .footer-column h3:after {
            content: '';
            position: absolute;
            width: 50px;
            height: 3px;
            background: var(--secondary);
            bottom: 0;
            left: 0;
        }

        .footer-links {
            list-style: none;
        }

        .footer-links li {
            margin-bottom: 15px;
        }

        .footer-links a {
            color: rgba(255, 255, 255, 0.8);
            text-decoration: none;
            transition: var(--transition);
            display: inline-block;
        }

        .footer-links a:hover {
            color: var(--secondary);
            transform: translateX(10px);
        }

        .footer-contact {
            color: rgba(255, 255, 255, 0.8);
        }

        .footer-bottom {
            background: rgba(0, 0, 0, 0.2);
            padding: 30px 0;
            text-align: center;
            color: rgba(255, 255, 255, 0.7);
            font-size: 0.9rem;
        }

        .whatsapp-btn {
            position: fixed;
            bottom: 30px;
            right: 30px;
            width: 60px;
            height: 60px;
            background: #25D366;
            color: var(--white);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 2rem;
            box-shadow: 0 6px 20px rgba(37, 211, 102, 0.4);
            transition: var(--transition);
            z-index: 999;
            text-decoration: none;
        }

        .whatsapp-btn:hover {
            transform: scale(1.1);
        }

        @media (max-width: 768px) {
            .container {
                padding: 0 20px;
            }

            .section {
                padding: 70px 0;
            }

            .section-title h2 {
                font-size: 2.2rem;
            }

            .hero-title {
                font-size: 2.2rem;
            }

            .reviews-grid,
            .gallery-grid {
                grid-template-columns: 1fr;
                gap: 25px;
            }

            .review-item,
            .gallery-item {
                height: 280px;
            }

            .nav-links > li > a {
                padding: 15px 15px;
                font-size: 0.85rem;
            }

            .logo-main {
                font-size: 1.2rem;
            }

            .hero-buttons {
                flex-direction: column;
                align-items: stretch;
            }

            .hero-buttons .btn {
                width: 100%;
                margin-bottom: 10px;
            }
        }
    </style>
</head>
<body>
    <form id="form1">
        <header class="corporate-header">
            <div class="header-main">
                <div class="container">
                    <div class="header-content">
                        <div class="corporate-logo">
                            <a href="homePage.aspx" style="text-decoration: none; display: flex; align-items: center; gap: 20px;">
                                <div class="logo-container">
                                    <img src="images/stemelalogo.png" alt="Stemela Taxi Logo"
                                         onerror="this.onerror=null; this.src='data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjAwIiBoZWlnaHQ9IjYwIiB2aWV3Qm94PSIwIDAgMjAwIDYwIiBmaWxsPSJub25lIiB4bWxucz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciPjxyZWN0IHdpZHRoPSIyMDAiIGhlaWdodD0iNjAiIHJ4PSIxMiIgZmlsbD0iI2ZmZmZmZiIvPjxwYXRoIGQ9Ik00MCAyMEg2MFY0MEg0MFYyMFoiIGZpbGw9IiNGQjZCMzUiLz48dGV4dCB4PSI3MCIgeT0iMzUiIGZvbnQtZmFtaWx5PSJNb250c2VycmF0IiBmb250LXNpemU9IjE0IiBmaWxsPSIjMUExQTFBIiBmb250LXdlaWdodD0iNzAwIj5TVEVNRUxBIFRBWElzL3R5IEx0ZDwvdGV4dD48L3N2Zz4=';"
                                         style="height: 60px; width: auto;" />
                                </div>
                                <div class="logo-text">
                                    <div class="logo-main">STEMELA TAXI (Pty) Ltd</div>
                                    <div class="logo-tagline">Customer Reviews & Gallery</div>
                                </div>
                            </a>
                        </div>

                        <nav class="main-nav">
                            <ul class="nav-links">
                                <li><a href="homePage.aspx"><i class="fas fa-home"></i> Home</a></li>
                            </ul>
                        </nav>
                    </div>
                </div>
            </div>
        </header>

        <section class="executive-hero">
            <div class="container">
                <div class="hero-container">
                    <div class="hero-badge">
                        <i class="fas fa-star"></i>
                        <span>CUSTOMER TESTIMONIALS & GALLERY</span>
                    </div>
                    <h1 class="hero-title">What Our Clients Say</h1>
                    <p class="hero-subtitle">Real feedback from satisfied customers and a gallery showcasing our successful vehicle transactions</p>
                    <div class="hero-buttons" style="display: flex; gap: 20px; margin-top: 40px; flex-wrap: wrap;">
                        <a href="#customer-reviews" class="btn"><i class="fas fa-comments"></i> View Reviews</a>
                        <a href="#gallery" class="btn"><i class="fas fa-images"></i> View Gallery</a>
                    </div>
                </div>
            </div>
        </section>

        <section class="section reviews-section" id="customer-reviews">
            <div class="container">
                <div class="section-title">
                    <span class="section-subtitle">Customer Feedback</span>
                    <h2>Our Clients</h2>
                    <p>See what our satisfied customers have to say - rated by real people, real experiences</p>
                </div>

                <div class="reviews-grid">
                    <div class="review-item"><img src="images/customer1.jpg" alt="Happy Client" onerror="this.src='https://images.unsplash.com/photo-1560250097-0b93528c311a?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80'"><div class="review-overlay"><div class="review-stars"><i class="fas fa-star"></i><i class="fas fa-star"></i><i class="fas fa-star"></i><i class="fas fa-star"></i><i class="fas fa-star"></i></div></div></div>
                    <div class="review-item"><img src="images/customer2.jpg" alt="Happy Client" onerror="this.src='https://images.unsplash.com/photo-1573496359142-b8d87734a5a2?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80'"><div class="review-overlay"><div class="review-stars"><i class="fas fa-star"></i><i class="fas fa-star"></i><i class="fas fa-star"></i><i class="fas fa-star"></i><i class="fas fa-star"></i></div></div></div>
                    <div class="review-item"><img src="images/customer3.jpg" alt="Happy Client" onerror="this.src='https://images.unsplash.com/photo-1472099645785-5658abf4ff4e?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80'"><div class="review-overlay"><div class="review-stars"><i class="fas fa-star"></i><i class="fas fa-star"></i><i class="fas fa-star"></i><i class="fas fa-star"></i><i class="fas fa-star-half-alt"></i></div></div></div>
                    <div class="review-item"><img src="images/customer4.jpg" alt="Happy Client" onerror="this.src='https://images.unsplash.com/photo-1580489944761-15a19d654956?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80'"><div class="review-overlay"><div class="review-stars"><i class="fas fa-star"></i><i class="fas fa-star"></i><i class="fas fa-star"></i><i class="fas fa-star"></i><i class="far fa-star"></i></div></div></div>
                    <div class="review-item"><img src="images/customer6.jpeg" alt="Happy Client" onerror="this.src='https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80'"><div class="review-overlay"><div class="review-stars"><i class="fas fa-star"></i><i class="fas fa-star"></i><i class="fas fa-star"></i><i class="fas fa-star"></i><i class="fas fa-star"></i></div></div></div>
                    <div class="review-item"><img src="images/customer7.jpeg" alt="Happy Client" onerror="this.src='https://images.unsplash.com/photo-1531123897727-8f129e1688ce?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80'"><div class="review-overlay"><div class="review-stars"><i class="fas fa-star"></i><i class="fas fa-star"></i><i class="fas fa-star"></i><i class="fas fa-star"></i><i class="far fa-star"></i></div></div></div>
                    <div class="review-item"><img src="images/customer8.jpeg" alt="Happy Client" onerror="this.src='https://images.unsplash.com/photo-1500648767791-00dcc994a43e?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80'"><div class="review-overlay"><div class="review-stars"><i class="fas fa-star"></i><i class="fas fa-star"></i><i class="fas fa-star"></i><i class="fas fa-star"></i><i class="fas fa-star-half-alt"></i></div></div></div>
                </div>
            </div>
        </section>

        <section class="section gallery-section" id="gallery">
            <div class="container">
                <div class="section-title">
                    <span class="section-subtitle">Our Work</span>
                    <h2>Our Gallery</h2>
                    <p>A visual showcase of our vehicle and happy clients</p>
                </div>

                <div class="gallery-grid">
                    <div class="gallery-item"><img src="images/taxi1.jpg" alt="Fleet Delivery" onerror="this.src='https://images.unsplash.com/photo-1544636331-e26879cd4d9b?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80'"><div class="gallery-overlay"><h4>New Taxi Fleet Delivery</h4><p>5 new minibus taxis delivered</p></div></div>
                    <div class="gallery-item"><img src="images/taxi2.jpg" alt="Corporate Vehicles" onerror="this.src='https://images.unsplash.com/photo-1553440569-bcc63803a83d?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80'"><div class="gallery-overlay"><h4>Corporate Vehicle Purchase</h4><p>Company vehicles for corporate client</p></div></div>
                    <div class="gallery-item"><img src="images/taxi3.jpg" alt="Individual Buyer" onerror="this.src='https://images.unsplash.com/photo-1563720223486-3298d6a4a9a7?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80'"><div class="gallery-overlay"><h4>Individual Buyer Success</h4><p>First-time buyer receives vehicle</p></div></div>
                    <div class="gallery-item"><img src="images/taxi4.jpg" alt="Business Expansion" onerror="this.src='https://images.unsplash.com/photo-1555212697-194d092e3b8f?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80'"><div class="gallery-overlay"><h4>Business Expansion</h4><p>Additional vehicles for growing business</p></div></div>
                    <div class="gallery-item"><img src="images/taxi5.jpg" alt="Documentation" onerror="this.src='https://images.unsplash.com/photo-1549927681-0b673b8243ab?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80'"><div class="gallery-overlay"><h4>Documentation Processing</h4><p>Professional handling of legal paperwork</p></div></div>
                    <div class="gallery-item"><img src="images/taxi6.jpg" alt="Client Satisfaction" onerror="this.src='https://images.unsplash.com/photo-1544636331-e26879cd4d9b?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80'"><div class="gallery-overlay"><h4>Client Satisfaction</h4><p>Happy clients after transactions</p></div></div>
                    <div class="gallery-item"><img src="images/taxi7.jpg" alt="Vehicle Inspection" onerror="this.src='https://images.unsplash.com/photo-1558618666-fcd25c85cd64?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80'"><div class="gallery-overlay"><h4>Vehicle Inspection</h4><p>Thorough inspection before purchase</p></div></div>
                    <div class="gallery-item"><img src="images/car1.jpg" alt="Final Delivery" onerror="this.src='https://images.unsplash.com/photo-1580273916550-e323be2ae537?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80'"><div class="gallery-overlay"><h4>Final Delivery</h4><p>Completing transactions with happy customers</p></div></div>
                </div>
            </div>
        </section>

        <section class="section video-section" id="video">
            <div class="container">
                <div class="section-title">
                    <span class="section-subtitle" style="color: var(--gold);">Stemela Taxis (Pty) Ltd</span>
                    <h2 style="color: var(--white);">Vehicle Financial Services</h2>
                    <p style="color: rgba(255, 255, 255, 0.9);">
                        We connect you with the right dealership and help you secure vehicle deals — fast, simple, and stress-free.
                    </p>
                </div>

                <div class="video-container">
                    <div class="video-wrapper">
                        <video id="promoVideo" controls playsinline preload="metadata">
                            <source src="images/video2.mp4" type="video/mp4">
                            Your browser does not support video playback.
                        </video>
                    </div>

                    <div style="text-align: center; margin-top: 40px;">
                        <h3 style="color: var(--white); margin-bottom: 20px; font-size: 1.8rem;">
                            Your Journey Starts Here
                        </h3>
                        <p style="color: rgba(255, 255, 255, 0.9); line-height: 1.8; max-width: 700px; margin: 0 auto;">
                            Contact us today and get started!!!
                        </p>
                    </div>
                </div>
            </div>
        </section>

        <section class="section" style="background: var(--light); text-align: center;">
            <div class="container">
                <h2 style="font-size: 2.5rem; color: var(--primary); margin-bottom: 20px;">Ready to Start Your Vehicle Transaction?</h2>
                <p style="color: var(--text-light); font-size: 1.2rem; margin-bottom: 40px; max-width: 700px; margin: 0 auto 40px;">Join our satisfied customers and experience professional vehicle financial services</p>
                <div style="display: flex; gap: 20px; justify-content: center; flex-wrap: wrap;">
                    <a href="homePage.aspx#contact" class="btn"><i class="fas fa-phone"></i> Contact Us</a>
                    <a href="homePage.aspx" class="btn"><i class="fas fa-home"></i> Back to Home</a>
                    <button type="button" class="btn" onclick="window.open('https://wa.me/27677518230?text=Hello%20Stemela%20Taxi,%20I%20saw%20your%20reviews%20and%20would%20like%20to%20inquire%20about%20your%20services.', '_blank')" style="background: #25D366;"><i class="fab fa-whatsapp"></i> WhatsApp Now</button>
                </div>
            </div>
        </section>

        <footer class="corporate-footer">
            <div class="container">
                <div class="footer-content">
                    <div class="footer-column">
                        <h3>Stemela Taxi (Pty) Ltd</h3>
                        <p style="color: rgba(255, 255, 255, 0.8);">Professional vehicle financial intermediary services with proven track record of customer satisfaction.</p>
                    </div>
                    <div class="footer-column">
                        <h3>Quick Links</h3>
                        <ul class="footer-links">
                            <li><a href="homePage.aspx"><i class="fas fa-chevron-right"></i> Home</a></li>
                            <li><a href="homePage.aspx#services"><i class="fas fa-chevron-right"></i> Services</a></li>
                            <li><a href="homePage.aspx#profile"><i class="fas fa-chevron-right"></i> Company Profile</a></li>
                            <li><a href="homePage.aspx#contact"><i class="fas fa-chevron-right"></i> Contact Us</a></li>
                            <li><a href="Services.aspx"><i class="fas fa-chevron-right"></i> Reviews & Gallery</a></li>
                        </ul>
                    </div>
                    <div class="footer-column">
                        <h3>Contact Info</h3>
                        <div class="footer-contact">
                            <p style="margin-bottom: 15px;"><i class="fas fa-map-marker-alt" style="color: var(--secondary);"></i> 10829 Lurie Road, Mayfield Village, Gauteng</p>
                            <p style="margin-bottom: 15px;"><i class="fas fa-phone" style="color: var(--secondary);"></i> +27 67 751 8230</p>
                            <p style="margin-bottom: 15px;"><i class="fas fa-envelope" style="color: var(--secondary);"></i> Odwastemela94@gmail.com</p>
                            <p><i class="fas fa-clock" style="color: var(--secondary);"></i> Mon-Fri: 7:00 AM - 4:30 PM</p>
                        </div>
                    </div>
                </div>

                <div class="footer-bottom">
                    <div style="display: flex; justify-content: space-between; align-items: center; flex-wrap: wrap;">
                        <div>
                            <p>&copy; <script>document.write(new Date().getFullYear());</script> Stemela Taxi (Pty) Ltd. All rights reserved.</p>
                            <p style="font-size: 0.8rem;">CIPC Registration Number: K0202686200</p>
                        </div>
                        <div>
                            <p><i class="fas fa-star" style="color: var(--gold);"></i> Rated Excellent by Our Clients</p>
                        </div>
                    </div>
                </div>
            </div>
        </footer>

        <a href="javascript:void(0);" class="whatsapp-btn" onclick="window.open('https://wa.me/27677518230?text=Hello%20Stemela%20Taxi,%20I%20saw%20your%20reviews%20and%20would%20like%20to%20inquire%20about%20your%20services.', '_blank')">
            <i class="fab fa-whatsapp"></i>
        </a>
    </form>

    <script>
        document.querySelectorAll('a[href^="#"]').forEach(anchor => {
            anchor.addEventListener('click', function (e) {
                e.preventDefault();
                const targetId = this.getAttribute('href');
                if (targetId === '#') return;

                const targetElement = document.querySelector(targetId);
                if (targetElement) {
                    window.scrollTo({
                        top: targetElement.offsetTop - 80,
                        behavior: 'smooth'
                    });
                }
            });
        });
    </script>
</body>
</html>