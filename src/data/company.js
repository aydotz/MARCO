// MARCO CLEANING SERVICES - Centralized Company Configuration
// All contact details are stored here for reuse across the website

export const company = {
    name: 'MARCO CLEANING SERVICES',
    email: 'marcocleaningservices@gmail.com',
    phone: '+2348110377865',
    whatsapp: '2348110377865',
    whatsappUrl: 'https://wa.me/2348110377865',
    // Pre-filled enquiry message for WhatsApp
    whatsappMessage: 'Hello MARCO CLEANING SERVICES, I would like to enquire about your services.'
};

// Export helper to get formatted phone link
export const getPhoneLink = (number = company.phone) => `<a href="tel:${number}">${number}</a>`;

// Export helper to get mailto link
export const getMailtoLink = (email = company.email) => `<a href="mailto:${email}">${email}</a>`;

// Export helper to get WhatsApp link
export const getWhatsAppLink = (message = company.whatsappMessage) => `<a href="${company.whatsappUrl}?text=${encodeURIComponent(message)}">WhatsApp</a>`;

// Export helper to get floating WhatsApp button HTML
export const getFloatingWhatsAppButton = () => `
    <a href="${company.whatsappUrl}?text=${encodeURIComponent(company.whatsappMessage)}" 
       class="floating-whatsapp-btn"
       target="_blank"
       rel="noopener noreferrer">
        <svg width="40" height="40" viewBox="0 0 24 24" fill="currentColor">
            <path d="M2.17,2.17V2.5C2.17,4.42,4.06,6.31,6.09,7.38C8.59,8.91,10.83,10.22,12.5,10.88C13.5,11.18,14.5,11.55,15.34,11.89L17.69,12.73C19.36,13.52,20.67,14.58,21.5,16.05V20.5C21.5,21.6,21.13,22.32,20.21,22.32C18.87,22.32,17.53,21.68,16.45,20.82L15.61,19.78C14.97,19.5 14.37,19.35,13.82,19.31L10.58,18.55L10.58,18.55L7.91,15.43L5.79,13.09L3.92,11.53L2.52,9.95L2.17,9.67V2.17L2.17,2.17ZM18.75,4.5L14.92,7.96L13.17,6.67L15.98,4.55L14.32,3.17L18.75,4.5ZM12,5.67L8.26,8.87L10.15,11.09L14.32,8.75L16.83,10.45L12,5.67ZM12,5.67L15.74,9.41L18.75,12.3L17.2,13.58L15.29,11.77L12,5.67Z"/>
        </svg>
    </a>
`;