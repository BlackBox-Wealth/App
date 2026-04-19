# Habits & Trends - Widget Component Library

## Overview

This document provides detailed specifications for all custom widgets in the Habits & Trends feature.

---

## 📊 TrendLineChart

**File**: `presentation/widgets/trend_chart.dart`

**Purpose**: Display trend data as an interactive line chart with area fill

### Properties

| Property | Type | Default | Description |
|----------|------|---------|-------------|
| `data` | `List<TrendDataPoint>` | Required | Chart data points |
| `title` | `String` | Required | Chart title |
| `yAxisLabel` | `String` | `''` | Y-axis label |
| `lineColor` | `Color` | `#0066CC` | Line color |
| `fillColor` | `Color` | `#200066CC` | Fill area color (with transparency) |
| `height` | `double` | `250` | Chart height in pixels |

### Usage Example

```dart
TrendLineChart(
  data: data,
  title: 'Monthly Spending - Last 6 Months',
  yAxisLabel: 'Amount (₹)',
  lineColor: Colors.red,
  fillColor: Colors.red.withOpacity(0.1),
  height: 300,
)
```

### Rendering Details

- **Grid Lines**: 4 horizontal grid lines for reference
- **Data Points**: Circles at each data point
- **Area Fill**: Semi-transparent fill under the curve
- **Scaling**: Automatically scales to min/max values in data
- **Empty State**: Shows "No data available" message if empty
- **Padding**: 10px around chart content

### Performance Notes

- Uses `CustomPaint` for efficient rendering
- No animation (add with `AnimatedBuilder` if needed)
- Works with data sets from 1-100+ points
- Optimal at 400px+ width

### Customization

```dart
// Different colors for different categories
Spending: lineColor: Colors.red, fillColor: Colors.red.withOpacity(0.1)
Savings: lineColor: Colors.green, fillColor: Colors.green.withOpacity(0.1)
Portfolio: lineColor: Colors.teal, fillColor: Colors.teal.withOpacity(0.1)
```

---

## 🏪 SpendingHabitCard

**File**: `presentation/widgets/spending_habit_card.dart`

**Purpose**: Display a single spending habit with trend indicator

### Properties

| Property | Type | Default | Description |
|----------|------|---------|-------------|
| `habit` | `SpendingHabit` | Required | The habit data |
| `onTap` | `VoidCallback?` | `null` | Callback on tap |

### Layout

```
┌─────────────────────────────────────┐
│ [Icon] Category Name     ₹5,000    │
│        N transactions    ↑ 12.5%   │
└─────────────────────────────────────┘
```

### Trend Indicators

