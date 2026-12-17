# Lightweight durian CNN: leaf check demo

A browser demo of a lightweight convolutional neural network (CNN) that suggests one of six durian leaf conditions from a single photo: Algal, Blight, Colletotrichum, Healthy, Phomopsis, or Rhizoctonia.

**This is a research demo, not a diagnostic tool.** It can be wrong, and an expert should confirm any result.

## How it works
- The model is MobileNetV3-Small, pretrained on ImageNet and fine-tuned on durian leaf photos from three public collections (two from Vietnam, one from Malaysia), with blur, noise and compression added during training. It runs inside the browser with ONNX Runtime Web, so photos are not uploaded.
- When a photo does not resemble the training photos, the page answers "Not sure" instead of giving a label.

## What we measured
- On held-out test photos (the version picked by validation score only), accuracy was 91% on the main Vietnamese dataset, 94% on the second Vietnamese dataset (DurianLDD) and 71% on Malaysian photos. Held-out photos come from the same collections as the training photos.
- The "Not sure" check rejected 146 of 261 bean leaf photos (56%), and about 5% of real durian test photos.
- In Chrome on one mid-range Android phone, the current version took about 160 ms per photo (median of 40) and gave the same answers as the desktop version on all 40; an earlier version of the same size measured about 52 ms in an earlier session.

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
