<template>
    <div class="aboutSection">
        <h2>About Us</h2>
        <p class="aboutSection__intro">
            Olympus DCM is an IT consulting company that helps organizations design, build and run
            reliable software. From the first architecture decision to the day-to-day operation of
            your platform, our team works as an extension of yours — engineering discipline with a
            practical, business-first approach.
        </p>

        <div class="aboutSection__content">
            <div class="aboutSection__text" v-for="pillar in pillars" :key="pillar.title">
                <span class="aboutSection__icon">
                    <ion-icon :name="pillar.icon"></ion-icon>
                </span>
                <h3>{{ pillar.title }}</h3>
                <p>{{ pillar.text }}</p>
            </div>
        </div>

        <div class="aboutSection__approach">
            <h2>How we work</h2>
            <div class="aboutSection__steps">
                <div class="aboutSection__step" v-for="(step, index) in steps" :key="step.title">
                    <span class="aboutSection__step-number">{{ index + 1 }}</span>
                    <h3>{{ step.title }}</h3>
                    <p>{{ step.text }}</p>
                </div>
            </div>
        </div>
    </div>
</template>

<script setup>
const pillars = [
    {
        icon: 'desktop-outline',
        title: 'Design',
        text: 'We translate business goals into clear product and architecture designs, so every decision is backed by a plan.'
    },
    {
        icon: 'build-outline',
        title: 'Construction',
        text: 'We develop robust and scalable software — web, mobile and backend — with clean code and automated testing.'
    },
    {
        icon: 'reader-outline',
        title: 'Management',
        text: 'We plan, prioritize and deliver with transparent communication, predictable timelines and measurable outcomes.'
    },
    {
        icon: 'compass-outline',
        title: 'Consulting',
        text: 'We assess your systems, spot risks and bottlenecks, and roadmap a realistic path to modernization.'
    },
    {
        icon: 'lifebuoy-outline',
        title: 'Support',
        text: 'We stay after go-live: monitoring, maintenance and continuous improvement to keep your platform healthy.'
    },
    {
        icon: 'bulb-outline',
        title: 'Innovation',
        text: 'We adopt modern technologies — cloud, data and AI — where they create real value, not hype.'
    }
];

const steps = [
    {
        title: 'Discover',
        text: 'We map your goals, constraints and existing systems to define the right scope.'
    },
    {
        title: 'Build',
        text: 'We design, develop and validate in short iterations with your feedback along the way.'
    },
    {
        title: 'Evolve',
        text: 'We monitor, measure and keep improving the product after it goes live.'
    }
];
</script>

<style scoped lang="scss">
.aboutSection {
    width: 100%;
    text-align: center;
    padding-bottom: 150px;
    padding-top: 100px;

    h2 {
        font-family: 'Inter', sans-serif;
    }

    .aboutSection__intro {
        max-width: 760px;
        margin: 0 auto 45px;
        padding: 0 20px;
        color: var(--text-muted);
        font-family: 'Roboto Condensed', sans-serif;
        font-size: 1.12rem;
        line-height: 1.7;
    }

    .aboutSection__content {
        display: grid;
        grid-template-columns: repeat(auto-fit, minmax(260px, 1fr));
        gap: 24px;
        max-width: 1000px;
        margin: 0 auto;
        padding: 0 20px;

        .aboutSection__text {
            background-color: var(--surface);
            border: 1px solid var(--border);
            border-radius: 14px;
            padding: 32px 24px;
            transition: transform 0.3s ease, box-shadow 0.3s ease, border-color 0.3s ease, background-color 0.35s ease;

            &:hover {
                transform: translateY(-6px);
                border-color: rgba(var(--accent-rgb), 0.35);
                box-shadow: 0 16px 32px var(--shadow-accent);
            }

            .aboutSection__icon {
                display: inline-flex;
                align-items: center;
                justify-content: center;
                width: 72px;
                height: 72px;
                margin-bottom: 18px;
                border-radius: 50%;
                background: var(--accent-soft);
                transition: background 0.3s ease;

                ion-icon {
                    font-size: 2.4rem;
                    color: var(--accent);
                    transition: color 0.3s ease;
                }
            }

            &:hover .aboutSection__icon {
                background: var(--accent);

                ion-icon {
                    color: var(--bg);
                }
            }

            h3 {
                margin: 0 0 10px;
                color: var(--text-strong);
                font-family: 'Inter', sans-serif;
                font-size: 1.2rem;
            }

            p {
                margin: 0;
                color: var(--text-soft);
                font-family: 'Roboto Condensed', sans-serif;
                font-size: 1rem;
                line-height: 1.6;
            }
        }
    }

    .aboutSection__approach {
        margin-top: 70px;

        h2 {
            margin-bottom: 35px;
        }

        .aboutSection__steps {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(260px, 1fr));
            gap: 24px;
            max-width: 900px;
            margin: 0 auto;
            padding: 0 20px;

            .aboutSection__step {
                position: relative;
                background: var(--surface-2);
                border: 1px solid var(--border);
                border-radius: 14px;
                padding: 30px 24px;
                text-align: center;
                transition: background-color 0.35s ease, border-color 0.35s ease;

                .aboutSection__step-number {
                    display: inline-flex;
                    align-items: center;
                    justify-content: center;
                    width: 42px;
                    height: 42px;
                    margin-bottom: 14px;
                    border-radius: 50%;
                    background: var(--accent);
                    color: var(--bg);
                    font-family: 'Inter', sans-serif;
                    font-weight: 700;
                    font-size: 1.1rem;
                }

                h3 {
                    margin: 0 0 8px;
                    color: var(--text-strong);
                    font-family: 'Inter', sans-serif;
                    font-size: 1.1rem;
                }

                p {
                    margin: 0;
                    color: var(--text-soft);
                    font-family: 'Roboto Condensed', sans-serif;
                    font-size: 0.98rem;
                    line-height: 1.6;
                }
            }
        }
    }
}
</style>