| Trend | Icon | Color |
|-------|------|-------|
| `increasing` | ⬆️ trending_up | Red (#FF0000) |
| `decreasing` | ⬇️ trending_down | Green (#00AA00) |
| `stable` | ➡️ trending_flat | Grey (#808080) |

### Color Scheme

- **Background**: `Card` with default elevation
- **Icon Circle**: `Colors.blue.shade100`
- **Icon**: `Colors.blue`
- **Text**: Theme text colors

### Usage Example

```dart
SpendingHabitCard(
  habit: spendingHabit,
  onTap: () {
    context.go('/habits/spending');
  },
)
```

### States

- **Selected**: Can add `isSelected` parameter for highlighting
- **Loading**: Show skeleton loader instead
- **Error**: Show error message overlay

---

## 💰 SavingsHabitCard

**File**: `presentation/widgets/savings_habit_card.dart`

**Purpose**: Display savings progress with visual indicators

### Properties

| Property | Type | Default | Description |
|----------|------|---------|-------------|
| `habit` | `SavingsHabit` | Required | The habit data |
| `onTap` | `VoidCallback?` | `null` | Callback on tap |

### Layout

```
┌──────────────────────────────────────┐
│ Monthly Savings              ACTIVE  │
│                                      │
│ Progress ──────────────────→ 50%     │
│ ████████████░░░░░░░░░░░░░░░░░░░░░░  │
│                                      │
│ Saved: ₹50,000   Target: ₹100,000   │
│ 6 months to target                   │
└──────────────────────────────────────┘
```

### Status Colors

| Status | Color |
|--------|-------|
| `active` | Green (#00AA00) |
| `paused` | Orange (#FFA500) |
| `completed` | Blue (#0066CC) |
| `failed` | Red (#FF0000) |

### Components

1. **Header Row**:
   - Habit type (e.g., "monthly_savings")
   - Status badge with color-coded background

2. **Progress Section**:
   - Progress label with percentage
   - Linear progress indicator with animated fill

3. **Amount Display**:
   - Two columns: "Saved" and "Target"
   - Large bold numbers

4. **Footer**:
   - Months to target (if applicable)
   - Displayed in blue text

### Usage Example

```dart
SavingsHabitCard(
  habit: savingsHabit,
  onTap: () {
    context.go('/habits/savings');
  },
)
```

### Animation

- Progress bar has `LinearProgressIndicator` with value animation
- Add `AnimatedBuilder` wrapper for smooth transitions

---

## 💡 InsightCard

**File**: `presentation/widgets/insight_card.dart`

**Purpose**: Display financial recommendations and alerts

### Properties

| Property | Type | Default | Description |
|----------|------|---------|-------------|
| `insight` | `FinancialInsight` | Required | The insight data |
| `onDismiss` | `VoidCallback?` | `null` | Dismiss callback |

### Layout

```
┌──────────────────────────────────────┐
│ [✓] Shopping Spike Detected     [×] │
│                                      │
│ Your shopping spending increased by  │
│ 20% this month compared to last...   │
└──────────────────────────────────────┘
```

### Action Type Icons & Colors

| Type | Icon | Color | Background |
|------|------|-------|------------|
| `success` | ✓ check_circle | Green | Light green |
| `warning` | ⚠️ warning | Orange | Light orange |
| `error` | ✕ error | Red | Light red |
| `info` | ℹ️ info | Blue | Light blue |

### Content

- **Title**: Bold, single-line
- **Message**: Secondary text, 2-line max with ellipsis
- **Dismiss Button**: X icon button aligned right

### Usage Example

```dart
InsightCard(
  insight: insight,
  onDismiss: () {
    // Handle dismiss - remove from list
    setState(() => insights.remove(insight));
  },
)
```

### Interactive Behavior

```dart
onTap: () => context.go(insight.actionUrl),  // Navigate if actionUrl exists
onDismiss: () => markAsRead(insight.id),      // Mark as read
```

---

## 🎨 Styling Utilities

### Spacing Constants

```dart
UIConstants.spacingXSmall = 4px
UIConstants.spacingSmall = 8px
UIConstants.spacingMedium = 16px
UIConstants.spacingLarge = 24px
UIConstants.spacingXLarge = 32px
```

### Border Radius

```dart
UIConstants.borderRadiusSmall = 8px
UIConstants.borderRadiusMedium = 12px
UIConstants.borderRadiusLarge = 16px
```

### Typography

```dart
headlineSmall    // Large titles
titleLarge       // Section headers
titleMedium      // Card titles
titleSmall       // Secondary titles
bodyMedium       // Main text
bodySmall        // Secondary text
labelSmall       // Tags/badges
```

---

## 🔄 State Combinations

### Spending Habit Card States

| State | Visual | Behavior |
|-------|--------|----------|
| Normal | Default styling | Shows current data |
| Selected | Blue border + background | Highlighted for selection |
| Loading | Skeleton | Placeholder animation |
| Error | Red border | Error message overlay |

### Savings Habit Card States

| State | Visual | Behavior |
|-------|--------|----------|
| Active | Green status | Full interactivity |
| Paused | Orange status | Dimmed appearance |
| Completed | Blue status | Checkmark indicator |
| Failed | Red status | Error indicator |

### Insight Card States

| State | Visual | Behavior |
|-------|--------|----------|
| Unread | Bold title | Full contrast |
| Read | Dimmed | Semi-transparent |
| Dismissed | Removed | Animate out |

---

## 📏 Responsive Behavior

### Mobile (<600px)

- Cards stack vertically
- Chart height: 200px
- Full-width buttons
- Single column layout

### Tablet (600px-900px)

- Cards: 2 columns
- Chart height: 250px
- Side-by-side sections
- Responsive padding

### Desktop (>900px)

- Cards: 3 columns
- Chart height: 300px
- Multi-column layouts
- Maximum width: 1200px

---

## 🎭 Theme Integration

### Light Mode

```dart
Colors.white        // Backgrounds
Colors.black87      // Text
Colors.blue         // Primary accent
Colors.grey.shade300 // Dividers
```

### Dark Mode

```dart
Colors.grey.shade900 // Backgrounds
Colors.white         // Text
Colors.blue.shade300 // Primary accent
Colors.grey.shade700 // Dividers
```

### Accessibility

- Minimum contrast ratio: 4.5:1
- Touch targets: 44px minimum
- Text sizes: 12px minimum
- Icon sizes: 24px minimum

---

## 🚀 Performance Tips

1. **Use ListView.builder** for large lists instead of Column
2. **Lazy load** chart data for long time ranges
3. **Cache** formatted currency values
4. **Debounce** time period selection changes
5. **Use const** constructors where possible

---

## 🔗 Widget Dependency Tree

```
HabitsDashboardScreen
├── SpendingHabitCard (multiple)
├── SavingsHabitCard (multiple)
└── InsightCard (multiple)

SpendingTrendsScreen
├── FilterChip (time period)
├── SpendingHabitCard (selectable)
└── TrendLineChart
    └── _TrendChartPainter

SavingsTrendsScreen
├── FilterChip (time period)
├── SavingsHabitCard (selectable)
└── TrendLineChart
    └── _TrendChartPainter

PortfolioTrendsScreen
├── FilterChip (time period)
├── TrendLineChart
├── PortfolioCard
├── AssetAllocationSection
└── PerformanceMetrics
```

---

## 🧪 Testing Widgets

```dart
// Test TrendLineChart rendering
testWidgets('TrendLineChart renders with data', (tester) async {
  await tester.pumpWidget(
    TrendLineChart(
      data: mockData,
      title: 'Test Chart',
    ),
  );
  expect(find.text('Test Chart'), findsOneWidget);
});

// Test SpendingHabitCard interaction
testWidgets('SpendingHabitCard calls onTap', (tester) async {
  bool tapped = false;
  await tester.pumpWidget(
    SpendingHabitCard(
      habit: mockHabit,
      onTap: () => tapped = true,
    ),
  );
  await tester.tap(find.byType(Card));
  expect(tapped, true);
});
```

---

**Last Updated**: April 18, 2026
**Component Version**: 1.0.0
