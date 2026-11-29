<template>
    <div class="servicesSection">
        <div class="servicesSection__content">
            <h2>Our Services</h2>
            <p class="servicesSection__subtitle">
                End-to-end IT services: from the first architecture decision to the day-to-day
                operation of your platform.
            </p>
            <div class="servicesList">
                <div class="serviceItem" v-for="service in services" :key="service.name">
                    <span class="serviceItem__icon">
                        <ion-icon :name="service.icon"></ion-icon>
                    </span>
                    <h3>{{ service.name }}</h3>
                </div>
            </div>
        </div>
    </div>
</template>

<script setup>
const services = [
    { icon: 'code-slash', name: 'Software Development' },
    { icon: 'server', name: 'Server Management' },
    { icon: 'build', name: 'Legacy Application Maintenance' },
    { icon: 'color-palette', name: 'Web Design' },
    { icon: 'brush', name: 'Graphic Design' },
    { icon: 'desktop', name: 'Landing Pages Development' },
    { icon: 'clipboard', name: 'Project Management' },
    { icon: 'help-buoy', name: 'Project Consulting Services' },
    { icon: 'cube', name: 'Architecture Solutions' },
    { icon: 'phone-portrait', name: 'Mobile App Development' },
    { icon: 'cloud', name: 'Cloud & DevOps' },
    { icon: 'shield-checkmark', name: 'Cybersecurity & Compliance' },
    { icon: 'git-network', name: 'API & System Integrations' },
    { icon: 'analytics', name: 'Data & Business Intelligence' },
    { icon: 'cart', name: 'E-commerce Development' },
    { icon: 'checkmark-done', name: 'Quality Assurance & Testing' },
    { icon: 'headset', name: 'IT Support & Monitoring' },
    { icon: 'sparkles', name: 'AI & Process Automation' }
];
</script>

<style scoped lang="scss">
.servicesSection {
    padding: 50px 50px 150px;

    h2 {
        font-family: 'Inter', sans-serif;
        margin-bottom: 12px;
    }

    .servicesSection__content {
        text-align: center;

        .servicesSection__subtitle {
            max-width: 620px;
            margin: 0 auto 40px;
            color: var(--text-soft);
            font-size: 1.05rem;
            line-height: 1.6;
            font-family: 'Roboto Condensed', sans-serif;
        }

        .servicesList {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(230px, 1fr));
            gap: 24px;
            max-width: 1000px;
            margin: 0 auto;

            .serviceItem {
                display: flex;
                flex-direction: column;
                align-items: center;
                gap: 16px;
                background: var(--surface);
                border: 1px solid var(--border);
                border-radius: 14px;
                padding: 30px 20px;
                font-family: 'Inter', sans-serif;
                transition: transform 0.3s ease, box-shadow 0.3s ease, border-color 0.3s ease, background-color 0.35s ease;

                &:hover {
                    transform: translateY(-6px);
                    border-color: rgba(var(--accent-rgb), 0.35);
                    box-shadow: 0 16px 32px var(--shadow-accent);
                }

                .serviceItem__icon {
                    display: flex;
                    align-items: center;
                    justify-content: center;
                    width: 68px;
                    height: 68px;
                    border-radius: 50%;
                    background: var(--accent-soft);
                    transition: background 0.3s ease;

                    ion-icon {
                        font-size: 2.2rem;
                        color: var(--accent);
                    }
                }

                &:hover .serviceItem__icon {
                    background: var(--accent);

                    ion-icon {
                        color: var(--bg);
                    }
                }

                h3 {
                    margin: 0;
                    font-size: 1.05rem;
                    font-weight: 600;
                    line-height: 1.35;
                }
            }
        }
    }
}
</style>
