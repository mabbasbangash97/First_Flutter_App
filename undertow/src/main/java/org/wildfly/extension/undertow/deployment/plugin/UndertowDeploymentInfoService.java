package org.wildfly.extension.undertow.deployment.plugin;

import java.util.concurrent.ScheduledExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.TimeUnit;

/**
 * Service responsible for managing Undertow deployment information
 * with splash screen animation support.
 */
public class UndertowDeploymentInfoService {

    private String deploymentName;
    private boolean deployed;
    private SplashScreenAnimationController animationController;

    public UndertowDeploymentInfoService(String deploymentName) {
        this.deploymentName = deploymentName;
        this.deployed = false;
        this.animationController = new SplashScreenAnimationController();
    }

    public void deploy() {
        this.deployed = true;
        System.out.println("Deployed: " + deploymentName);
    }

    public boolean isDeployed() {
        return deployed;
    }

    /**
     * Displays the splash screen with the specified animation.
     * 
     * @param animationType The type of animation to use
     * @param durationMs    Duration of the animation in milliseconds
     */
    public void showSplashScreen(AnimationType animationType, long durationMs) {
        animationController.startAnimation(animationType, durationMs);
    }

    /**
     * Hides the splash screen with a fade-out effect.
     */
    public void hideSplashScreen() {
        animationController.stopAnimation();
    }

    // ==================== Splash Screen Animation Classes ====================

    /**
     * Enum defining available animation types for splash screen.
     */
    public enum AnimationType {
        FADE_IN("fade-in", "Gradually increases opacity from 0 to 1"),
        FADE_OUT("fade-out", "Gradually decreases opacity from 1 to 0"),
        SLIDE_UP("slide-up", "Slides content from bottom to center"),
        SLIDE_DOWN("slide-down", "Slides content from top to center"),
        SLIDE_LEFT("slide-left", "Slides content from right to center"),
        SLIDE_RIGHT("slide-right", "Slides content from left to center"),
        ZOOM_IN("zoom-in", "Scales content from 0 to normal size"),
        ZOOM_OUT("zoom-out", "Scales content from large to normal size"),
        ROTATE_CLOCKWISE("rotate-cw", "Rotates content 360 degrees clockwise"),
        ROTATE_COUNTER_CLOCKWISE("rotate-ccw", "Rotates content 360 degrees counter-clockwise"),
        BOUNCE("bounce", "Applies a bouncing effect"),
        PULSE("pulse", "Applies a pulsing/breathing effect");

        private final String code;
        private final String description;

        AnimationType(String code, String description) {
            this.code = code;
            this.description = description;
        }

        public String getCode() {
            return code;
        }

        public String getDescription() {
            return description;
        }
    }

    /**
     * Configuration class for splash screen animations.
     */
    public static class SplashAnimationConfig {
        private AnimationType animationType;
        private long durationMs;
        private EasingFunction easingFunction;
        private int repeatCount;
        private boolean autoReverse;
        private String logoPath;
        private String backgroundColor;

        public SplashAnimationConfig() {
            // Default configuration
            this.animationType = AnimationType.FADE_IN;
            this.durationMs = 2000;
            this.easingFunction = EasingFunction.EASE_IN_OUT;
            this.repeatCount = 1;
            this.autoReverse = false;
            this.logoPath = "/assets/splash_logo.png";
            this.backgroundColor = "#FFFFFF";
        }

        // Builder pattern methods
        public SplashAnimationConfig withAnimationType(AnimationType type) {
            this.animationType = type;
            return this;
        }

        public SplashAnimationConfig withDuration(long durationMs) {
            this.durationMs = durationMs;
            return this;
        }

        public SplashAnimationConfig withEasing(EasingFunction easing) {
            this.easingFunction = easing;
            return this;
        }

        public SplashAnimationConfig withRepeatCount(int count) {
            this.repeatCount = count;
            return this;
        }

        public SplashAnimationConfig withAutoReverse(boolean autoReverse) {
            this.autoReverse = autoReverse;
            return this;
        }

        public SplashAnimationConfig withLogoPath(String path) {
            this.logoPath = path;
            return this;
        }

        public SplashAnimationConfig withBackgroundColor(String color) {
            this.backgroundColor = color;
            return this;
        }

        // Getters
        public AnimationType getAnimationType() {
            return animationType;
        }

        public long getDurationMs() {
            return durationMs;
        }

        public EasingFunction getEasingFunction() {
            return easingFunction;
        }

        public int getRepeatCount() {
            return repeatCount;
        }

        public boolean isAutoReverse() {
            return autoReverse;
        }

        public String getLogoPath() {
            return logoPath;
        }

        public String getBackgroundColor() {
            return backgroundColor;
        }
    }

    /**
     * Easing functions for smooth animations.
     */
    public enum EasingFunction {
        LINEAR {
            @Override
            public double calculate(double t) {
                return t;
            }
        },
        EASE_IN {
            @Override
            public double calculate(double t) {
                return t * t;
            }
        },
        EASE_OUT {
            @Override
            public double calculate(double t) {
                return t * (2 - t);
            }
        },
        EASE_IN_OUT {
            @Override
            public double calculate(double t) {
                return t < 0.5 ? 2 * t * t : -1 + (4 - 2 * t) * t;
            }
        },
        BOUNCE {
            @Override
            public double calculate(double t) {
                if (t < 0.5) {
                    return 8 * t * t * t * t;
                } else {
                    double f = (t - 1);
                    return 1 - 8 * f * f * f * f;
                }
            }
        },
        ELASTIC {
            @Override
            public double calculate(double t) {
                if (t == 0 || t == 1)
                    return t;
                double p = 0.3;
                double s = p / 4;
                return Math.pow(2, -10 * t) * Math.sin((t - s) * (2 * Math.PI) / p) + 1;
            }
        };

