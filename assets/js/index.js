.slider_container {
    position: relative;
    overflow: hidden;
    margin: 20px 0;
}

.card_wrapper {
    display: flex;
    gap: 20px;
    overflow-x: auto;
    scroll-behavior: smooth;
    padding: 10px 0;
}

.card_wrapper::-webkit-scrollbar {
    display: none;
}

.arrow {
    position: absolute;
    top: 50%;
    transform: translateY(-50%);
    border: none;
    font-size: 2.5rem;
    color: white;
    cursor: pointer;
    z-index: 5;
    background: rgba(0,0,0,0.3);
    padding: 10px 15px;
    border-radius: 10%;
    transition: all 0.3s ease;
    opacity: 0; /* hidden initially */
    pointer-events: none; /* disable clicks when hidden */
}

.arrow:hover {
    background: rgba(0,0,0,0.6);
}

.left-arrow {
    left: 10px;
}

.right-arrow {
    right: 10px;
}

/* When arrow is active */
.arrow.active {
    opacity: 1;
    pointer-events: auto;
}
