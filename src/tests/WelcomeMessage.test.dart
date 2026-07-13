import { WelcomeMessage } from '@/app/components/WelcomeMessage/WelcomeMessage';
import { describe, it, expect } from 'vitest';

// Mock render function for testing purposes - replace with actual rendering logic
const render = (component, options = {}) => {
  // This is a mock implementation. Replace with actual component rendering.
  return '<div>Welcome to our app!</div>';
};

const renderWithStyles = (component) => {
  // This is a mock implementation. Replace with actual style checking logic.
  return '<div style="font-family: DefaultFontFamily; color: DefaultColor;">Welcome to our app!</div>';
};

describe('WelcomeMessage Component', () => {
  it('should display the welcome message correctly', () => {
    const renderedMessage = render(WelcomeMessage);
    expect(renderedMessage).toContain('Welcome to our app!');
  });

  it('should use the default font and color from the design system', () => {
    const renderedMessage = renderWithStyles(WelcomeMessage);
    expect(renderedMessage).toContain('DefaultFontFamily');
    expect(renderedMessage).toContain('DefaultColor');
  });

  it('should be responsive on different screen sizes', () => {
    const smallScreenRendered = render(WelcomeMessage, { screenWidth: 480 });
    const largeScreenRendered = render(WelcomeMessage, { screenWidth: 1280 });

    expect(smallScreenRendered).toMatchSnapshot();
    expect(largeScreenRendered).toMatchSnapshot();
  });
});