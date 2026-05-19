# Navigation Access Guide

## ✅ How to Access New Features

All newly integrated features are now accessible through the **Navigation Drawer** (side menu).

### 📱 Opening the Navigation Drawer

1. Tap the **menu icon** (☰) in the top-left corner of any screen
2. The drawer will slide out from the left

### 🗂️ Feature Locations in Drawer

#### AI & INSIGHTS Section
- **AI Assistant** → `/insights/assistant`
- **Wealth Advisor** → `/agents/advisor` ⭐ NEW
- **Wealth Teacher** → `/agents/teacher` ⭐ NEW
- **Insights** → `/insights`

#### RISK & COMPLIANCE Section ⭐ NEW SECTION
- **Risk Summary** → `/risk-summary` ⭐ NEW

### 💡 Alternative Access Methods

You can also navigate programmatically:

```dart
// From anywhere in the app
context.push('/agents/advisor');
context.push('/agents/teacher');
context.push('/risk-summary');

// Or using route constants
context.push(AgentsRoutes.advisor);
context.push(AgentsRoutes.teacher);
context.push(RiskRoutes.riskSummary);
```

### 🎯 Quick Test

1. Run the app: `flutter run`
2. Open the navigation drawer (tap ☰)
3. Scroll to **AI & INSIGHTS** section
4. Tap **Wealth Advisor** or **Wealth Teacher**
5. Scroll to **RISK & COMPLIANCE** section
6. Tap **Risk Summary**

---

**All features are now fully accessible and ready to use!** 🚀
