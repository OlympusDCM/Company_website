<template>
    <div class="productsSection">
        <div class="productsSection__content">
            <h2>Some of our customers and projects</h2>
            <p class="productsSection__hint">Select a project to see the details</p>
            <div class="mosaic">
                <div
                    v-for="(product, index) in products"
                    :key="product.name"
                    class="mosaic__item"
                    :class="{ 'is-open': openIndex === index }"
                    role="button"
                    tabindex="0"
                    :aria-expanded="openIndex === index"
                    @click="toggle(index)"
                    @keyup.enter="toggle(index)"
                    @keyup.space.prevent="toggle(index)"
                >
                    <div class="mosaic__image-card">
                        <img :src="getProductImage(product.img)" :alt="product.name" />
                        <div class="mosaic__overlay">
                            <span>{{ product.name }}</span>
                            <ion-icon class="mosaic__chevron" name="chevron-down-outline"></ion-icon>
                        </div>
                    </div>
                    <div class="mosaic__details">
                        <div class="mosaic__details-inner">
                            <p>{{ product.description }}</p>
                            <div class="mosaic__tags">
                                <span v-for="tag in product.tags" :key="tag">{{ tag }}</span>
                            </div>
                            <a
                                class="mosaic__link"
                                :href="product.url"
                                target="_blank"
                                rel="noopener noreferrer"
                                @click.stop
                            >
                                Visit site
                                <ion-icon name="open-outline"></ion-icon>
                            </a>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</template>

<script setup>
import { ref } from 'vue';

const openIndex = ref(null);

function toggle(index) {
    openIndex.value = openIndex.value === index ? null : index;
}

const products = [
    {
        img: 'EnviosVenezuela.png',
        name: 'Envios Venezuela',
        url: 'https://www.enviosvenezuela.es/enviosve/public/index.php',
        description: 'Online shipping platform for parcels to Venezuela: request a quote, place your order and follow every step of the journey until it reaches its destination.',
        tags: ['Web Platform', 'Logistics']
    },
    {
        img: 'Bitsafve.png',
        name: 'Bitsafve',
        url: 'https://bitsaveapp.com/es/',
        description: 'Savings platform regulated by the CMF of Chile that lets you buy digital dollars (USDC) and Bitcoin from $250 MXN, with institutional custody and local payment methods.',
        tags: ['Fintech', 'Mobile App']
    },
    {
        img: 'TuRegistroEscolar.png',
        name: 'Tu registro escolar',
        url: 'https://www.turegistroescolar.com/',
        description: 'Cloud-based school registry software for Venezuelan schools: enrolments, academic records, grades, attendance and reports, available 24/7 from any device.',
        tags: ['EdTech', 'SaaS']
    },
    {
        img: 'Celucenter.png',
        name: 'Celufio App',
        url: 'https://play.google.com/store/apps/details?id=mx.celufio.clientes&hl=es_VE',
        description: 'Client app for Celufio (Mexico): track your credit balance, review your payment history and pay from convenience stores directly from your phone.',
        tags: ['Mobile App', 'Telecom']
    },
    {
        img: 'BusinessOptics.png',
        name: 'Business Optics',
        url: 'https://www.businessoptics.org/',
        description: 'Financial analytics platform that turns real-time data into smarter decisions: profitability insight, cash-flow visibility and performance monitoring.',
        tags: ['Data & BI', 'Web Platform']
    },
    {
        img: 'Gather.png',
        name: 'Gather Technology',
        url: 'https://www.gatherverify.com/',
        description: 'Identity verification and compliance platform (KYC/AML) that helps businesses verify customers and screen risk in seconds.',
        tags: ['SaaS', 'Identity Verification']
    },
    {
        img: 'CopecFlux.png',
        name: 'Copec Flux',
        url: 'https://copecflux.cl',
        description: 'Solar energy platform for homes, companies and large-scale projects in Chile: instant quotes, project showcase and a SCADA control centre with real-time data.',
        tags: ['Web Platform', 'Energy']
    },
    {
        img: 'NorthStarBrokers.png',
        name: 'North Star Brokers',
        url: 'https://northstarbrokers.ca/',
        description: 'Loan brokerage website for the Canadian market (English/French): online applications, automated approval flow and fast funding by Interac e-Transfer.',
        tags: ['Fintech', 'Web Platform']
    }
];

const getProductImage = (img) => `/resources/pics/${img.replace(/^\//, '')}`;
</script>

<style scoped lang="scss">
.productsSection {
    width: 100%;
    padding-top: 50px;
    padding-bottom: 200px;

    h2 {
        font-family: 'Inter', sans-serif;
        margin-bottom: 8px;
    }

    .productsSection__content {
        text-align: center;
        display: flex;
        flex-direction: column;
        align-items: center;
        justify-content: center;
        font-family: 'Roboto Condensed', sans-serif;

        .productsSection__hint {
            margin: 0 0 30px;
            color: var(--text-faint);
            font-size: 1rem;
        }
    }
}

