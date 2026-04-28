<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="homePage.aspx.cs" Inherits="Stemela.homePage" %>

<!DOCTYPE html>
<html lang="en">
<head runat="server">
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Stemela Taxi (Pty) Ltd | Professional Vehicle Financial Services</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&family=Montserrat:wght@400;500;600;700&display=swap" rel="stylesheet">

    <style>
        /* ===== CORPORATE DESIGN SYSTEM ===== */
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
            padding: 0 20px;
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

        .btn-secondary {
            background: linear-gradient(135deg, var(--secondary), var(--secondary-dark));
        }

        .btn-secondary:before {
            background: linear-gradient(135deg, var(--primary), var(--primary-light));
        }

        /* Form Styles */
        .form-control {
            width: 100%;
            padding: 14px;
            border: 2px solid var(--border);
            border-radius: 6px;
            font-size: 1rem;
            font-family: 'Inter', sans-serif;
            transition: var(--transition);
        }

        .form-control:focus {
            outline: none;
            border-color: var(--primary);
            box-shadow: 0 0 0 3px rgba(26, 35, 126, 0.1);
        }

        .form-group {
            margin-bottom: 25px;
        }

        label {
            display: block;
            margin-bottom: 8px;
            font-weight: 500;
            color: var(--primary);
        }

        .message-label {
            display: block;
            margin-top: 15px;
            padding: 10px;
            border-radius: 5px;
            text-align: center;
            font-weight: 500;
        }

        .message-success {
            background-color: rgba(76, 175, 80, 0.1);
            color: #4CAF50;
            border: 1px solid #4CAF50;
        }

        .message-error {
            background-color: rgba(255, 107, 53, 0.1);
            color: #FF6B35;
            border: 1px solid #FF6B35;
        }

        .text-danger {
            color: #FF6B35;
            font-size: 0.9rem;
            margin-top: 5px;
            display: block;
        }

        /* ===== PREMIUM HEADER WITH BACKGROUND ===== */
        .corporate-header {
            position: relative;
            z-index: 1000;
            padding: 0;
        }

        /* Fixed Navigation Bar Only */
        .header-main {
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            background: linear-gradient(135deg, var(--primary), var(--primary-dark));
            z-index: 1001;
            padding: 20px 0;
            box-shadow: 0 5px 20px rgba(0, 0, 0, 0.1);
        }

        .header-top {
            background: rgba(13, 21, 59, 0.95);
            padding: 8px 0;
            color: rgba(255, 255, 255, 0.95);
            font-size: 0.9rem;
            font-weight: 500;
            backdrop-filter: blur(5px);
            border-bottom: 1px solid rgba(255, 255, 255, 0.1);
        }

        .header-top-content {
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .contact-top {
            display: flex;
            gap: 25px;
            align-items: center;
        }

        .contact-top span {
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .contact-top i {
            color: var(--gold);
        }

        .social-top {
            display: flex;
            gap: 15px;
        }

        .social-top a {
            color: rgba(255, 255, 255, 0.95);
            transition: var(--transition);
        }

        .social-top a:hover {
            color: var(--secondary);
            transform: translateY(-2px);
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
            height: 65px;
            width: auto;
            transition: var(--transition);
        }

        .logo-container:hover img {
            transform: scale(1.05);
        }

        .logo-text {
            display: flex;
            flex-direction: column;
        }

        .logo-main {
            font-size: 1.5rem;
            color: var(--white);
            letter-spacing: -0.5px;
            font-weight: 700;
            margin-bottom: 5px;
            text-shadow: 2px 2px 8px rgba(0, 0, 0, 0.5);
        }

        .logo-tagline {
            font-size: 0.8rem;
            color: rgba(255, 255, 255, 0.95);
            font-weight: 500;
            letter-spacing: 1.5px;
            text-transform: uppercase;
            text-shadow: 1px 1px 4px rgba(0, 0, 0, 0.3);
        }

        /* ===== MAIN NAVIGATION MENU ===== */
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

        .nav-links > li {
            position: relative;
        }

        .nav-links > li > a {
            color: var(--white);
            text-decoration: none;
            font-weight: 600;
            font-size: 0.9rem;
            padding: 20px 15px;
            display: flex;
            align-items: center;
            gap: 8px;
            transition: var(--transition);
            position: relative;
            text-shadow: 1px 1px 3px rgba(0, 0, 0, 0.5);
        }

        .nav-links > li > a:after {
            content: '';
            position: absolute;
            width: 0;
            height: 3px;
            background: linear-gradient(90deg, var(--secondary), var(--gold));
            left: 15px;
            bottom: 15px;
            transition: var(--transition);
            border-radius: 2px;
        }

        .nav-links > li > a:hover:after,
        .nav-links > li > a.active:after {
            width: calc(100% - 30px);
        }

        .nav-links > li > a:hover,
        .nav-links > li > a.active {
            color: var(--secondary);
            background: rgba(255, 255, 255, 0.05);
        }

        /* Mobile Menu Button */
        .mobile-menu-btn {
            display: none;
            background: none;
            border: none;
            color: var(--white);
            font-size: 1.5rem;
            cursor: pointer;
            padding: 10px;
        }

        /* Reviews Gallery Button */
        .reviews-gallery-btn {
            position: fixed;
            top: 50%;
            right: 20px;
            transform: translateY(-50%);
            background: linear-gradient(135deg, var(--gold), #FFA500);
            color: var(--white);
            padding: 15px 20px;
            border-radius: 50px;
            text-decoration: none;
            font-weight: 600;
            font-size: 1rem;
            box-shadow: var(--shadow-hover);
            z-index: 999;
            display: flex;
            align-items: center;
            gap: 10px;
            writing-mode: vertical-rl;
            text-orientation: mixed;
            height: 160px;
            transition: var(--transition);
            border: none;
            cursor: pointer;
        }

        .reviews-gallery-btn:hover {
            transform: translateY(-50%) scale(1.05);
            box-shadow: 0 10px 30px rgba(255, 215, 0, 0.3);
        }

        .reviews-gallery-btn i {
            color: var(--white);
            font-size: 1.2rem;
        }

        /* WhatsApp Button */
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
            border: none;
            cursor: pointer;
        }

        .whatsapp-btn:hover {
            transform: scale(1.1);
            box-shadow: 0 8px 25px rgba(37, 211, 102, 0.6);
        }

        /* ===== EXECUTIVE HERO SECTION ===== */
        .executive-hero {
            background: linear-gradient(rgba(26, 35, 126, 0.9), rgba(13, 21, 59, 0.95)),
                        url('images/hero-background.jpg') center/cover no-repeat fixed;
            min-height: 85vh;
            display: flex;
            align-items: center;
            position: relative;
            overflow: hidden;
            margin-top: 100px; /* Push content below fixed navigation */
            padding-top: 20px;
        }

        .hero-container {
            position: relative;
            z-index: 2;
            max-width: 900px;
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
            animation: fadeInUp 1s ease;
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
            font-size: 4rem;
            color: var(--white);
            margin-bottom: 25px;
            line-height: 1.2;
            text-shadow: 2px 2px 10px rgba(0, 0, 0, 0.3);
            animation: fadeInUp 1s ease 0.2s both;
        }

        .hero-subtitle {
            font-size: 1.4rem;
            color: rgba(255, 255, 255, 0.95);
            margin-bottom: 40px;
            line-height: 1.7;
            animation: fadeInUp 1s ease 0.4s both;
        }

        .hero-stats {
            display: flex;
            gap: 50px;
            margin-top: 60px;
            animation: fadeInUp 1s ease 0.8s both;
        }

        .stat-item {
            color: var(--white);
        }

        .stat-number {
            font-size: 3rem;
            font-weight: 700;
            margin-bottom: 10px;
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .stat-number i {
            color: var(--secondary);
            font-size: 2.5rem;
        }

        .stat-label {
            font-size: 1rem;
            opacity: 0.9;
            text-transform: uppercase;
            letter-spacing: 1.5px;
        }

        /* ===== CAROUSEL STYLES ===== */
        .carousel-container {
            position: relative;
            max-width: 1400px;
            margin: 0 auto;
            padding: 0 40px;
            overflow: hidden;
        }

        .carousel-track-container {
            overflow: hidden;
            border-radius: var(--border-radius);
            box-shadow: var(--shadow);
            background: var(--white);
            margin: 0 60px;
        }

        .carousel-track {
            display: flex;
            transition: transform 0.5s cubic-bezier(0.4, 0, 0.2, 1);
            gap: 20px;
            padding: 20px;
        }

        .carousel-slide {
             min-width: calc(33.333% - 13.333px);
             flex-shrink: 0;
             transition: var(--transition);
        }

        .carousel-slide:hover {
            transform: translateY(-10px);
        }

        .carousel-btn {
            position: absolute;
            top: 50%;
            transform: translateY(-50%);
            width: 50px;
            height: 50px;
            background: var(--white);
            border: none;
            border-radius: 50%;
            cursor: pointer;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 1.5rem;
            color: var(--primary);
            box-shadow: var(--shadow);
            transition: var(--transition);
            z-index: 10;
        }

        .carousel-btn:hover {
            background: var(--primary);
            color: var(--white);
            transform: translateY(-50%) scale(1.1);
            box-shadow: var(--shadow-hover);
        }

        .carousel-btn.prev-btn {
            left: 0;
        }

        .carousel-btn.next-btn {
            right: 0;
        }

        .carousel-indicators {
            display: flex;
            justify-content: center;
            gap: 10px;
            margin-top: 40px;
        }

        .carousel-indicators .indicator {
            width: 12px;
            height: 12px;
            border-radius: 50%;
            border: none;
            background: var(--light-gray);
            cursor: pointer;
            transition: var(--transition);
            padding: 0;
        }

        .carousel-indicators .indicator.active {
            background: var(--primary);
            transform: scale(1.2);
        }

        .carousel-indicators .indicator:hover {
            background: var(--secondary);
            transform: scale(1.1);
        }

        /* Service items inside carousel */
        .service-gallery-item {
            border-radius: var(--border-radius);
            overflow: hidden;
            box-shadow: var(--shadow);
            transition: var(--transition);
            height: 400px;
            position: relative;
        }

        .service-gallery-item:hover {
            box-shadow: var(--shadow-hover);
        }

        .service-gallery-image {
            width: 100%;
            height: 100%;
            position: relative;
            overflow: hidden;
        }

        .service-gallery-image img {
            width: 100%;
            height: 100%;
            object-fit: cover;
            transition: transform 0.6s ease;
        }

        .service-gallery-item:hover .service-gallery-image img {
            transform: scale(1.1);
        }

        .service-gallery-overlay {
            position: absolute;
            bottom: 0;
            left: 0;
            right: 0;
            background: linear-gradient(transparent, rgba(26, 35, 126, 0.9));
            color: var(--white);
            padding: 30px;
            transition: var(--transition);
            opacity: 0;
            transform: translateY(20px);
        }

        .service-gallery-item:hover .service-gallery-overlay {
            opacity: 1;
            transform: translateY(0);
        }

        .service-gallery-overlay h3 {
            font-size: 1.5rem;
            margin-bottom: 10px;
            color: var(--white);
        }

        .service-gallery-overlay p {
            color: rgba(255, 255, 255, 0.9);
            margin-bottom: 15px;
            line-height: 1.6;
            font-size: 0.95rem;
        }

        /* ===== COMPANY PROFILE SECTION ===== */
        .company-profile-section {
            background: linear-gradient(135deg, var(--light) 0%, #f0f2ff 100%);
        }

        .profile-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 60px;
            align-items: center;
        }

        .profile-image {
            border-radius: var(--border-radius);
            overflow: hidden;
            box-shadow: var(--shadow-hover);
            height: 500px;
        }

        .profile-image img {
            width: 100%;
            height: 100%;
            object-fit: cover;
        }

        .profile-content {
            padding-right: 40px;
        }

        .profile-badge {
            display: inline-flex;
            align-items: center;
            gap: 10px;
            background: linear-gradient(135deg, var(--primary), var(--primary-light));
            color: var(--white);
            padding: 12px 25px;
            border-radius: 30px;
            font-weight: 500;
            margin-bottom: 30px;
        }

        /* ===== CIPC CERTIFICATE SECTION ===== */
        .certificate-section {
            background: var(--white);
        }

        .certificate-container {
            background: linear-gradient(135deg, var(--primary) 0%, var(--primary-dark) 100%);
            border-radius: var(--border-radius);
            overflow: hidden;
            box-shadow: var(--shadow-hover);
            color: var(--white);
        }

        .certificate-header {
            background: rgba(0, 0, 0, 0.2);
            padding: 30px 40px;
            border-bottom: 1px solid rgba(255, 255, 255, 0.1);
        }

        .certificate-header h3 {
            color: var(--white);
            font-size: 2rem;
            display: flex;
            align-items: center;
            gap: 15px;
        }

        .certificate-header h3 i {
            color: var(--gold);
        }

        .certificate-content {
            padding: 40px;
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 40px;
        }

        .certificate-details {
            display: flex;
            flex-direction: column;
            gap: 25px;
        }

        .certificate-item {
            display: flex;
            flex-direction: column;
            gap: 8px;
            padding-bottom: 25px;
            border-bottom: 1px solid rgba(255, 255, 255, 0.1);
        }

        .certificate-item:last-child {
            border-bottom: none;
        }

        .certificate-label {
            font-size: 0.9rem;
            color: rgba(255, 255, 255, 0.8);
            text-transform: uppercase;
            letter-spacing: 1px;
        }

        .certificate-value {
            font-size: 1.2rem;
            font-weight: 600;
        }

        /* ===== CERTIFICATE GALLERY STYLES ===== */
        .certificate-gallery-container {
            grid-column: 1 / -1;
            margin-top: 30px;
        }

        .certificate-gallery {
            position: relative;
            max-width: 800px;
            margin: 0 auto;
        }

        .gallery-track-container {
            overflow: hidden;
            border-radius: 12px;
            box-shadow: 0 8px 30px rgba(0, 0, 0, 0.15);
            background: rgba(255, 255, 255, 0.05);
            margin: 0 50px;
        }

        .gallery-track {
            display: flex;
            transition: transform 0.5s cubic-bezier(0.4, 0, 0.2, 1);
            gap: 20px;
            padding: 20px;
        }

        .gallery-slide {
            min-width: 100%;
            flex-shrink: 0;
            transition: all 0.3s ease;
        }

        .gallery-slide:hover {
            transform: translateY(-5px);
        }

        .gallery-btn {
            position: absolute;
            top: 50%;
            transform: translateY(-50%);
            width: 45px;
            height: 45px;
            background: rgba(255, 255, 255, 0.2);
            backdrop-filter: blur(10px);
            border: 1px solid rgba(255, 255, 255, 0.3);
            border-radius: 50%;
            cursor: pointer;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 1.2rem;
            color: var(--white);
            transition: all 0.3s ease;
            z-index: 10;
        }

        .gallery-btn:hover {
            background: var(--secondary);
            border-color: var(--secondary);
            transform: translateY(-50%) scale(1.1);
            box-shadow: 0 5px 20px rgba(255, 107, 53, 0.4);
        }

        .gallery-btn.gallery-prev {
            left: 0;
        }

        .gallery-btn.gallery-next {
            right: 0;
        }

        .gallery-indicators {
            display: flex;
            justify-content: center;
            gap: 12px;
            margin-top: 30px;
        }

        .gallery-indicators .gallery-indicator {
            width: 10px;
            height: 10px;
            border-radius: 50%;
            border: none;
            background: rgba(255, 255, 255, 0.3);
            cursor: pointer;
            transition: all 0.3s ease;
            padding: 0;
        }

        .gallery-indicators .gallery-indicator.active {
            background: var(--secondary);
            transform: scale(1.3);
        }

        .gallery-indicators .gallery-indicator:hover {
            background: var(--secondary);
            transform: scale(1.2);
        }

        .certificate-image-card {
            background: rgba(255, 255, 255, 0.1);
            border-radius: 12px;
            overflow: hidden;
            backdrop-filter: blur(10px);
            border: 1px solid rgba(255, 255, 255, 0.2);
            transition: all 0.3s ease;
        }

        .certificate-image-card:hover {
            background: rgba(255, 255, 255, 0.15);
            border-color: rgba(255, 255, 255, 0.3);
        }

        .certificate-image {
            height: 300px;
            overflow: hidden;
        }

        .certificate-image img {
            width: 100%;
            height: 100%;
            object-fit: contain;
            background: white;
            padding: 10px;
        }

        .certificate-caption {
            padding: 20px;
            text-align: center;
            background: rgba(0, 0, 0, 0.2);
        }

        .certificate-caption h5 {
            color: var(--white);
            font-size: 1.2rem;
            margin-bottom: 8px;
        }

        .certificate-caption p {
            color: rgba(255, 255, 255, 0.9);
            font-size: 0.95rem;
            margin-bottom: 8px;
        }

        .certificate-caption small {
            color: rgba(255, 255, 255, 0.7);
            font-size: 0.85rem;
        }

        /* ===== SERVICE DELIVERY SECTION ===== */
        .delivery-section {
            background: linear-gradient(135deg, var(--light) 0%, var(--light-gray) 100%);
        }

        .delivery-container {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 60px;
            align-items: center;
        }

        .delivery-image {
            border-radius: var(--border-radius);
            overflow: hidden;
            box-shadow: var(--shadow-hover);
            height: 500px;
            position: relative;
        }

        .delivery-image img {
            width: 100%;
            height: 100%;
            object-fit: cover;
            transition: transform 0.6s ease;
        }

        .delivery-image:hover img {
            transform: scale(1.05);
        }

        .delivery-badge {
            position: absolute;
            top: 30px;
            right: 30px;
            background: var(--secondary);
            color: var(--white);
            padding: 10px 20px;
            border-radius: 30px;
            font-weight: 600;
            box-shadow: var(--shadow);
        }

        .delivery-content h3 {
            font-size: 2.5rem;
            color: var(--primary);
            margin-bottom: 25px;
        }

        .delivery-features {
            list-style: none;
            margin-top: 30px;
        }

        .delivery-features li {
            display: flex;
            align-items: flex-start;
            gap: 15px;
            margin-bottom: 25px;
            padding-bottom: 25px;
            border-bottom: 1px solid var(--border);
        }

        .delivery-features i {
            width: 40px;
            height: 40px;
            background: linear-gradient(135deg, var(--primary), var(--primary-light));
            color: var(--white);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            flex-shrink: 0;
        }

        /* ===== NEW ADDRESS SECTION ===== */
        .address-section {
            background: var(--white);
        }

        .address-card {
            background: linear-gradient(135deg, var(--primary) 0%, var(--primary-dark) 100%);
            border-radius: var(--border-radius);
            padding: 60px;
            color: var(--white);
            box-shadow: var(--shadow-hover);
            text-align: center;
            position: relative;
            overflow: hidden;
        }

        .address-card:before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            bottom: 0;
            background: url('images/pattern.png') center/cover;
            opacity: 0.1;
        }

        .address-icon {
            width: 80px;
            height: 80px;
            background: rgba(255, 255, 255, 0.1);
            backdrop-filter: blur(10px);
            border: 1px solid rgba(255, 255, 255, 0.2);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 30px;
            font-size: 2.5rem;
            color: var(--gold);
        }

        .address-content h3 {
            font-size: 2.5rem;
            margin-bottom: 20px;
            color: var(--white);
        }

        .address-content p {
            font-size: 1.3rem;
            margin-bottom: 15px;
            opacity: 0.9;
        }

        .address-content .highlight {
            color: var(--gold);
            font-weight: 600;
            font-size: 1.5rem;
        }

        /* ===== CONTACT SECTION ===== */
        .contact-section {
            background: linear-gradient(rgba(26, 35, 126, 0.05), rgba(26, 35, 126, 0.02));
        }

        .contact-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 60px;
        }

        .contact-info-card {
            background: var(--white);
            padding: 50px;
            border-radius: var(--border-radius);
            box-shadow: var(--shadow);
        }

        .contact-item {
            display: flex;
            align-items: flex-start;
            gap: 20px;
            margin-bottom: 30px;
            padding-bottom: 30px;
            border-bottom: 1px solid var(--light-gray);
        }

        .contact-item i {
            width: 50px;
            height: 50px;
            background: linear-gradient(135deg, var(--primary), var(--primary-light));
            color: var(--white);
            border-radius: 12px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 1.3rem;
            flex-shrink: 0;
        }

        .contact-item h4 {
            color: var(--primary);
            margin-bottom: 5px;
        }

        /* ===== CORPORATE FOOTER ===== */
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

        /* ===== ANIMATIONS ===== */
        @keyframes fadeInUp {
            from {
                opacity: 0;
                transform: translateY(40px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        /* ===== FIX FOR ANCHOR LINKS WITH FIXED NAV ===== */
        section[id] {
            scroll-margin-top: 120px;
        }

        html {
            scroll-padding-top: 120px;
        }

        /* ===== RESPONSIVE DESIGN ===== */
        @media (max-width: 1200px) {
            .container {
                padding: 0 30px;
            }
            
            .hero-title {
                font-size: 3.2rem;
            }
            
            .section-title h2 {
                font-size: 2.8rem;
            }
            
            .carousel-slide {
                min-width: calc(50% - 10px);
            }
            
            .nav-links > li > a {
                padding: 20px 15px;
            }
        }

        @media (max-width: 992px) {
            .profile-grid,
            .certificate-content,
            .delivery-container,
            .contact-grid {
                grid-template-columns: 1fr;
                gap: 40px;
            }
            
            .hero-title {
                font-size: 2.8rem;
            }
            
            .hero-stats {
                flex-wrap: wrap;
                gap: 30px;
            }
            
            .profile-content {
                padding-right: 0;
            }
            
            .mobile-menu-btn {
                display: block;
            }
            
            .main-nav {
                position: fixed;
                top: 0;
                right: -300px;
                width: 300px;
                height: 100vh;
                background: var(--primary);
                flex-direction: column;
                padding: 80px 30px 30px;
                transition: var(--transition);
                z-index: 1000;
            }
            
            .main-nav.active {
                right: 0;
            }
            
            .nav-links {
                flex-direction: column;
                width: 100%;
            }
            
            .nav-links > li > a {
                padding: 15px 0;
                border-bottom: 1px solid rgba(255, 255, 255, 0.1);
            }
            
            .header-top {
                display: none;
            }

            .reviews-gallery-btn {
                right: 10px;
                padding: 10px 15px;
                height: 140px;
                font-size: 0.9rem;
            }

            /* Adjust for mobile fixed nav */
            .executive-hero {
                margin-top: 80px;
            }

            section[id] {
                scroll-margin-top: 100px;
            }

            html {
                scroll-padding-top: 100px;
            }
        }

        @media (max-width: 768px) {
            .section {
                padding: 70px 0;
            }
            
            .section-title h2 {
                font-size: 2.2rem;
            }
            
            .hero-title {
                font-size: 2.2rem;
            }
            
            .hero-subtitle {
                font-size: 1.1rem;
            }
            
            .address-card {
                padding: 40px 20px;
            }
            
            .address-content h3 {
                font-size: 1.8rem;
            }
            
            .carousel-slide {
                min-width: calc(100% - 20px);
            }
            
            .carousel-track-container {
                margin: 0 20px;
            }
            
            .carousel-btn {
                width: 40px;
                height: 40px;
                font-size: 1.2rem;
            }
            
            .service-gallery-item {
                height: 350px;
            }
            
            .gallery-track-container {
                margin: 0 40px;
            }
            
            .gallery-btn {
                width: 40px;
                height: 40px;
                font-size: 1rem;
            }
            
            .certificate-image {
                height: 250px;
            }
            
            .certificate-caption {
                padding: 15px;
            }
            
            .certificate-caption h5 {
                font-size: 1.1rem;
            }
            
            .whatsapp-btn {
                width: 50px;
                height: 50px;
                bottom: 20px;
                right: 20px;
                font-size: 1.5rem;
            }

            .reviews-gallery-btn {
                display: none;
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

        @media (max-width: 480px) {
            .container {
                padding: 0 20px;
            }
            
            .hero-title {
                font-size: 1.8rem;
            }
            
            .section-title h2 {
                font-size: 1.8rem;
            }
            
            .profile-image,
            .delivery-image {
                height: 300px;
            }
            
            .carousel-container {
                 padding: 0 20px;
            }

            .carousel-track-container {
                margin: 0 10px;
            }

            .carousel-slide img {
                width: 100%;
                height: auto;
                object-fit: cover;
            }
            
            .service-gallery-item {
                height: 300px;
            }
            
            .service-gallery-overlay {
                padding: 20px;
            }
            
            .service-gallery-overlay h3 {
                font-size: 1.3rem;
            }
            
            .gallery-track-container {
                margin: 0 30px;
            }
            
            .gallery-btn {
                width: 35px;
                height: 35px;
            }
            
            .certificate-image {
                height: 200px;
            }
            
            .certificate-caption h5 {
                font-size: 1rem;
            }
            
            .certificate-caption p {
                font-size: 0.9rem;
            }
            
            img {
                max-width: 100%;
                height: auto;
                display: block;
            }
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <!-- Reviews & Gallery Floating Button -->
        <a href="Services.aspx" class="reviews-gallery-btn">
            <i class="fas fa-star"></i>
            <span>Reviews & Gallery</span>
            <i class="fas fa-images"></i>
        </a>

        <header class="corporate-header">
            <!-- Main Header with Navigation -->
            <div class="header-main">
                <div class="container">
                    <div class="header-content">
                        <div class="corporate-logo">
                            <div class="logo-container">
                                <img src="images/stemelalogo.png" alt="Stemela Taxi Logo" 
                                     onerror="this.onerror=null; this.src='data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjAwIiBoZWlnaHQ9IjYwIiB2aWV3Qm94PSIwIDAgMjAwIDYwIiBmaWxsPSJub25lIiB4bWxucz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciPjxyZWN0IHdpZHRoPSIyMDAiIGhlaWdodD0iNjAiIHJ4PSIxMiIgZmlsbD0iI2ZmZmZmZiIvPjxwYXRoIGQ9Ik00MCAyMEg2MFY0MEg0MFYyMFoiIGZpbGw9IiNGQjZCMzUiLz48dGV4dCB4PSI3MCIgeT0iMzUiIGZvbnQtZmFtaWx5PSJNb250c2VycmF0IiBmb250LXNpemU9IjE0IiBmaWxsPSIjMUExQTFBIiBmb250LXdlaWdodD0iNzAwIj5TVEVNRUxBIFRBWElzL3R5IEx0ZDwvdGV4dD48L3N2Zz4=';"
                                     style="height: 60px; width: auto;" />
                            </div>
                            <div class="logo-text">
                                <div class="logo-main">STEMELA TAXI (Pty) Ltd</div>
                                <div class="logo-tagline">Professional Vehicle Financial Services</div>
                            </div>
                        </div>

                        <!-- Main Navigation -->
                        <nav class="main-nav" id="mainNav">
                            <ul class="nav-links">
                                <li><a href="#home" class="active"><i class="fas fa-home"></i> HOME</a></li>
                                <li><a href="#services"><i class="fas fa-images"></i> SERVICES GALLERY</a></li>
                                <li><a href="#profile"><i class="fas fa-building"></i> COMPANY PROFILE</a></li>
                                <li><a href="#certificate"><i class="fas fa-certificate"></i> CIPC CERTIFICATE</a></li>
                                <li><a href="#delivery"><i class="fas fa-truck"></i> SERVICE DELIVERY</a></li>
                                <li><a href="#contact"><i class="fas fa-phone"></i> CONTACT US</a></li>
                            </ul>
                        </nav>

                        <!-- Mobile Menu Button -->
                        <button class="mobile-menu-btn" onclick="toggleMobileMenu()" type="button" aria-label="Toggle menu">
                            <i class="fas fa-bars"></i>
                        </button>
                    </div>
                </div>
            </div>
        </header>

        <!-- Hero Section - Fixed Structure -->
        <section class="executive-hero" id="home">
            <div class="container">
                <div class="hero-container">
                    <div class="hero-badge">
                        <i class="fas fa-shield-alt"></i>
                        <span>ESTABLISHED 2020 | CIPC COMPLIANT</span>
                    </div>
                    
                    <h1 class="hero-title">
                        Professional Vehicle Financial Intermediary Services
                    </h1>
                    
                    <p class="hero-subtitle">
                        Connecting vehicle sellers and buyers with secure, efficient financial solutions. 
                        Registered with CIPC (K0202686200) since November 2020.
                    </p>
                    
                    <div class="hero-buttons" style="display: flex; gap: 20px; margin-top: 40px; flex-wrap: wrap;">
                        <button class="btn" onclick="callNow()" type="button">
                            <i class="fas fa-phone"></i> Call Now
                        </button>
                        <button class="btn btn-secondary" onclick="scrollToSection('services')" type="button">
                            <i class="fas fa-images"></i> View Our Services
                        </button>
                        <button class="btn" onclick="openWhatsApp()" style="background: #25D366;" type="button">
                            <i class="fab fa-whatsapp"></i> WhatsApp Us
                        </button>
                        <a href="Services.aspx" class="btn" style="background: linear-gradient(135deg, var(--gold), #FFA500);">
                            <i class="fas fa-star"></i> Reviews & Gallery
                        </a>
                    </div>
                    
                    <div class="hero-stats">
                        <div class="stat-item">
                            <div class="stat-number">
                                <i class="fas fa-certificate"></i>
                                2020
                            </div>
                            <div class="stat-label">Company Established</div>
                        </div>
                        <div class="stat-item">
                            <div class="stat-number">
                                <i class="fas fa-shield-alt"></i>
                                100%
                            </div>
                            <div class="stat-label">Secure Transactions</div>
                        </div>
                        <div class="stat-item">
                            <div class="stat-number">
                                <i class="fas fa-handshake"></i>
                                CIPC
                            </div>
                            <div class="stat-label">Registered Company</div>
                        </div>
                    </div>
                </div>
            </div>
        </section>

        <!-- Services Gallery Section -->
        <section class="section services-gallery-section" id="services">
            <div class="container">
                <div class="section-title">
                    <span class="section-subtitle">Our Services</span>
                    <h2>Professional Service Gallery</h2>
                    <p>View our comprehensive range of vehicle financial intermediary services</p>
                </div>
                
                <div class="carousel-container">
                    <button class="carousel-btn prev-btn" onclick="scrollCarousel(-1)" type="button">
                        <i class="fas fa-chevron-left"></i>
                    </button>
                    
                    <button class="carousel-btn next-btn" onclick="scrollCarousel(1)" type="button">
                        <i class="fas fa-chevron-right"></i>
                    </button>
                    
                    <div class="carousel-track-container">
                        <div class="carousel-track" id="carouselTrack">
                            <div class="carousel-slide">
                                <div class="service-gallery-item">
                                    <div class="service-gallery-image">
                                        <img src="images/taxi1.jpg" alt="Vehicle Transaction Services" 
                                             onerror="this.onerror=null; this.src='https://images.unsplash.com/photo-1552519507-da3b142c6e3d?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80'">
                                        <div class="service-gallery-overlay">
                                            <h3>Vehicle Transaction Management</h3>
                                            <p>Secure and efficient handling of vehicle sales and purchase transactions with full documentation support.</p>
                                        </div>
                                    </div>
                                </div>
                            </div>
                            
                            <div class="carousel-slide">
                                <div class="service-gallery-item">
                                    <div class="service-gallery-image">
                                        <img src="images/taxi2.jpg" alt="Financial Documentation" 
                                             onerror="this.onerror=null; this.src='https://images.unsplash.com/photo-1554224155-8d04cb21cd6c?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80'">
                                        <div class="service-gallery-overlay">
                                            <h3>Financial Documentation</h3>
                                            <p>Complete documentation processing including loan applications, agreements, and legal paperwork.</p>
                                        </div>
                                    </div>
                                </div>
                            </div>
                            
                            <div class="carousel-slide">
                                <div class="service-gallery-item">
                                    <div class="service-gallery-image">
                                        <img src="images/taxi4.jpg" alt="Escrow Services" 
                                             onerror="this.onerror=null; this.src='https://images.unsplash.com/photo-1561518776-e76a5e48f731?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80'">
                                        <div class="service-gallery-overlay">
                                            <h3>Escrow Services</h3>
                                            <p>Secure escrow services for vehicle transactions ensuring safe transfer of funds and ownership.</p>
                                        </div>
                                    </div>
                                </div>
                            </div>
                            
                            <div class="carousel-slide">
                                <div class="service-gallery-item">
                                    <div class="service-gallery-image">
                                        <img src="images/taxi6.jpg" alt="Corporate Vehicle Services" 
                                             onerror="this.onerror=null; this.src='https://images.unsplash.com/photo-1580273916550-e323be2ae537?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80'">
                                        <div class="service-gallery-overlay">
                                            <h3>Corporate Vehicle Services</h3>
                                            <p>Specialized services for corporate clients including fleet management and bulk transactions.</p>
                                        </div>
                                    </div>
                                </div>
                            </div>
                            
                            <div class="carousel-slide">
                                <div class="service-gallery-item">
                                    <div class="service-gallery-image">
                                        <img src="images/taxi9.jpg" alt="Consultation Services" 
                                             onerror="this.onerror=null; this.src='https://images.unsplash.com/photo-1553877522-43269d4ea984?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80'">
                                        <div class="service-gallery-overlay">
                                            <h3>Financial Consultation</h3>
                                            <p>Expert financial advice and consultation for vehicle purchases and financing options.</p>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                    
                    <div class="carousel-indicators" id="carouselIndicators">
                        <button class="indicator active" onclick="goToSlide(0)" type="button"></button>
                        <button class="indicator" onclick="goToSlide(1)" type="button"></button>
                        <button class="indicator" onclick="goToSlide(2)" type="button"></button>
                        <button class="indicator" onclick="goToSlide(3)" type="button"></button>
                        <button class="indicator" onclick="goToSlide(4)" type="button"></button>
                    </div>
                </div>
            </div>
        </section>

        <!-- Company Profile Section -->
        <section class="section company-profile-section" id="profile">
            <div class="container">
                <div class="section-title">
                    <span class="section-subtitle">About Us</span>
                    <h2>Company Profile</h2>
                    <p>Learn about our commitment to excellence in vehicle financial services</p>
                </div>
                
                <div class="profile-grid">
                    <div class="profile-image">
                        <img src="images/taxi3.jpg" alt="Stemela Taxi Company Profile" 
                             onerror="this.onerror=null; this.src='https://images.unsplash.com/photo-1556761175-b413da4baf72?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80'">
                    </div>
                    
                    <div class="profile-content">
                        <div class="profile-badge">
                            <i class="fas fa-building"></i>
                            <span>ESTABLISHED 2020</span>
                        </div>
                        
                        <h2 style="font-size: 2.5rem; color: var(--primary); margin-bottom: 25px;">
                            Professional Vehicle Financial Intermediary
                        </h2>
                        
                        <p style="font-size: 1.1rem; line-height: 1.8; color: var(--text-light); margin-bottom: 25px;">
                            Stemela Taxi (Pty) Ltd is a registered vehicle financial intermediary company 
                            specializing in connecting vehicle sellers and buyers with secure, efficient 
                            financial solutions.
                        </p>
                        
                        <p style="font-size: 1.1rem; line-height: 1.8; color: var(--text-light); margin-bottom: 25px;">
                            Our team of experienced professionals is dedicated to providing exceptional 
                            service, ensuring that every transaction is handled with the utmost care 
                            and professionalism.
                        </p>
                        
                        <div style="display: grid; grid-template-columns: repeat(2, 1fr); gap: 25px; margin-top: 40px;">
                            <div style="background: var(--white); padding: 25px; border-radius: 10px; box-shadow: var(--shadow);">
                                <div style="width: 50px; height: 50px; background: linear-gradient(135deg, var(--primary), var(--primary-light)); border-radius: 10px; display: flex; align-items: center; justify-content: center; margin-bottom: 15px;">
                                    <i class="fas fa-shield-alt" style="color: var(--white); font-size: 1.5rem;"></i>
                                </div>
                                <h4 style="font-size: 1.2rem; color: var(--primary); margin-bottom: 10px;">Secure Transactions</h4>
                                <p style="font-size: 0.95rem; color: var(--text-light);">100% secure and compliant transactions</p>
                            </div>
                            
                            <div style="background: var(--white); padding: 25px; border-radius: 10px; box-shadow: var(--shadow);">
                                <div style="width: 50px; height: 50px; background: linear-gradient(135deg, var(--secondary), var(--secondary-dark)); border-radius: 10px; display: flex; align-items: center; justify-content: center; margin-bottom: 15px;">
                                    <i class="fas fa-clock" style="color: var(--white); font-size: 1.5rem;"></i>
                                </div>
                                <h4 style="font-size: 1.2rem; color: var(--primary); margin-bottom: 10px;">Fast Processing</h4>
                                <p style="font-size: 0.95rem; color: var(--text-light);">Quick and efficient service delivery</p>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </section>

        <!-- CIPC Certificate Section -->
        <section class="section certificate-section" id="certificate">
            <div class="container">
                <div class="section-title">
                    <span class="section-subtitle">Legal Compliance</span>
                    <h2>CIPC Company Registration</h2>
                    <p>Officially registered with the Companies and Intellectual Property Commission</p>
                </div>
                
                <div class="certificate-container">
                    <div class="certificate-header">
                        <h3><i class="fas fa-certificate"></i> Company Registration Details</h3>
                    </div>
                    
                    <div class="certificate-content">
                        <div class="certificate-details">
                            <div class="certificate-item">
                                <div class="certificate-label">Company Name</div>
                                <div class="certificate-value">Stemela Taxi (Pty) Ltd</div>
                            </div>
                            
                            <div class="certificate-item">
                                <div class="certificate-label">Registration Number</div>
                                <div class="certificate-value">K0202686200</div>
                            </div>
                            
                            <div class="certificate-item">
                                <div class="certificate-label">Registration Date</div>
                                <div class="certificate-value">November 2020</div>
                            </div>
                            
                            <div class="certificate-item">
                                <div class="certificate-label">Company Status</div>
                                <div class="certificate-value">Active and in Good Standing</div>
                            </div>
                            
                            <div class="certificate-item">
                                <div class="certificate-label">Company Type</div>
                                <div class="certificate-value">Private Company (Pty) Ltd</div>
                            </div>
                            
                            <div class="certificate-item">
                                <div class="certificate-label">Registered Address</div>
                                <div class="certificate-value">10829 Lurie Road, Mayfield Village, Gauteng</div>
                            </div>
                        </div>
                        
                        <div class="certificate-details">
                            <div class="certificate-item">
                                <div class="certificate-label">Directors</div>
                                <div class="certificate-value">Registered and Compliant</div>
                            </div>
                            
                            <div class="certificate-item">
                                <div class="certificate-label">Annual Returns</div>
                                <div class="certificate-value">Up to Date</div>
                            </div>
                            
                            <div class="certificate-item">
                                <div class="certificate-label">Tax Compliance</div>
                                <div class="certificate-value">SARS Registered and Compliant</div>
                            </div>
                            
                            <div class="certificate-item">
                                <div class="certificate-label">Industry</div>
                                <div class="certificate-value">Vehicle Financial Intermediary Services</div>
                            </div>
                            
                            <div class="certificate-item">
                                <div class="certificate-label">CIPC Status</div>
                                <div class="certificate-value">Verified and Active</div>
                            </div>
                        </div>
                        
                        <div class="certificate-gallery-container">
                            <div class="certificate-gallery">
                                <div class="gallery-track-container">
                                    <div class="gallery-track" id="certificateGalleryTrack">
                                        <div class="gallery-slide">
                                            <div class="certificate-image-card">
                                                <div class="certificate-image">
                                                    <img src="images/closeup.jpg" alt="Tax Compliance Certificate" 
                                                         onerror="this.onerror=null; this.src='https://images.unsplash.com/photo-1554224155-6726b3ff858f?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80'">
                                                </div>
                                                <div class="certificate-caption">
                                                    <h5>Tax Compliance Certificate</h5>
                                                    <p>SARS Tax Compliance Status</p>
                                                    <small>Tax Number: Registered and Compliant</small>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                                
                                <div class="gallery-indicators" id="certificateGalleryIndicators">
                                    <button class="gallery-indicator active" onclick="goToCertificateSlide(0)" type="button"></button>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </section>

        <!-- Service Delivery Section -->
        <section class="section delivery-section" id="delivery">
            <div class="container">
                <div class="section-title">
                    <span class="section-subtitle">Our Process</span>
                    <h2>Service Delivery Process</h2>
                    <p>How we deliver professional vehicle financial intermediary services</p>
                </div>
                
                <div class="delivery-container">
                    <div class="delivery-image">
                        <img src="images/owner1.jpg" alt="Service Delivery Process" 
                             onerror="this.onerror=null; this.src='https://images.unsplash.com/photo-1558618666-fcd25c85cd64?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80'">
                        <div class="delivery-badge">
                            <i class="fas fa-truck"></i> Fast Delivery
                        </div>
                    </div>
                    
                    <div class="delivery-content">
                        <h3>Our Service Delivery Approach</h3>
                        <p style="font-size: 1.1rem; line-height: 1.8; color: var(--text-light); margin-bottom: 25px;">
                            At Stemela Taxi (Pty) Ltd, we follow a systematic and professional approach 
                            to ensure efficient service delivery for all vehicle financial transactions.
                        </p>
                        
                        <ul class="delivery-features">
                            <li>
                                <i class="fas fa-search"></i>
                                <div>
                                    <h4 style="font-size: 1.2rem; color: var(--primary); margin-bottom: 8px;">Initial Consultation</h4>
                                    <p style="color: var(--text-light); font-size: 1rem;">We begin with a detailed consultation to understand your specific vehicle financial needs and requirements.</p>
                                </div>
                            </li>
                            
                            <li>
                                <i class="fas fa-file-contract"></i>
                                <div>
                                    <h4 style="font-size: 1.2rem; color: var(--primary); margin-bottom: 8px;">Documentation Processing</h4>
                                    <p style="color: var(--text-light); font-size: 1rem;">Our team handles all necessary documentation, ensuring compliance with legal and financial regulations.</p>
                                </div>
                            </li>
                            
                            <li>
                                <i class="fas fa-handshake"></i>
                                <div>
                                    <h4 style="font-size: 1.2rem; color: var(--primary); margin-bottom: 8px;">Transaction Facilitation</h4>
                                    <p style="color: var(--text-light); font-size: 1rem;">We facilitate secure transactions between buyers and sellers, ensuring smooth financial transfers.</p>
                                </div>
                            </li>
                            
                            <li>
                                <i class="fas fa-tasks"></i>
                                <div>
                                    <h4 style="font-size: 1.2rem; color: var(--primary); margin-bottom: 8px;">Follow-up & Support</h4>
                                    <p style="color: var(--text-light); font-size: 1rem;">We provide ongoing support and follow-up services to ensure complete satisfaction.</p>
                                </div>
                            </li>
                        </ul>
                    </div>
                </div>
            </div>
        </section>

        <!-- New Address Section -->
        <section class="section address-section" id="address">
            <div class="container">
                <div class="address-card">
                    <div class="address-icon">
                        <i class="fas fa-map-marker-alt"></i>
                    </div>
                    
                    <h3>Our New Business Address</h3>
                    <p>We are pleased to announce our new business premises:</p>
                    <p class="highlight">10829 Lurie Road, Mayfield Village</p>
                    <p>Gauteng, South Africa</p>
                    
                    <div style="margin-top: 40px;">
                        <button class="btn" onclick="getDirections()" style="background: rgba(255, 255, 255, 0.2); border: 2px solid var(--white);" type="button">
                            <i class="fas fa-directions"></i> Get Directions
                        </button>
                    </div>
                </div>
            </div>
        </section>

        <!-- Contact Section -->
        <section class="section contact-section" id="contact">
            <div class="container">
                <div class="section-title">
                    <span class="section-subtitle">Get In Touch</span>
                    <h2>Contact Us</h2>
                    <p>Get in touch for professional vehicle financial intermediary services</p>
                </div>
                
                <div class="contact-grid">
                    <div class="contact-info-card">
                        <h3 style="color: var(--primary); margin-bottom: 40px; font-size: 1.8rem;">
                            <i class="fas fa-building"></i> Contact Information
                        </h3>
                        
                        <div class="contact-item">
                            <i class="fas fa-map-marker-alt"></i>
                            <div>
                                <h4>Business Address</h4>
                                <p>10829 Lurie Road<br>Mayfield Village<br>Gauteng, South Africa</p>
                            </div>
                        </div>
                        
                        <div class="contact-item">
                            <i class="fas fa-phone"></i>
                            <div>
                                <h4>Phone Number</h4>
                                <p>+27 67 751 8230</p>
                                <small style="color: var(--text-light);">Available during business hours</small>
                            </div>
                        </div>
                        
                        <div class="contact-item">
                            <i class="fas fa-envelope"></i>
                            <div>
                                <h4>Email Address</h4>
                                <p>Odwastemela94@gmail.com</p>
                            </div>
                        </div>
                        
                        <div class="contact-item">
                            <i class="fas fa-clock"></i>
                            <div>
                                <h4>Business Hours</h4>
                                <p>Monday - Friday: 7:00 AM - 4:30 PM<br>Saturday - Sunday: Closed</p>
                            </div>
                        </div>
                        
                        <div class="contact-item">
                            <i class="fas fa-globe"></i>
                            <div>
                                <h4>Service Area</h4>
                                <p>Gauteng Province<br>Nationwide Services Available</p>
                            </div>
                        </div>
                    </div>
                    
                    <div>
                        <h3 style="font-size: 2rem; color: var(--primary); margin-bottom: 30px;">
                            Send Us a Message
                        </h3>
                        <p style="color: var(--text-light); margin-bottom: 40px; line-height: 1.8;">
                            Have questions about our services? Send us a message and our team will 
                            get back to you as soon as possible.
                        </p>
                        
                        <div style="background: var(--white); padding: 40px; border-radius: var(--border-radius); box-shadow: var(--shadow);">
                            <div class="form-group">
                                <label>Full Name *</label>
                                <asp:TextBox ID="txtName" runat="server" CssClass="form-control" 
                                    placeholder="Your full name"></asp:TextBox>
                                <asp:RequiredFieldValidator ID="rfvName" runat="server" 
                                    ControlToValidate="txtName" ErrorMessage="Name is required" 
                                    CssClass="text-danger" Display="Dynamic"></asp:RequiredFieldValidator>
                            </div>
                            
                            <div class="form-group">
                                <label>Email Address *</label>
                                <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" TextMode="Email"
                                    placeholder="your@email.com"></asp:TextBox>
                                <asp:RequiredFieldValidator ID="rfvEmail" runat="server" 
                                    ControlToValidate="txtEmail" ErrorMessage="Email is required" 
                                    CssClass="text-danger" Display="Dynamic"></asp:RequiredFieldValidator>
                                <asp:RegularExpressionValidator ID="revEmail" runat="server"
                                    ControlToValidate="txtEmail" ErrorMessage="Invalid email format"
                                    ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*"
                                    CssClass="text-danger" Display="Dynamic"></asp:RegularExpressionValidator>
                            </div>
                            
                            <div class="form-group">
                                <label>Phone Number</label>
                                <asp:TextBox ID="txtPhone" runat="server" CssClass="form-control" 
                                    placeholder="+27 67 751 8230"></asp:TextBox>
                            </div>
                            
                            <div class="form-group">
                                <label>Service Required *</label>
                                <asp:DropDownList ID="ddlServiceType" runat="server" CssClass="form-control">
                                    <asp:ListItem Value="">Select Service</asp:ListItem>
                                    <asp:ListItem Value="transaction">Vehicle Transaction</asp:ListItem>
                                    <asp:ListItem Value="documentation">Documentation Assistance</asp:ListItem>
                                    <asp:ListItem Value="escrow">Escrow Services</asp:ListItem>
                                    <asp:ListItem Value="corporate">Corporate Services</asp:ListItem>
                                </asp:DropDownList>
                                <asp:RequiredFieldValidator ID="rfvServiceType" runat="server"
                                    ControlToValidate="ddlServiceType" InitialValue=""
                                    ErrorMessage="Please select a service" 
                                    CssClass="text-danger" Display="Dynamic"></asp:RequiredFieldValidator>
                            </div>
                            
                            <div class="form-group">
                                <label>Message *</label>
                                <asp:TextBox ID="txtMessage" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="5"
                                    placeholder="Tell us about your vehicle transaction needs..."></asp:TextBox>
                                <asp:RequiredFieldValidator ID="rfvMessage" runat="server"
                                    ControlToValidate="txtMessage" ErrorMessage="Message is required"
                                    CssClass="text-danger" Display="Dynamic"></asp:RequiredFieldValidator>
                            </div>
                            
                            <asp:Button ID="btnSubmitMessage" runat="server" 
                                Text="Send Message" 
                                CssClass="btn" style="width: 100%;"
                                OnClick="btnSubmitMessage_Click" />
                            
                            <asp:Label ID="lblMessage" runat="server" CssClass="message-label"></asp:Label>
                            
                            <!-- Validation Summary -->
                            <asp:ValidationSummary ID="ValidationSummary1" runat="server" 
                                CssClass="text-danger" DisplayMode="BulletList" 
                                HeaderText="Please fix the following errors:" />
                        </div>
                    </div>
                </div>
            </div>
        </section>

        <!-- Corporate Footer -->
        <footer class="corporate-footer">
            <div class="container">
                <div class="footer-content">
                    <div class="footer-column">
                        <h3>About Stemela Taxi</h3>
                        <p style="color: rgba(255, 255, 255, 0.8); line-height: 1.7; margin-bottom: 20px;">
                            Professional vehicle financial intermediary services connecting buyers and sellers with secure, efficient financial solutions.
                        </p>
                        <div style="display: flex; gap: 15px; margin-top: 20px;">
                            <a href="#" style="width: 40px; height: 40px; background: rgba(255, 255, 255, 0.1); border-radius: 50%; display: flex; align-items: center; justify-content: center; color: var(--white); text-decoration: none; transition: var(--transition);">
                                <i class="fab fa-facebook-f"></i>
                            </a>
                            <a href="#" style="width: 40px; height: 40px; background: rgba(255, 255, 255, 0.1); border-radius: 50%; display: flex; align-items: center; justify-content: center; color: var(--white); text-decoration: none; transition: var(--transition);">
                                <i class="fab fa-linkedin-in"></i>
                            </a>
                            <a href="#" style="width: 40px; height: 40px; background: rgba(255, 255, 255, 0.1); border-radius: 50%; display: flex; align-items: center; justify-content: center; color: var(--white); text-decoration: none; transition: var(--transition);">
                                <i class="fab fa-twitter"></i>
                            </a>
                        </div>
                    </div>
                    
                    <div class="footer-column">
                        <h3>Quick Links</h3>
                        <ul class="footer-links">
                            <li><a href="#home"><i class="fas fa-chevron-right"></i> Home</a></li>
                            <li><a href="#services"><i class="fas fa-chevron-right"></i> Services Gallery</a></li>
                            <li><a href="#profile"><i class="fas fa-chevron-right"></i> Company Profile</a></li>
                            <li><a href="#certificate"><i class="fas fa-chevron-right"></i> CIPC Certificate</a></li>
                            <li><a href="#delivery"><i class="fas fa-chevron-right"></i> Service Delivery</a></li>
                            <li><a href="#contact"><i class="fas fa-chevron-right"></i> Contact Us</a></li>
                            <li><a href="reviews-gallery.aspx"><i class="fas fa-chevron-right"></i> Reviews & Gallery</a></li>
                        </ul>
                    </div>
                    
                    <div class="footer-column">
                        <h3>Our Services</h3>
                        <ul class="footer-links">
                            <li><a href="#"><i class="fas fa-chevron-right"></i> Vehicle Transactions</a></li>
                            <li><a href="#"><i class="fas fa-chevron-right"></i> Financial Documentation</a></li>
                            <li><a href="#"><i class="fas fa-chevron-right"></i> Escrow Services</a></li>
                            <li><a href="#"><i class="fas fa-chevron-right"></i> Corporate Services</a></li>
                            <li><a href="#"><i class="fas fa-chevron-right"></i> Financial Consultation</a></li>
                            <li><a href="#"><i class="fas fa-chevron-right"></i> Legal Compliance</a></li>
                        </ul>
                    </div>
                    
                    <div class="footer-column">
                        <h3>Contact Info</h3>
                        <div class="footer-contact">
                            <p style="margin-bottom: 15px; display: flex; align-items: flex-start; gap: 10px;">
                                <i class="fas fa-map-marker-alt" style="color: var(--secondary);"></i>
                                <span>10829 Lurie Road, Mayfield Village, Gauteng</span>
                            </p>
                            <p style="margin-bottom: 15px; display: flex; align-items: center; gap: 10px;">
                                <i class="fas fa-phone" style="color: var(--secondary);"></i>
                                <span>+27 67 751 8230</span>
                            </p>
                            <p style="margin-bottom: 15px; display: flex; align-items: center; gap: 10px;">
                                <i class="fas fa-envelope" style="color: var(--secondary);"></i>
                                <span>Odwastemela94@gmail.com</span>
                            </p>
                            <p style="display: flex; align-items: center; gap: 10px;">
                                <i class="fas fa-clock" style="color: var(--secondary);"></i>
                                <span>Mon-Fri: 7:00 AM - 4:30 PM</span>
                            </p>
                        </div>
                    </div>
                </div>
                
                <div class="footer-bottom">
                    <div style="display: flex; justify-content: space-between; align-items: center; flex-wrap: wrap; gap: 20px;">
                        <div>
                            <p>&copy; <script>document.write(new Date().getFullYear());</script> Stemela Taxi (Pty) Ltd. All rights reserved.</p>
                            <p style="font-size: 0.8rem; margin-top: 5px;">CIPC Registration Number: K0202686200</p>
                        </div>
                        <div>
                            <p style="display: flex; align-items: center; gap: 10px;">
                                <i class="fas fa-shield-alt" style="color: var(--secondary);"></i>
                                <span>Secured &amp; Compliant</span>
                            </p>
                        </div>
                    </div>
                </div>
            </div>
        </footer>

        <!-- WhatsApp Button -->
        <a href="javascript:void(0);" class="whatsapp-btn" onclick="openWhatsApp()">
            <i class="fab fa-whatsapp"></i>
        </a>
    </form>

    <script>
        // ===== GLOBAL VARIABLES =====
        let currentSlide = 0;
        let currentCertificateSlide = 0;
        let mainInterval, certificateInterval;

        // ===== UTILITY FUNCTIONS =====
        function scrollToSection(sectionId) {
            const targetElement = document.getElementById(sectionId);
            if (targetElement) {
                window.scrollTo({
                    top: targetElement.offsetTop - 120,
                    behavior: 'smooth'
                });
            }
            return false;
        }

        function callNow() {
            window.location.href = 'tel:+27677518230';
        }

        function openWhatsApp() {
            const phoneNumber = '27677518230';
            const message = 'Hello Stemela Taxi, I would like to inquire about your services.';
            const url = `https://wa.me/${phoneNumber}?text=${encodeURIComponent(message)}`;
            window.open(url, '_blank');
        }

        function getDirections() {
            const address = '10829 Lurie Road, Mayfield Village, Gauteng, South Africa';
            const encodedAddress = encodeURIComponent(address);
            window.open(`https://www.google.com/maps/search/?api=1&query=${encodedAddress}`, '_blank');
        }

        // ===== CAROUSEL FUNCTIONS =====
        function updateCarousel() {
            const track = document.getElementById('carouselTrack');
            const slides = document.querySelectorAll('.carousel-slide');
            const indicators = document.querySelectorAll('.carousel-indicators .indicator');

            if (!track || !slides.length) return;

            const slideWidth = slides[0].offsetWidth;
            const gap = 20;
            const moveDistance = (slideWidth + gap) * currentSlide;

            track.style.transform = `translateX(-${moveDistance}px)`;

            indicators.forEach((indicator, index) => {
                if (indicator) {
                    indicator.classList.toggle('active', index === currentSlide);
                }
            });
        }

        function scrollCarousel(direction) {
            const slides = document.querySelectorAll('.carousel-slide');
            if (!slides.length) return;

            const slidesPerView = window.innerWidth >= 1200 ? 3 : window.innerWidth >= 768 ? 2 : 1;
            const maxSlide = Math.max(0, slides.length - slidesPerView);

            currentSlide += direction;

            if (currentSlide < 0) {
                currentSlide = maxSlide;
            } else if (currentSlide > maxSlide) {
                currentSlide = 0;
            }

            updateCarousel();
        }

        function goToSlide(index) {
            const slides = document.querySelectorAll('.carousel-slide');
            if (index >= 0 && index < slides.length) {
                currentSlide = index;
                updateCarousel();
            }
        }

        // ===== CERTIFICATE GALLERY FUNCTIONS =====
        function updateCertificateGallery() {
            const track = document.getElementById('certificateGalleryTrack');
            const slides = document.querySelectorAll('.gallery-slide');
            const indicators = document.querySelectorAll('.gallery-indicators .gallery-indicator');

            if (!track || !slides.length) return;

            const slideWidth = slides[0].offsetWidth;
            const gap = 20;
            const moveDistance = (slideWidth + gap) * currentCertificateSlide;

            track.style.transform = `translateX(-${moveDistance}px)`;

            indicators.forEach((indicator, index) => {
                if (indicator) {
                    indicator.classList.toggle('active', index === currentCertificateSlide);
                }
            });
        }

        function scrollCertificateGallery(direction) {
            const slides = document.querySelectorAll('.gallery-slide');
            if (!slides.length) return;

            currentCertificateSlide += direction;

            if (currentCertificateSlide < 0) {
                currentCertificateSlide = slides.length - 1;
            } else if (currentCertificateSlide >= slides.length) {
                currentCertificateSlide = 0;
            }

            updateCertificateGallery();
        }

        function goToCertificateSlide(index) {
            const slides = document.querySelectorAll('.gallery-slide');
            if (index >= 0 && index < slides.length) {
                currentCertificateSlide = index;
                updateCertificateGallery();
            }
        }

        // ===== NAVIGATION FUNCTIONS =====
        function toggleMobileMenu() {
            const nav = document.getElementById('mainNav');
            nav.classList.toggle('active');
        }

        // ===== INITIALIZATION =====
        document.addEventListener('DOMContentLoaded', function () {
            // Initialize carousels
            updateCarousel();
            updateCertificateGallery();

            // Add event listeners for navigation
            document.querySelectorAll('.nav-links a').forEach(link => {
                link.addEventListener('click', function (e) {
                    e.preventDefault();
                    const targetId = this.getAttribute('href').substring(1);
                    scrollToSection(targetId);

                    // Close mobile menu if open
                    const nav = document.getElementById('mainNav');
                    nav.classList.remove('active');
                });
            });

            // Auto-scroll main carousel
            mainInterval = setInterval(() => {
                scrollCarousel(1);
            }, 5000);

            // Auto-scroll certificate gallery
            certificateInterval = setInterval(() => {
                scrollCertificateGallery(1);
            }, 7000);

            // Add scroll spy for active navigation
            window.addEventListener('scroll', function () {
                const sections = document.querySelectorAll('section[id]');
                const navLinks = document.querySelectorAll('.nav-links a');

                let current = '';
                sections.forEach(section => {
                    const sectionTop = section.offsetTop - 120;
                    const sectionHeight = section.clientHeight;
                    if (window.scrollY >= sectionTop && window.scrollY < sectionTop + sectionHeight) {
                        current = section.getAttribute('id');
                    }
                });

                navLinks.forEach(link => {
                    link.classList.remove('active');
                    if (link.getAttribute('href') === '#' + current) {
                        link.classList.add('active');
                    }
                });
            });

            // Close mobile menu when clicking outside
            document.addEventListener('click', function (e) {
                const nav = document.getElementById('mainNav');
                const menuBtn = document.querySelector('.mobile-menu-btn');
                if (nav && nav.classList.contains('active') && !nav.contains(e.target) && !menuBtn.contains(e.target)) {
                    nav.classList.remove('active');
                }
            });

            // Pause auto-scroll on hover
            const carouselContainer = document.querySelector('.carousel-track-container');
            if (carouselContainer) {
                carouselContainer.addEventListener('mouseenter', () => clearInterval(mainInterval));
                carouselContainer.addEventListener('mouseleave', () => {
                    mainInterval = setInterval(() => scrollCarousel(1), 5000);
                });
            }

            const certificateGallery = document.querySelector('.gallery-track-container');
            if (certificateGallery) {
                certificateGallery.addEventListener('mouseenter', () => clearInterval(certificateInterval));
                certificateGallery.addEventListener('mouseleave', () => {
                    certificateInterval = setInterval(() => scrollCertificateGallery(1), 7000);
                });
            }
        });

        // Handle window resize
        window.addEventListener('resize', function () {
            updateCarousel();
            updateCertificateGallery();
        });
    </script>
</body>
</html>