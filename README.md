# Lightweight durian CNN: leaf check demo

A browser demo of a lightweight convolutional neural network (CNN) that suggests one of six durian leaf conditions from a single photo: Algal, Blight, Colletotrichum, Healthy, Phomopsis, or Rhizoctonia.

**This is a research demo, not a diagnostic tool.** It can be wrong, and an expert should confirm any result.

## How it works
- The model is MobileNetV3-Large, pretrained on ImageNet and fine-tuned on durian leaf photos from three public collections (two from Vietnam, one from Malaysia). Training adds random zoom and cropping, tilt, color changes, blur, noise and compression, so photos taken by hand on a phone are handled better. It runs inside the browser with ONNX Runtime Web, so photos are not uploaded.
- When a photo does not resemble the training photos, the page answers "Not sure" instead of giving a label.

## What we measured
- A model trained with the same recipe but without a set of test photos was right on 92% of held-out photos from the main Vietnamese dataset, 98% from the second Vietnamese dataset (DurianLDD) and 71% from Malaysian photos (371, 502 and 120 photos). The published demo was then trained on all photos, so it cannot be scored on those; its validation accuracy was 95%. Held-out photos come from the same collections as the training photos.
- With the photos zoomed in, tilted or darkened to imitate phone photos, the same test model stayed at 90 to 94%. The previous demo model fell to 79% when zoomed in to half the photo.
- The "Not sure" check wrongly flags about 8% of durian photos and rejected 55% of 261 bean leaf photos (the previous demo rejected 56%). When it says "Not sure", the page still shows its best guess.
- The phone timing measured for the earlier MobileNetV3-Small version (about 160 ms per photo in Chrome on one mid-range Android phone) does not apply to this larger model; this version has not been timed on a phone yet. The first visit downloads about 35 MB.

## Limitations
- It has not been tested on Philippine orchards or confirmed by experts. Models trained on one collection scored much lower on photos from another, so a new place is likely to need its own training photos.
- It knows only these six conditions and gives one label per photo.
- Some photos of other plants are still accepted.

## Run it locally
Serve the folder with any static web server, for example `python3 -m http.server 8080`, then open `http://localhost:8080`.

## Credits
- Datasets (all CC BY 4.0): T. N. Thanh, L. X. Nguyen, T. Cap, and T. Le, "A durian leaf image dataset of common diseases in Vietnam for agricultural diagnosis," Mendeley Data, V5, doi:10.17632/pxzvksbwnj.5 (CC BY 4.0). D. T. Nong, "Durian Leaf Disease Dataset" (DurianLDD), Kaggle, 2025, doi:10.34740/kaggle/dsv/10611219. D. S. Lin, "Durian disease field dataset from Peninsular Malaysia," Zenodo, 2026, doi:10.5281/zenodo.22177133. The model and the features file are derived from them.
- Bean leaf photos used only for testing: Makerere AI Lab, iBean dataset (MIT).
- Runtime: ONNX Runtime Web 1.31.1, Copyright (c) Microsoft Corporation (MIT). See `THIRD_PARTY_NOTICES.md`.
