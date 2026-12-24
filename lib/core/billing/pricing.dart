/// Mirrors the backend's `app.subscription.price-per-month`
/// (application.properties). Only used to show prices: the real charge is
/// always computed on the server.
const double kPricePerMonthBdt = 1000;

/// Membership lengths a member can pay for, in months.
const kSubscriptionDurations = [1, 3, 6, 12];
