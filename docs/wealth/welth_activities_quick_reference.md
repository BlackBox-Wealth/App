# 🚀 Wealth Activities - Quick Reference

## Fastest Integration Guide

### Add Activity to List
Activities automatically appear from mock data. To add production data:

```dart
// 1. In wealth_activities_remote_datasource.dart
List<WealthActivityModel> _getMockActivities(String userId) {
  return [
    WealthActivityModel(
      id: 'activity_new_001',
      userId: userId,
      type: 'new_activity_type',
      title: 'Activity Title',
      steps: _getNewActivitySteps(),
      // ... other fields
    ),
  ];
}
```

### Navigate to Activities
```dart
// In drawer or any screen
context.go('/wealth-actions/activities');

// Or programmatically start activity
Navigator.of(context).push(
  MaterialPageRoute(
    builder: (context) => ActivityWizardScreen(activity: activity),
  ),
);
```

### Watch Activities in UI
```dart
// In any consumer widget
final activitiesAsync = ref.watch(allActivitiesProvider('user_id'));

// By type
final sipActivities = ref.watch(
  activitiesByTypeProvider(('user_id', 'sip_setup'))
);

// In progress only
final inProgress = ref.watch(inProgressActivitiesProvider('user_id'));
```

### Update Activity Progress
```dart
// In activity wizard or any screen
final notifier = ref.read(activityOperationProvider(userId).notifier);

// Update step
await notifier.updateStep(
  activityId: 'activity_123',
  stepIndex: 0,
  stepData: {'amount': 5000, 'frequency': 'monthly'},
);

// Complete activity
await notifier.complete(activityId: 'activity_123');

// Abandon activity
await notifier.abandon(activityId: 'activity_123');
```

---

## Activity Types

| Type | Title | Duration | Use Case |
|------|-------|----------|----------|
| `sip_setup` | Start Your SIP | 12 min | Begin monthly investments |
| `spending_optimization` | Optimize Spending | 10 min | Reduce expenses, find savings |
| `tax_savings` | Tax-Saving Investments | 8 min | Select 80C/80D options |
| `financial_habits` | Build Financial Habits | 7 min | Establish routines & tracking |

---

## Form Field Types

### Currency Input with Slider
```dart
ActivityStep(
  index: 0,
  title: 'Choose Amount',
  type: 'input_form',
  fields: {
    'field_type': 'currency',
    'field_name': 'investment_amount',
    'minimum': 500,
    'maximum': 100000,
    'step': 500,
    'default': 5000,
  },
)
```

### Date Picker
```dart
ActivityStep(
  index: 1,
  title: 'Select Date',
  type: 'input_form',
  fields: {
    'field_type': 'date',
    'field_name': 'start_date',
    'default_offset_days': 7,
  },
)
```

### Single Select (Radio Buttons)
```dart
ActivityStep(
  index: 2,
  title: 'Choose Option',
  type: 'selection',
  fields: {
    'field_name': 'frequency',
    'multi_select': false,
    'options': [
      {'label': 'Monthly', 'value': 'monthly', 'description': '...'},
      {'label': 'Quarterly', 'value': 'quarterly', 'description': '...'},
    ],
  },
)
```

### Multi-Select (Checkboxes)
```dart
ActivityStep(
  index: 0,
  title: 'Select Categories',
  type: 'selection',
  fields: {
    'field_name': 'categories',
    'multi_select': true,
    'options': [
      {'label': 'Food', 'value': 'food', 'description': 'Dining & groceries'},
      {'label': 'Shopping', 'value': 'shopping', 'description': 'Retail & entertainment'},
    ],
  },
)
```

### Budget Allocation Sliders
```dart
ActivityStep(
  index: 1,
  title: 'Allocate Budget',
  type: 'input_form',
  fields: {
    'field_type': 'allocation_slider',
    'total_budget': 150000,
    'options': ['ppf', 'elss', 'nps'],
  },
)
```

### Currency List (Multiple Budget Fields)
```dart
ActivityStep(
  index: 1,
  title: 'Set Budgets',
  type: 'input_form',
  fields: {
    'field_type': 'currency_list',
    'categories': [
      {'name': 'food', 'label': 'Food', 'current': 12000, 'suggested': 10000},
      {'name': 'shopping', 'label': 'Shopping', 'current': 18000, 'suggested': 13500},
    ],
  },
)
```

### Confirmation Step
```dart
ActivityStep(
  index: 4,
  title: 'Review & Confirm',
  type: 'confirmation',
  fields: {
    'show_summary': true,
    'show_tax_benefit': true,
    'estimated_tax_saved': 44850,
  },
)
```

