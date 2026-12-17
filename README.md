# Lightweight durian CNN: leaf check demo

A browser demo of a lightweight convolutional neural network (CNN) that suggests one of six durian leaf conditions from a single photo: Algal, Blight, Colletotrichum, Healthy, Phomopsis, or Rhizoctonia.

**This is a research demo, not a diagnostic tool.** It can be wrong, and an expert should confirm any result.

## How it works
- The model is MobileNetV3-Small, pretrained on ImageNet and fine-tuned on durian leaf photos, with blur, noise and compression added during training. It runs inside the browser with ONNX Runtime Web, so photos are not uploaded.
- When a photo does not resemble the durian training photos, the page answers "Not sure" instead of giving a label.

## What we measured
- On held-out durian test photos, this model reached 93.3% accuracy.
- The "Not sure" check rejected about 63% of 261 bean leaf photos, and about 7% of real durian test photos.
- In Chrome on one mid-range Android phone, the model took about 52 ms per photo.

## Limitations
- The model was trained on one dataset collected in Vietnam. On durian photos from other farms (a Malaysian collection and a second Vietnamese collection) the same kind of model scored only about 36 to 47 percent macro-F1. It has not been tested on Philippine orchards or confirmed by experts.
- It knows only these six conditions and gives one label per photo.
- Some photos of other plants are still accepted.

## Run it locally
Serve the folder with any static web server, for example `python3 -m http.server 8080`, then open `http://localhost:8080`.

## Credits
- Dataset: T. N. Thanh, L. X. Nguyen, T. Cap, and T. Le, "A durian leaf image dataset of common diseases in Vietnam for agricultural diagnosis," Mendeley Data, V5, doi:10.17632/pxzvksbwnj.5 (CC BY 4.0). The model and `train_features_f16.bin` are derived from it.
- Bean leaf photos used only for testing: Makerere AI Lab, iBean dataset (MIT).
- Runtime: ONNX Runtime Web 1.31.1, Copyright (c) Microsoft Corporation (MIT). See `THIRD_PARTY_NOTICES.md`.