.mosaic {
    padding: 10px 0;
    width: 98%;
    margin: 0 auto;
    display: grid;
    grid-template-columns: repeat(3, 1fr);
    gap: 20px;
    box-sizing: border-box;
}

@media (max-width: 900px) {
    .mosaic {
        grid-template-columns: repeat(2, 1fr);
    }
}

@media (max-width: 600px) {
    .mosaic {
        grid-template-columns: 1fr;
    }
}

.mosaic__item {
    position: relative;
    overflow: hidden;
    background: var(--surface);
    border-radius: 12px;
    box-shadow: 0 12px 35px var(--shadow-1);
    cursor: pointer;
    text-align: left;
    transition: transform 0.35s ease, box-shadow 0.35s ease, background-color 0.35s ease;
    opacity: 0;
    animation: fadeIn 0.5s ease-in-out forwards;

    &:hover {
        transform: translateY(-4px);
        box-shadow: 0 18px 40px var(--shadow-2);
    }

    &:focus-visible {
        outline: 2px solid var(--accent);
        outline-offset: 2px;
    }

    &.is-open {
        transform: translateY(-4px);
        box-shadow: 0 18px 40px var(--shadow-accent);
    }
}

.mosaic__image-card {
    position: relative;
    width: 100%;
    height: 260px;
    overflow: hidden;
}

.mosaic__image-card img {
    width: 100%;
    height: 100%;
    object-fit: cover;
    display: block;
    transition: transform 0.4s ease;
}

.mosaic__item:hover .mosaic__image-card img {
    transform: scale(1.05);
}

.mosaic__overlay {
    position: absolute;
    inset: 0;
    display: flex;
    align-items: flex-end;
    justify-content: space-between;
    gap: 0.75rem;
    padding: 1.25rem;
    background: linear-gradient(180deg, rgba(0, 0, 0, 0) 45%, rgba(0, 0, 0, 0.75) 100%);
    pointer-events: none;
}

.mosaic__overlay span {
    color: #fff;
    font-size: 1.2rem;
    font-weight: 700;
    letter-spacing: 0.02em;
    font-family: 'Inter', sans-serif;
}

.mosaic__chevron {
    font-size: 1.5rem;
    color: #fff;
    transition: transform 0.35s ease;
}

.mosaic__item.is-open .mosaic__chevron {
    transform: rotate(180deg);
}

.mosaic__details {
    display: grid;
    grid-template-rows: 0fr;
    background: var(--surface);
    transition: grid-template-rows 0.4s ease, background-color 0.35s ease;
}

.mosaic__item.is-open .mosaic__details {
    grid-template-rows: 1fr;
}

.mosaic__details-inner {
    min-height: 0;
    overflow: hidden;
    padding: 0 1.25rem;
    opacity: 0;
    transition: padding 0.4s ease, opacity 0.3s ease;
}

.mosaic__item.is-open .mosaic__details-inner {
    padding: 1.1rem 1.25rem 1.4rem;
    opacity: 1;
}

.mosaic__details-inner p {
    margin: 0 0 0.9rem;
    color: var(--text-muted);
    font-size: 0.98rem;
    line-height: 1.55;
}

.mosaic__tags {
    display: flex;
    flex-wrap: wrap;
    gap: 0.5rem;
    margin-bottom: 1rem;

    span {
        background: var(--accent-soft);
        color: var(--accent);
        border-radius: 999px;
        padding: 0.25rem 0.7rem;
        font-size: 0.78rem;
        font-weight: 600;
        letter-spacing: 0.03em;
        text-transform: uppercase;
        font-family: 'Inter', sans-serif;
    }
}

.mosaic__link {
    display: inline-flex;
    align-items: center;
    gap: 0.4rem;
    background: var(--accent);
    color: var(--bg);
    text-decoration: none;
    border-radius: 6px;
    padding: 0.55rem 1.1rem;
    font-size: 0.92rem;
    font-weight: 600;
    font-family: 'Inter', sans-serif;
    transition: background 0.2s ease;

    ion-icon {
        font-size: 1.1rem;
    }

    &:hover {
        background: var(--accent-strong);
    }
}

@keyframes fadeIn {
    from {
        opacity: 0;
        transform: translateY(20px);
    }
    to {
        opacity: 1;
        transform: translateY(0);
    }
}

@media (prefers-reduced-motion: reduce) {
    .mosaic__item,
    .mosaic__details,
    .mosaic__details-inner {
        animation: none;
        transition: none;
    }
}
</style>