---

## UI Component Usage

### Display Activity Card
```dart
WealthActionCard(
  action: wealthAction,  // Note: different from activities
  isCompact: true,
  onStartAction: () {
    // Handle action start
  },
)
```

### Form Input in Custom Step
```dart
ActivityFormField(
  step: step,
  currentValues: formData,
  onValueChanged: (fieldName, value) {
    formData[fieldName] = value;
  },
)
```

### Selection Options
```dart
ActivitySelectionField(
  step: step,
  currentValue: formData['fund_type'],
  onValueChanged: (fieldName, value) {
    formData[fieldName] = value;
  },
)
```

---

## Activity Status Values

```dart
// Activity status
'not_started'  // User hasn't started yet
'in_progress'  // User is working through steps
'completed'    // All steps completed
'abandoned'    // User quit mid-way

// Helper methods on WealthActivity
activity.isComplete       // status == 'completed'
activity.isInProgress     // status == 'in_progress'
activity.completionPercentage  // 0.0 to 1.0
```

---

## Routes & Navigation

```dart
// Route constants
WealthActionsRoutes.wealthActions     // '/wealth-actions'
WealthActionsRoutes.activities        // '/wealth-actions/activities'

// Navigate to activities list
context.go('/wealth-actions/activities');

// Screen title auto-set
// /wealth-actions/activities → "Build Your Wealth"
```

---

## Common Code Patterns

### Load All Activities
```dart
final activitiesAsync = ref.watch(allActivitiesProvider('user_id'));

activitiesAsync.when(
  loading: () => CircularProgressIndicator(),
  error: (error, stack) => ErrorWidget(),
  data: (activities) => ListOfActivityCards(),
);
```

### Filter Activities by Type
```dart
final sipActivities = ref.watch(
  activitiesByTypeProvider(('user_id', 'sip_setup'))
);
```

### Get In-Progress Activities
```dart
final inProgress = ref.watch(inProgressActivitiesProvider('user_id'));
```

### Complete an Activity with Form Data
```dart
final notifier = ref.read(activityOperationProvider('user_id').notifier);

// Save all steps
for (int i = 0; i < activity.steps.length; i++) {
  await notifier.updateStep(
    activityId: activity.id,
    stepIndex: i,
    stepData: formDataPerStep[i],
  );
}

// Mark as complete
await notifier.complete(activityId: activity.id);
```

### Refresh Activities
```dart
ref.refresh(allActivitiesProvider('user_id'));
```

---

## Dashboard Widget Integration

Show top 3 activities on dashboard:
```dart
class DashboardActivitySection extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    const mockUserId = 'user_123';
    final recommendedAsync = ref.watch(
      recommendedActivitiesProvider(mockUserId)
    );

    return recommendedAsync.when(
      loading: () => ShimmerLoader(),
      error: (e, st) => SizedBox.shrink(), // Fail silently
      data: (activities) => Column(
        children: [
          Text('Wealth Building Activities'),
          ...activities.take(3).map((a) => 
            CompactActivityCard(activity: a)
          ),
          ElevatedButton(
            onPressed: () => context.go('/wealth-actions/activities'),
            child: Text('View All'),
          ),
        ],
      ),
    );
  }
}
```

---

## Step Metadata

Every step has these fields:
```dart
ActivityStep(
  index: 0,              // 0-based, shown as 1-based
  title: 'Step Title',
  description: 'What this step is about',
  type: 'input_form',    // input_form, selection, confirmation, summary
  fields: {...},         // Step-specific config
  required: true,        // Must complete?
  helpText: 'Guidance',  // Additional info
  icon: 'money',         // Icon name
)
```

---

## Category Colors & Icons

```dart
const categoryColors = {
  'savings': Color(0xFF4CAF50),      // Green
  'spending': Color(0xFFFFC107),     // Amber
  'portfolio': Color(0xFF2196F3),    // Blue
  'goals': Color(0xFF9C27B0),        // Purple
  'emergency': Color(0xFFF44336),    // Red
  'taxes': Color(0xFF00BCD4),        // Cyan
};

const categoryIcons = {
  'savings': Icons.trending_up,
  'spending': Icons.shopping_cart,
  'portfolio': Icons.pie_chart,
  'goals': Icons.flag,
  'emergency': Icons.shield,
  'taxes': Icons.percent,
};
```

---

## Performance Tips

1. **Use family providers** for parameterized queries:
   ```dart
   // ✅ Good - Only watch specific user's activities
   ref.watch(allActivitiesProvider('user_123'))
   
   // ❌ Bad - Would need global provider
   ```

