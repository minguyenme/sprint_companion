# Sprint Companion

An Android application that detects high-intensity sprinting and logs session metrics using on-board accelerometer and gyroscope data.

Built with Flutter (reactive MVVM) and an on-device Random Forest binary classifier trained in Python and transpiled to pure Dart via `m2cgen` for offline inference.

In active development.

<p align="center">
  <img src="docs/images/home_view.jpg" width="250" alt="Home View" />
  <img src="docs/images/data_collector.jpg" width="250" alt="Data Collector" />
  <img src="docs/images/active_session.jpg" width="250" alt="Active Session" />
</p>

## Current Scope & Limitations

* **Binary Detection:** Due to ground-truth annotation constraints (currently labeled by visually inspecting magnitude graphs), the model operates as a binary classifier (`intense` vs. `mild` movement) rather than classifying granular sprint phases.
* **Phone Placement:** Assumes the phone is held in the hand during sprinting.
* **GPS Accuracy:** GPS is too erratic and temporally mismatched to use as a model feature. It is only used to display a sanity-checked Max GPS Speed (filtering out readings with accuracy > 2.5m or speed < 4 m/s).

## App Modes

1. **Active Session:** Captures live sensor streams, runs real-time classification, and computes post-run metrics in a background isolate:
   * Session Duration & Intense Duration (based on 50 Hz sampling)
   * Max G-Force
   * Fatigue Index (percentage drop in mean clean acceleration magnitude between the first and second halves of a contiguous intense block)
   * Max GPS Speed
   * Analysis Engine Version
2. **Saved Sessions:** Stores extracted feature-row CSVs from past runs and supports re-running newer analysis engines on historical session data *(in progress)*.
3. **Dataset Collection (Dev):** Logs raw 300Hz+ aggregate sensor streams to CSV for offline labeling and model retraining.

## How the Pipeline Works

1. **Feature Extraction:** Raw accelerometer and gyroscope streams are grouped into 2-second sliding windows with a 1-second overlap, computing `rawAccelMean` and `gyroStd` (selected via grouped cross-validation).
2. **Inference:** The `ClassifierService` feeds each window into a `scikit-learn` Random Forest model exported to native Dart via `m2cgen`.
3. **Analysis:** The `AnalyzerService` uses the extracted `FeatureRow` stream and `classification` stream to compute relevant statistics.

## Tech Stack

* **Mobile (Flutter / Dart `^3.12.2`):** `provider` (MVVM state), `rxdart` (reactive sensor streams), `sensors_plus` (IMU), `geolocator` (GPS), `csv`, `path_provider`, `share_plus`.
* **ML Pipeline (Python):** `scikit-learn`, `m2cgen`, `pandas`, `numpy`, `matplotlib`, `jupyter`.

## Project Structure

```text
sprint_companion/
├── lib/
│   ├── core/
│   │   ├── analysis/         # ClassifierService, AnalyzerService, feature models
│   │   ├── desktop_mock/     # Mock sensor streams for desktop testing
│   │   ├── file_storage/     # Local CSV persistence
│   │   └── sensor_capture/   # Aggregate sensor & GPS stream handling
│   ├── features/
│   │   ├── active_session/   # Live tracking & post-run summary UI
│   │   ├── data_collector/   # Dev mode for 300Hz+ raw dataset logging
│   │   └── home/             # Navigation & saved sessions
│   └── main.dart
└── ml_automation/            # Offline Python pipeline
    ├── data/                 # Raw 300Hz+ CSVs, extracted features, and labels
    ├── models/               # Transpiled Dart classifiers
    ├── notebooks/            # 01_explore -> 02_label -> 03_preprocess -> 04_model
    ├── src/                  # Supporting Python scripts
    └── requirements.txt
```

## Getting Started

### Prerequisites

* **Dart SDK:** `^3.12.2`
* **Android SDK/Studio** (Building and deploying to Android)

### Running the App

```bash
git clone https://github.com/minguyenme/sprint_companion.git
cd sprint_companion
flutter pub get
flutter run
```