        public abstract double calculate(double t);
    }

    /**
     * Controller class to manage splash screen animations.
     */
    public class SplashScreenAnimationController {
        private ScheduledExecutorService executor;
        private boolean isAnimating;
        private SplashAnimationConfig currentConfig;
        private double currentProgress;
        private AnimationListener listener;

        public SplashScreenAnimationController() {
            this.executor = Executors.newSingleThreadScheduledExecutor();
            this.isAnimating = false;
            this.currentConfig = new SplashAnimationConfig();
            this.currentProgress = 0.0;
        }

        /**
         * Starts the animation with specified type and duration.
         */
        public void startAnimation(AnimationType type, long durationMs) {
            SplashAnimationConfig config = new SplashAnimationConfig()
                    .withAnimationType(type)
                    .withDuration(durationMs);
            startAnimation(config);
        }

        /**
         * Starts the animation with full configuration.
         */
        public void startAnimation(SplashAnimationConfig config) {
            if (isAnimating) {
                stopAnimation();
            }

            this.currentConfig = config;
            this.isAnimating = true;
            this.currentProgress = 0.0;

            System.out.println("🎬 Starting splash screen animation: " + config.getAnimationType().getCode());
            System.out.println("   Duration: " + config.getDurationMs() + "ms");
            System.out.println("   Easing: " + config.getEasingFunction().name());

            long frameInterval = 16; // ~60fps
            long totalFrames = config.getDurationMs() / frameInterval;

            executor.scheduleAtFixedRate(() -> {
                if (!isAnimating)
                    return;

                currentProgress += 1.0 / totalFrames;
                double easedProgress = config.getEasingFunction().calculate(
                        Math.min(currentProgress, 1.0));

                // Apply animation based on type
                applyAnimationFrame(config.getAnimationType(), easedProgress);

                if (currentProgress >= 1.0) {
                    onAnimationComplete();
                }
            }, 0, frameInterval, TimeUnit.MILLISECONDS);
        }

        /**
         * Applies a single animation frame.
         */
        private void applyAnimationFrame(AnimationType type, double progress) {
            switch (type) {
                case FADE_IN:
                    System.out.printf("   ⬛ Opacity: %.2f%%%n", progress * 100);
                    break;
                case FADE_OUT:
                    System.out.printf("   ⬜ Opacity: %.2f%%%n", (1 - progress) * 100);
                    break;
                case SLIDE_UP:
                    System.out.printf("   ⬆️ Y-Position: %.2f%n", (1 - progress) * 100);
                    break;
                case SLIDE_DOWN:
                    System.out.printf("   ⬇️ Y-Position: %.2f%n", progress * -100);
                    break;
                case ZOOM_IN:
                    System.out.printf("   🔍 Scale: %.2f%n", progress);
                    break;
                case ZOOM_OUT:
                    System.out.printf("   🔎 Scale: %.2f%n", 2 - progress);
                    break;
                case ROTATE_CLOCKWISE:
                    System.out.printf("   🔄 Rotation: %.2f°%n", progress * 360);
                    break;
                case BOUNCE:
                    double bounceY = Math.abs(Math.sin(progress * Math.PI * 3)) * (1 - progress);
                    System.out.printf("   🏀 Bounce Y: %.2f%n", bounceY * 50);
                    break;
                case PULSE:
                    double scale = 1 + Math.sin(progress * Math.PI * 4) * 0.1;
                    System.out.printf("   💓 Pulse Scale: %.2f%n", scale);
                    break;
                default:
                    break;
            }

            if (listener != null) {
                listener.onAnimationProgress(progress);
            }
        }

        /**
         * Called when animation completes.
         */
        private void onAnimationComplete() {
            isAnimating = false;
            System.out.println("✅ Splash screen animation completed!");

            if (listener != null) {
                listener.onAnimationEnd();
            }

            if (currentConfig.isAutoReverse() && currentConfig.getRepeatCount() > 0) {
                // Handle auto-reverse and repeat logic
                currentConfig.withRepeatCount(currentConfig.getRepeatCount() - 1);
                startAnimation(currentConfig);
            }
        }

        /**
         * Stops the current animation.
         */
        public void stopAnimation() {
            isAnimating = false;
            System.out.println("⏹️ Splash screen animation stopped.");
        }

        /**
         * Sets an animation listener.
         */
        public void setAnimationListener(AnimationListener listener) {
            this.listener = listener;
        }

        /**
         * Returns whether an animation is currently running.
         */
        public boolean isAnimating() {
            return isAnimating;
        }

        /**
         * Cleans up resources.
         */
        public void shutdown() {
            stopAnimation();
            executor.shutdown();
        }
    }

    /**
     * Listener interface for animation events.
     */
    public interface AnimationListener {
        void onAnimationStart();

        void onAnimationProgress(double progress);

        void onAnimationEnd();

        void onAnimationCancel();
    }

    /**
     * Abstract adapter class for AnimationListener.
     */
    public static abstract class AnimationListenerAdapter implements AnimationListener {
        @Override
        public void onAnimationStart() {
        }

        @Override
        public void onAnimationProgress(double progress) {
        }

        @Override
        public void onAnimationEnd() {
        }

        @Override
        public void onAnimationCancel() {
        }
    }
}