2. **Lazy load form fields**:
   ```dart
   // Only render current step, not all steps
   ActivityFormField(step: steps[currentIndex], ...)
   ```

3. **Cache activities locally**:
   ```dart
   // Automatic via WealthActivitiesLocalDataSourceImpl
   // Fallback when network fails
   ```

4. **Refresh sparingly**:
   ```dart
   // Only refresh when necessary
   ref.refresh(allActivitiesProvider(userId));
   ```

---

## Data Models

### SIP Activity Form Data
```dart
SIPSetupData(
  investmentAmount: 10000,
  frequency: 'monthly',
  fundType: 'equity',
  selectedFunds: ['Fund A', 'Fund B'],
  startDate: '2024-05-01',
  duration: 12,
  riskProfile: 'moderate',
)
```

### Spending Optimization Data
```dart
SpendingOptimizationData(
  categoryBudgets: {'food': 10000, 'shopping': 13500},
  optimizationAreas: ['food', 'shopping'],
  targetSavingsAmount: 7000,
  timeframe: 'monthly',
)
```

### Tax Saving Options Data
```dart
TaxSavingOptionsData(
  selectedOptions: ['ppf', 'elss'],
  annualAmount: 150000,
  investmentPeriod: '5_years',
  fundAllocation: {'ppf': 0.4, 'elss': 0.6},
)
```

### Financial Habits Data
```dart
FinancialHabitsData(
  selectedHabits: ['daily_tracking', 'weekly_review'],
  habitFrequency: {'daily_tracking': 'daily', 'weekly_review': 'weekly'},
  goals: ['emergency', 'retirement'],
  reviewDate: DateTime(2024, 6, 18),
)
```

---

## File Location Reference

```
lib/features/wealth_actions/
├── domain/
│   ├── entities/
│   │   └── wealth_activity.dart ⭐
│   ├── repositories/
│   │   └── wealth_activities_repository.dart
│   └── usecases/
│       └── wealth_activities_usecases.dart
├── data/
│   ├── datasources/
│   │   ├── wealth_activities_remote_datasource.dart (Mock data here!)
│   │   └── wealth_activities_local_datasource.dart
│   ├── models/
│   │   └── wealth_activity_model.dart
│   └── repositories/
│       └── wealth_activities_repository_impl.dart
└── presentation/
    ├── providers/
    │   └── wealth_activities_providers.dart
    ├── screens/
    │   ├── activity_wizard_screen.dart ⭐ (Main wizard)
    │   └── activities_list_screen.dart ⭐ (List all)
    └── widgets/
        └── activity_form_widgets.dart (Form components)

lib/app/router/
└── app_router.dart (Routes & navigation)

lib/features/navigation/
└── main_shell.dart (Title mapping)
    └── widgets/app_drawer.dart (Menu item)
```

---

## Troubleshooting

### Activities Not Showing
1. Check if MockUserId = 'user_123' is correct
2. Verify Riverpod provider is being watched
3. Check network simulation delays

### Form Not Validating
1. Ensure `required: true` on step
2. Check field type matches handler
3. Verify `onValueChanged` callback is called

### Navigation Not Working
1. Verify route added to GoRouter
2. Check context.go() has correct path
3. Ensure AppRouter is set up correctly

### State Not Updating
1. Watch provider, don't just call
2. Ensure StateNotifier.state is updated
3. Check AsyncValue wrapping

---

## Next Steps

✅ **Phase 1: Real API** (Week 1)
- Replace mock datasources
- Connect to backend APIs
- Real user authentication

✅ **Phase 2: Enhancement** (Week 2)
- Push notifications
- Analytics tracking
- Achievement badges

✅ **Phase 3: Automation** (Week 3)
- One-click execution
- API integrations
- Batch workflows

---

## Example: Creating a Custom Activity Type

### 1. Create Step Definitions
```dart
// In wealth_activities_remote_datasource.dart
List<ActivityStepModel> _getMyActivitySteps() {
  return [
    ActivityStepModel(
      index: 0,
      title: 'My Step',
      description: 'Description',
      type: 'input_form',
      fields: {...},
    ),
  ];
}
```

### 2. Add to Mock Data
```dart
WealthActivityModel(
  id: 'activity_my_type_001',
  type: 'my_activity_type',
  title: 'My Custom Activity',
  steps: _getMyActivitySteps(),
  // ... other fields
)
```

### 3. Use in UI
```dart
// Automatically appears in Activities List!
// Users can start and complete
// All state management handled
```

That's it! New activity type is ready to use.

---

**Happy building! 🚀**
